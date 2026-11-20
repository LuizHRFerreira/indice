# Ollama na VM Oracle

Nginx (porta 80) na frente do Ollama. Os modelos ficam no volume `ollama_data`.

```bash
docker compose up -d
docker compose exec ollama ollama pull llama3.2:1b
```

O backend usa `OLLAMA_BASE_URL=http://<host-da-vm>` e `OLLAMA_MODEL` no `.env`.

Não use `docker compose down -v`: apaga os modelos.

## Bancos de dados (Postgres e MongoDB)

A VM serve o Postgres (5432) e o MongoDB (27017). Volumes: `postgres_data` e `mongo_data` (`down -v` apaga os dois).

As portas 5432 e 27017 ficam publicadas na VM para o backend dos devs conectar direto. A proteção é a rede, não o compose:

- OCI (Security List ou NSG): ingress TCP 5432 e 27017 só para o IP de cada dev (`/32`). Nunca `0.0.0.0/0`.
- Firewall da VM (iptables): liberar as mesmas portas para os mesmos IPs.
- Novo dev ou IP mudou: adicionar/atualizar a regra na OCI.
- Se o IP dos devs variar muito, usar túnel SSH: `ssh -N -L 5432:127.0.0.1:5432 -L 27017:127.0.0.1:27017 pragma` (nesse caso voltar as portas do compose para `127.0.0.1`).

### Banco de exclusões (LGPD)

Terceiro banco, `api6_tombstone`, em container próprio (`api6-postgres-tombstone`, volume `tombstone_data`, porta `127.0.0.1:5434`, acessível por túnel SSH: acrescentar `-L 5434:127.0.0.1:5434`). Guarda só o hash HMAC dos e-mails excluídos, sem dado pessoal. Fica fora do restore do banco da aplicação, então sobrevive a ele. O backend o acessa como o alias `tombstone` (`TOMBSTONE_*` no `.env`).

### Backup

`infra/scripts/backup.sh` gera, em `infra/backups/` (ou `BACKUP_DIR`), um dump de cada banco com `.sha256`: `postgres_<ts>.dump`, `tombstone_<ts>.dump` e `mongo_<ts>.archive.gz`. Antes de publicar cada arquivo ele valida:

- dump não vazio e legível (`pg_restore --list`, `gzip -t`);
- Postgres: restore real num container temporário, com a contagem de `app_user` (ou `excluded_identifier`) dentro do intervalo medido no banco vivo antes e depois do dump;
- Mongo: `mongorestore --dryRun`.

Dump inválido é descartado e o script sai com código 1. Dumps com mais de `RETENTION_DAYS` (30) são apagados.

```bash
cp infra/.env.example infra/.env   # preencher as senhas do docker-compose.yml
bash infra/scripts/backup.sh
```

Agendamento diário na VM (`crontab -e`): `0 3 * * * /caminho/infra/scripts/backup.sh >> /var/log/api6-backup.log 2>&1`

Guardar à parte, fora da VM, a `EXCLUDED_IDENTIFIER_HMAC_KEY` do backend: sem a chave original os hashes não casam mais. Nunca rotacionar.

### Restore e reexclusão (LGPD)

Um restore traz de volta contas já excluídas. O tombstone não é restaurado, então:

1. Restaurar só o dump da aplicação: `pg_restore --clean --if-exists --no-owner -d api6 postgres_<ts>.dump`. Não restaurar `tombstone_<ts>.dump` (só em caso de perda do banco de exclusões).
2. `python manage.py migrate` e `python manage.py migrate --database=tombstone`.
3. `python manage.py reapply_user_erasures` reaplica no banco restaurado as anonimizações e exclusões do registro (anonimiza ou apaga, conforme o `kind` de cada hash). Falha com código 1 se não houver outro gestor ativo para assumir os registros.
4. Se o tombstone também foi perdido, passar `--from-snapshot <arquivo>` para mesclar o registro de um snapshot do `backup_snapshot` antes de reaplicar.
