#!/usr/bin/env bash
# Backup dos bancos (Postgres da aplicação, Postgres de exclusões LGPD e MongoDB).
# Gera os dumps em BACKUP_DIR, valida cada um e só então o publica com o nome final.
# Uso: infra/scripts/backup.sh   (credenciais em infra/.env, veja infra/.env.example)
set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
INFRA_DIR="$(dirname "$SCRIPT_DIR")"

if [ -f "$INFRA_DIR/.env" ]; then
  set -a
  # shellcheck disable=SC1091
  . "$INFRA_DIR/.env"
  set +a
fi

BACKUP_DIR="${BACKUP_DIR:-$INFRA_DIR/backups}"
RETENTION_DAYS="${RETENTION_DAYS:-30}"
VERIFY_IMAGE="${VERIFY_IMAGE:-postgres:17-alpine}"

POSTGRES_CONTAINER="${POSTGRES_CONTAINER:-api6-postgres}"
POSTGRES_DB="${POSTGRES_DB:-api6}"
POSTGRES_USER="${POSTGRES_USER:-api6_admin}"
TOMBSTONE_CONTAINER="${TOMBSTONE_CONTAINER:-api6-postgres-tombstone}"
TOMBSTONE_DB="${TOMBSTONE_DB:-api6_tombstone}"
TOMBSTONE_USER="${TOMBSTONE_USER:-api6_tombstone}"
MONGO_CONTAINER="${MONGO_CONTAINER:-api6-mongodb}"
MONGO_USER="${MONGO_USER:-api6_admin}"

: "${POSTGRES_PASSWORD:?defina POSTGRES_PASSWORD em infra/.env}"
: "${TOMBSTONE_PASSWORD:?defina TOMBSTONE_PASSWORD em infra/.env}"
: "${MONGO_PASSWORD:?defina MONGO_PASSWORD em infra/.env}"

TIMESTAMP="$(date -u +%Y%m%dT%H%M%SZ)"
VERIFY_CONTAINER="api6-backup-verify-$$"
FAILURES=()

mkdir -p "$BACKUP_DIR"

log() { echo "[$(date -u +%H:%M:%S)] $*"; }

