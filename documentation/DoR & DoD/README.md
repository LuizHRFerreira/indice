<img src="../../assets/header%20docs.png" alt="Header Docs">
</div>

##

# DoR and DoD Checklist <a id="documentation-folder-links"></a>

### DoR - Definition of Ready
A User Story/Task enters development only when it has:
- Acceptance criteria defined and agreed upon by the team
- Subtasks broken down from the User Story
- Approved design (Figma / wireframe)
- Database modeling completed (when involving new data, pivot tables, etc.)
- Clear and documented business rules (including model and protocol definitions where applicable using tags)
- No pending dependencies or blocks

### DoD - Definition of Done
A Task/User Story is considered completed only when:
- All acceptance criteria have been met
- Code is complete and functional
- Unit tests implemented and passing
- Code review approved
- Merged and tested in the staging branch
- No critical errors or inconsistent behavior
- Documentation updated: User Manual, Application Manual, API Documentation (Recorded delivery video)

--- 
<br>

# Sprint Planning

<details>
<summary>Sprint 1</summary>

## Sprint User Stories

| Rank | Priority | ID | User Story | Estimate | Sprint | Partner Requirement |
|------|----------|----|------------|----------|--------|---------------------|
| 1 | HIGH | US-1 | As a collaborator, I want to upload documents to find all information in a single place. | 5 | 1 | RF2 |

### Requirements
- The system allows document uploads to centralize the collection.
- Ensures that uploaded files are properly saved on the server/repository.

### Definition of ready: 
- User story clearly defined, including acceptance criteria.
- Tasks defined, assigned, and related to User Stories.
- The user story has been properly estimated and prioritized in the sprint.

### Definition of done: 
- Functional and organized code, made available on GitHub.
- The functionality was reviewed by at least one team member (code review).
- Code approved after passing all testing steps described in the Test Documentation.
- Project documentation has been updated.
- No critical bugs were identified during testing.

## Business Rules

| Client Definitions                                                                                                  |
|---------------------------------------------------------------------------------------------------------------------|
| Uploaded files must comply with the formats and sizes allowed by the system.                                        |

---

| Rank | Priority | ID | User Story | Estimate | Sprint | Partner Requirement |
|------|----------|----|------------|----------|--------|---------------------|
| 2 | HIGH | US-2 | As a collaborator, I want documents to follow a standard so I can track and identify each one easily. | 8 | 1 | RF1, RF2 |

### Requirements
- Visual and metadata standardization of documents to facilitate identification and traceability.
- Generation of standardized identifiers or nomenclatures within the collection.

### Definition of ready: 
- User story clearly defined, including acceptance criteria.
- Tasks defined, assigned, and related to User Stories.
- The user story has been properly estimated and prioritized in the sprint.

### Definition of done: 
- Functional and organized code, made available on GitHub.
- The functionality was reviewed by at least one team member (code review).
- Code approved after passing all testing steps described in the Test Documentation.
- Project documentation has been updated.
- No critical bugs were identified during testing.

## Business Rules

| Client Definitions                                                                                                  |
|---------------------------------------------------------------------------------------------------------------------|
| Traceability standards must follow the defined cataloging guidelines.                                               |

---

| Rank | Priority | ID | User Story | Estimate | Sprint | Partner Requirement |
|------|----------|----|------------|----------|--------|---------------------|
| 3 | HIGH | US-3 | As a collaborator, I want to filter documents by simple criteria to quickly find everything relevant to me. | 5 | 1 | RF1 |

### Requirements
- The system provides basic filters in the interface for document searching.
- Rapid refinement of the list based on criteria selected by the user.

### Definition of ready: 
- User story clearly defined, including acceptance criteria.
- Tasks defined, assigned, and related to User Stories.
- The user story has been properly estimated and prioritized in the sprint.

### Definition of done: 
- Functional and organized code, made available on GitHub.
- The functionality was reviewed by at least one team member (code review).
- Code approved after passing all testing steps described in the Test Documentation.
- Project documentation has been updated.
- No critical bugs were identified during testing.

