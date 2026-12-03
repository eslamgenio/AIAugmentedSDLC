---
artifact_id: E09
schema_version: "1.0"
artifact_version: "1.1"
producer_or_owner: Named decision owners and reviewers
iteration_id: ITER-001
created_at: 2026-09-13
source_artifact_versions:
  - {artifact_id: A05, version: "1.1", path: A05_requirements-review-outputs_ITER-001_v1.1.md}
status: DRAFT
evidence_refs: []
---
# E09 — Human Decisions

- **artifact_id:** E09
- **artifact_name:** Human Decisions
- **iteration_id:** ITER-001
- **artifact_version:** 1.1
- **Feature / project:** DEVICE-CONNECTION
- **Producer / owner:** Named decision owners and reviewers
- **Prepared by / date:** Codex / 2026-09-13
- **Document status:** DRAFT
- **Scope:** the embedded A05-02 baseline v1.0; event/state behavior only
- **Output filename:** `E09_human-decisions_ITER-001_v1.1.md`

## Source references

[A05-02 baseline](A05_requirements-review-outputs_ITER-001_v1.1.md#a05-02), feature version 1.0. Supporting inputs in this folder share iteration ITER-001 and artifact version 1.1.

## Required content

| Field | Value / section reference |
| --- | --- |
| `decision_id` | DEC-001 |
| `decision_type` | Requirements-baseline agreement |
| `artifact_revision` | the embedded A05-02 baseline v1.0; A05 v1.1 |
| `candidate_id_if_release` | Not applicable; no release candidate |
| `actor` | Not assigned; product owner decision required |
| `timestamp` | Not recorded; no decision supplied |
| `decision` | PENDING |
| `conditions` | No approval or conditions supplied |
| `scope` | REQ-001–004 and AC-001–013 |

## Decision record

| Field | Value |
| --- | --- |
| Decision ID | DEC-001 |
| Decision type | Requirements-baseline agreement |
| Decision owner | Product owner; individual not yet assigned |
| Decision date | Not recorded |
| Baseline | DEVICE-CONNECTION-BASELINE v1.0 |
| Artifact revision | the embedded A05-02 baseline, DEVICE-CONNECTION v1.0; A05 v1.1 references this baseline |
| Decision | PENDING |
| Scope | REQ-001 through REQ-004 and AC-001 through AC-013, with the source exclusions |
| Approval evidence | Not provided |

## Next action

The designated owner records their decision, identity, date and any conditions against this baseline revision. A changed baseline requires a new decision or explicit reconfirmation.

Draft test design may proceed while this decision is pending, but must not be presented as approved. This record does not grant test-exit, release or final A16/A17 acceptance.

## Acceptance and handoff

Draft input for test design/review. Scope and source versions are explicit. Human agreement remains PENDING in E09; no approval gate is satisfied. Environment readiness is unverified and execution is outside scope. Correct any newly identified source conflict before relying on the affected behavior.

## Revision history

| Version | Date | Change |
| --- | --- | --- |
| 1.0 | 2026-09-13 | Initial record for this iteration. |
| 1.1 | 2026-09-13 | Updated baseline references to self-contained A05 v1.1; content, IDs and pending decisions preserved. |