cleanup() {
  docker rm -f "$VERIFY_CONTAINER" >/dev/null 2>&1 || true
  rm -f "$BACKUP_DIR"/*.partial
}
trap cleanup EXIT

start_verify_container() {
  docker run -d --name "$VERIFY_CONTAINER" -e POSTGRES_PASSWORD=verify "$VERIFY_IMAGE" >/dev/null || return 1
  for _ in $(seq 1 30); do
    if docker exec "$VERIFY_CONTAINER" pg_isready -U postgres -h 127.0.0.1 >/dev/null 2>&1; then
      sleep 1
      return 0
    fi
    sleep 1
  done
  return 1
}

live_count() {
  local container="$1" user="$2" password="$3" db="$4" table="$5"
  PGPASSWORD="$password" docker exec -e PGPASSWORD "$container" \
    psql -h 127.0.0.1 -U "$user" -d "$db" -Atc "SELECT count(*) FROM $table"
}

backup_postgres() {
  local name="$1" container="$2" user="$3" password="$4" db="$5" table="$6"
  local final="$BACKUP_DIR/${name}_${TIMESTAMP}.dump"
  local partial="$final.partial"

  log "$name: gerando dump"
  local before after restored low high
  before="$(live_count "$container" "$user" "$password" "$db" "$table")" || return 1
  PGPASSWORD="$password" docker exec -e PGPASSWORD "$container" \
    pg_dump -h 127.0.0.1 -U "$user" -d "$db" -Fc >"$partial" || return 1
  after="$(live_count "$container" "$user" "$password" "$db" "$table")" || return 1

  [ -s "$partial" ] || { log "$name: dump vazio"; return 1; }

  docker exec -i "$VERIFY_CONTAINER" pg_restore --list <"$partial" >"$partial.toc" || {
    log "$name: pg_restore --list falhou"; rm -f "$partial.toc"; return 1; }
  grep -q "TABLE DATA public ${table}" "$partial.toc" || {
    log "$name: tabela $table ausente do dump"; rm -f "$partial.toc"; return 1; }
  rm -f "$partial.toc"

  log "$name: restaurando em banco temporário"
  docker exec "$VERIFY_CONTAINER" createdb -U postgres verify || return 1
  docker exec -i "$VERIFY_CONTAINER" pg_restore -U postgres -d verify --no-owner --exit-on-error <"$partial" || return 1
  restored="$(docker exec "$VERIFY_CONTAINER" psql -U postgres -d verify -Atc "SELECT count(*) FROM $table")" || return 1
  docker exec "$VERIFY_CONTAINER" dropdb -U postgres verify || true

  low=$(( before < after ? before : after ))
  high=$(( before > after ? before : after ))
  if [ "$restored" -lt "$low" ] || [ "$restored" -gt "$high" ]; then
    log "$name: contagem de $table inconsistente (restaurado=$restored, banco=$before..$after)"
    return 1
  fi

  mv "$partial" "$final"
  (cd "$BACKUP_DIR" && sha256sum "$(basename "$final")" >"$(basename "$final").sha256")
  log "$name: ok ($restored linhas em $table, $(du -h "$final" | cut -f1))"
}

backup_mongo() {
  local final="$BACKUP_DIR/mongo_${TIMESTAMP}.archive.gz"
  local partial="$final.partial"
  local mongo_script='mongodump --archive --gzip --quiet -u "$MONGO_USER" -p "$MONGO_PASSWORD" --authenticationDatabase admin'
  local verify_script='mongorestore --archive --gzip --dryRun --quiet -u "$MONGO_USER" -p "$MONGO_PASSWORD" --authenticationDatabase admin'

  log "mongo: gerando dump"
  MONGO_USER="$MONGO_USER" MONGO_PASSWORD="$MONGO_PASSWORD" \
    docker exec -e MONGO_USER -e MONGO_PASSWORD "$MONGO_CONTAINER" sh -c "$mongo_script" >"$partial" || return 1

  [ -s "$partial" ] || { log "mongo: dump vazio"; return 1; }
  gzip -t "$partial" || { log "mongo: gzip corrompido"; return 1; }

  MONGO_USER="$MONGO_USER" MONGO_PASSWORD="$MONGO_PASSWORD" \
    docker exec -i -e MONGO_USER -e MONGO_PASSWORD "$MONGO_CONTAINER" sh -c "$verify_script" <"$partial" || {
    log "mongo: mongorestore --dryRun falhou"; return 1; }

  mv "$partial" "$final"
  (cd "$BACKUP_DIR" && sha256sum "$(basename "$final")" >"$(basename "$final").sha256")
  log "mongo: ok ($(du -h "$final" | cut -f1))"
}

run_step() {
  local name="$1"; shift
  if ! "$@"; then
    log "$name: FALHOU"
    rm -f "$BACKUP_DIR"/*.partial
    FAILURES+=("$name")
  fi
}

if ! start_verify_container; then
  log "não foi possível iniciar o container de verificação ($VERIFY_IMAGE)"
  exit 1
fi

run_step postgres backup_postgres postgres "$POSTGRES_CONTAINER" "$POSTGRES_USER" "$POSTGRES_PASSWORD" "$POSTGRES_DB" app_user
run_step tombstone backup_postgres tombstone "$TOMBSTONE_CONTAINER" "$TOMBSTONE_USER" "$TOMBSTONE_PASSWORD" "$TOMBSTONE_DB" excluded_identifier
run_step mongo backup_mongo

find "$BACKUP_DIR" -maxdepth 1 -type f \( -name '*.dump' -o -name '*.archive.gz' -o -name '*.sha256' \) \
  -mtime +"$RETENTION_DAYS" -delete

if [ "${#FAILURES[@]}" -gt 0 ]; then
  log "backup incompleto, falhas: ${FAILURES[*]}"
  exit 1
fi
log "backup concluído em $BACKUP_DIR"