## Business Rules

| Client Definitions                                                                                                  |
|---------------------------------------------------------------------------------------------------------------------|
| Filters must be intuitive and applied directly to the main metadata of the documents.                             |

---

| Rank | Priority | ID | User Story | Estimate | Sprint | Partner Requirement |
|------|----------|----|------------|----------|--------|---------------------|
| 4 | HIGH | US-4 | As a collaborator, I want to view the document generally for better comprehension and reading of that document. | 2 | 1 | RF2 |

### Requirements
- Integrated viewer to preview the general content of the document.
- Ease of navigation through the pages or sections of the opened file.

### Definition of ready: 
- User story clearly defined, including acceptance criteria.
- Tasks defined, assigned, and related to User Stories.
- The user story has been properly estimated and prioritized in the sprint.

### Definition of done: 
- Functional and organized code, made available on GitHub.
- The functionality was reviewed by at least one team member (code review).
- Code approved after passing all testing steps described in the Test Documentation.
- Project documentation has been updated.
- No critical bugs were identified during testing.

## Business Rules

| Client Definitions                                                                                                  |
|---------------------------------------------------------------------------------------------------------------------|
| The visualization must support the main file formats provided by collaborators.                                     |

---

| Rank | Priority | ID | User Story | Estimate | Sprint | Partner Requirement |
|------|----------|----|------------|----------|--------|---------------------|
| 5 | HIGH | US-5 | As a collaborator, I want uploaded documents to be automatically classified so I don't need to manually adjust, compare, and reuse information reliably. | 8 | 1 | RF3 |

### Requirements
- Automated classification of uploaded files using intelligence or predefined rules.
- Reduction of manual effort in categorizing and structuring data contained in the documents.

### Definition of ready: 
- User story clearly defined, including acceptance criteria.
- Tasks defined, assigned, and related to User Stories.
- The user story has been properly estimated and prioritized in the sprint.

### Definition of done: 
- Functional and organized code, made available on GitHub.
- The functionality was reviewed by at least one team member (code review).
- Code approved after passing all testing steps described in the Test Documentation.
- Project documentation has been updated.
- No critical bugs were identified during testing.

## Business Rules

| Client Definitions                                                                                                  |
|---------------------------------------------------------------------------------------------------------------------|
| The automatic classification process must operate in the background right after document upload finishes.           |

---

</details>

<details>
<summary>Sprint 2</summary>

## Sprint User Stories

| Rank | Priority | ID | User Story | Estimate | Sprint | Partner Requirement |
|------|----------|----|------------|----------|--------|---------------------|
| 6 | MEDIUM | US-6 | As a technical manager, I want to access document uploads and access requests to ensure the integrity, security, and standardization of the collection. | - | 2 | RF2, RF3 |

### Requirements
- Centralized access for technical managers to moderate new revision submissions, pending uploads, and requests for access to restricted documents.
- Ensuring standardization, compliance, and integrity of the technical collection through formal validation.

### Definition of ready: 
- User story clearly defined, including acceptance criteria.
- Tasks defined, assigned, and related to User Stories.
- The user story has been properly estimated and prioritized in the sprint.

### Definition of done: 
- Functional and organized code, made available on GitHub.
- The functionality was reviewed by at least one team member (code review).
- Code approved after passing all testing steps described in the Test Documentation.
- Project documentation has been updated.
- No critical bugs were identified during testing.

## Business Rules

| Client Definitions                                                                                                  |
|---------------------------------------------------------------------------------------------------------------------|
| Approval and moderation of reviews/audits is strictly centralized in the Technical Manager profile of the area; the currently active version remains visible to collaborators while the new revision awaits approval. |

---

| Rank | Priority | ID | User Story | Estimate | Sprint | Partner Requirement |
|------|----------|----|------------|----------|--------|---------------------|
| 7 | MEDIUM | US-7 | As a technical manager, I want to view how documents are being uploaded and updated to know if everything is working properly. | - | 2 | RF5 |

### Requirements
- Tracking and auditing dashboard for the document loading and processing pipeline.
- Monitoring status of success, processing, or failures in text extraction and classification.

### Definition of ready: 
- User story clearly defined, including acceptance criteria.
- Tasks defined, assigned, and related to User Stories.
- The user story has been properly estimated and prioritized in the sprint.

### Definition of done: 
- Functional and organized code, made available on GitHub.
- The functionality was reviewed by at least one team member (code review).
- Code approved after passing all testing steps described in the Test Documentation.
- Project documentation has been updated.
- No critical bugs were identified during testing.

## Business Rules

| Client Definitions                                                                                                  |
|---------------------------------------------------------------------------------------------------------------------|
| Transparent technical tracking of the file ingestion pipeline health and area audit logs.                         |

---

| Rank | Priority | ID | User Story | Estimate | Sprint | Partner Requirement |
|------|----------|----|------------|----------|--------|---------------------|
| 8 | HIGH | US-8 | As a collaborator, I want to search terms and questions within the content of documents and receive suggestions for excerpts and related documents, to quickly reach what is most relevant. | - | 2 | RF1, RF3 |

### Requirements
- Multidimensional search indexed by tags and normalized text content.
- Results interface with highlighted excerpts (snippets).

### Definition of ready: 
- User story clearly defined, including acceptance criteria.
- Tasks defined, assigned, and related to User Stories.
- The user story has been properly estimated and prioritized in the sprint.

### Definition of done: 
- Functional and organized code, made available on GitHub.
- The functionality was reviewed by at least one team member (code review).
- Code approved after passing all testing steps described in the Test Documentation.
- Project documentation has been updated.
- No critical bugs were identified during testing.

## Business Rules

| Client Definitions                                                                                                  |
|---------------------------------------------------------------------------------------------------------------------|
| Fast free-text search bringing exact excerpts (snippets) with visual marking of the searched terms.                 |

---

| Rank | Priority | ID | User Story | Estimate | Sprint | Partner Requirement |
|------|----------|----|------------|----------|--------|---------------------|
| 9 | HIGH | US-9 | As a collaborator, I want to receive a simplified summary on the subject I am researching, using the documents found, to have an initial direction before reading in detail. | - | 2 | RF3 |

### Requirements
- Integration with language model (LLM) for synthesis and automated reformulation of search results.
- Display of card with structured summary at the top of the results screen.

### Definition of ready: 
- User story clearly defined, including acceptance criteria.
- Tasks defined, assigned, and related to User Stories.
- The user story has been properly estimated and prioritized in the sprint.

### Definition of done: 
- Functional and organized code, made available on GitHub.
- The functionality was reviewed by at least one team member (code review).
- Code approved after passing all testing steps described in the Test Documentation.
- Project documentation has been updated.
- No critical bugs were identified during testing.

## Business Rules

| Client Definitions                                                                                                  |
|---------------------------------------------------------------------------------------------------------------------|
| The AI-generated summary serves as preliminary guidance and must contain an explicit visual warning of automated content. |

---

</details>

<details>
<summary>Sprint 3</summary>

## Sprint User Stories

| Rank | Priority | ID | User Story | Estimate | Sprint | Partner Requirement |
|------|----------|----|------------|----------|--------|---------------------|
| 10 | LOW | US-10 | As a collaborator, I want to see documents grouped by theme or subject, to explore sets of documents without having to organize everything manually. | 2 | 3 | RF3, RF6 |

### Requirements
- Dynamic grouping of documents into thematic collections using the tags generated by the classification model and the project/discipline metadata.
- Navigation interface with collections (grids/carousels) that redirect to the filtered search when clicked.

### Definition of ready: 
- User story clearly defined, including acceptance criteria.
- Tasks defined, assigned, and related to User Stories.
- The user story has been properly estimated and prioritized in the sprint.

### Definition of done: 
- Functional and organized code, made available on GitHub.
- The functionality was reviewed by at least one team member (code review).
- Code approved after passing all testing steps described in the Test Documentation.
- Project documentation has been updated.
- No critical bugs were identified during testing.

## Business Rules

| Client Definitions                                                                                                  |
|---------------------------------------------------------------------------------------------------------------------|
| Documents of the same project must be grouped together (e.g., by project, discipline and document type), and each collection must only display documents the user is allowed to access. |

---

| Rank | Priority | ID | User Story | Estimate | Sprint | Partner Requirement |
|------|----------|----|------------|----------|--------|---------------------|
| 11 | LOW | US-11 | As a collaborator, I want to save documents in my personal library, to access them easily later without having to repeat the search. | - | 3 | RF6 |

### Requirements
- Personal library (favorites) per user, with options to save, remove and list saved documents from the cards and the details screen.
- Internal notifications alerting the user when a new version of a saved document is published.

### Definition of ready: 
- User story clearly defined, including acceptance criteria.
- Tasks defined, assigned, and related to User Stories.
- The user story has been properly estimated and prioritized in the sprint.

### Definition of done: 
- Functional and organized code, made available on GitHub.
- The functionality was reviewed by at least one team member (code review).
- Code approved after passing all testing steps described in the Test Documentation.
- Project documentation has been updated.
- No critical bugs were identified during testing.

## Business Rules

| Client Definitions                                                                                                  |
|---------------------------------------------------------------------------------------------------------------------|
| Saving a document to the personal library does not grant download or export permission of the physical file; access remains read-only within the system. |

---

| Rank | Priority | ID | User Story | Estimate | Sprint | Partner Requirement |
|------|----------|----|------------|----------|--------|---------------------|
| 12 | HIGH | US-12 | As a technical manager, I want to create access groups and associate users with these groups (by area and security level), to control who can view or edit each set of documents. | - | 3 | RF4 |

### Requirements
- Modeling of access groups, document confidentiality levels (Public, Internal, Confidential, Restricted, Secret) and the association between users and groups.
- Access control middleware (need-to-know) applied to search and document detail routes, with a management screen for groups and collaborators in the Manager Panel.

### Definition of ready: 
- User story clearly defined, including acceptance criteria.
- Tasks defined, assigned, and related to User Stories.
- The user story has been properly estimated and prioritized in the sprint.

### Definition of done: 
- Functional and organized code, made available on GitHub.
- The functionality was reviewed by at least one team member (code review).
- Code approved after passing all testing steps described in the Test Documentation.
- Project documentation has been updated.
- No critical bugs were identified during testing.

## Business Rules

| Client Definitions                                                                                                  |
|---------------------------------------------------------------------------------------------------------------------|
| Access follows the need-to-know principle: only previously authorized users/groups can view restricted documents, which must not appear in search results for users without permission, and every access must be recorded in the audit log. |

---

| Rank | Priority | ID | User Story | Estimate | Sprint | Partner Requirement |
|------|----------|----|------------|----------|--------|---------------------|
| 13 | HIGH | US-13 | As a collaborator, I want to request access to a restricted document directly on the viewing screen, so I don't need to look for another way to ask for authorization. | - | 3 | RF4 |

### Requirements
- Access request modal on the viewing/search screen with a mandatory business justification, sent to the moderation queue of the area manager.
- Approval or rejection of requests in the Manager Panel, with an internal notification of the decision to the requesting collaborator.

### Definition of ready: 
- User story clearly defined, including acceptance criteria.
- Tasks defined, assigned, and related to User Stories.
- The user story has been properly estimated and prioritized in the sprint.

### Definition of done: 
- Functional and organized code, made available on GitHub.
- The functionality was reviewed by at least one team member (code review).
- Code approved after passing all testing steps described in the Test Documentation.
- Project documentation has been updated.
- No critical bugs were identified during testing.

## Business Rules

| Client Definitions                                                                                                  |
|---------------------------------------------------------------------------------------------------------------------|
| Requests are created with PENDING status and decided exclusively by a technical manager of the document's area; duplicate requests are blocked while one is pending, and approval immediately grants viewing permission. |

---

</details>

<br>

<div align="center">
  <img src="../../assets/footer docs.png" alt="Footer">
</div>
