---
artifact_id: A04
schema_version: "1.0"
artifact_version: null
producer_or_owner: define-acceptance-criteria
iteration_id: null
created_at: null
source_artifact_versions: []
status: DRAFT
evidence_refs: []
---

# A04 — Acceptance Criteria Outputs

> Template: replace placeholders and remove guidance when creating an artifact. See [template usage](README.md).

- **artifact_id:** A04
- **artifact_name:** Acceptance Criteria Outputs
- **iteration_id:** [ITER-xxx]
- **artifact_version:** [1.0]
- **Feature / project:** [Name]
- **Producer / owner:** define-acceptance-criteria
- **Prepared by / date:** [Actual author and date]
- **Document status:** DRAFT
- **Scope:** [Included behavior, boundaries and exclusions]
- **Output filename:** `A04_acceptance-criteria-outputs_{iteration_id}_v{artifact_version}.md`

## Source references

| Source artifact / document | Exact filename or URI | Version / revision | Relevant section / evidence |
| --- | --- | --- | --- |
| [ID or source name] | [Resolvable reference] | [Version or identified snapshot] | [Section or evidence] |

## Required content

Keep these catalog fields identifiable. Values may reference a detailed child section or a native deliverable below instead of duplicating it. Repeat record rows as needed.

| Field | Value or section reference |
| --- | --- |
| `boundary_questions` | [Value, evidence or section reference; explicitly identify missing information] |

### `criteria` records

| `ac_id` | `req_id` | `precondition` | `action` | `expected` |
| --- | --- | --- | --- | --- |
| [ac_id] | [req_id] | [precondition] | [action] | [expected] |

<a id="a04-01"></a>

## A04-01 — Requirement-linked acceptance criteria

[Provide the following: Requirement-linked acceptance criteria. Use the required fields above; link their detailed values here instead of duplicating them.]

| Deliverable item | Content or native file reference | Supporting source / revision | Open issue / limitation |
| --- | --- | --- | --- |
| [Stable item ID or name] | [Specific content or resolvable file] | [Evidence and version] | [Issue or None] |

<a id="a04-02"></a>

## A04-02 — Given/When/Then scenarios where useful

[Provide the following: Given/When/Then scenarios where useful. Use the required fields above; link their detailed values here instead of duplicating them.]

| Deliverable item | Content or native file reference | Supporting source / revision | Open issue / limitation |
| --- | --- | --- | --- |
| [Stable item ID or name] | [Specific content or resolvable file] | [Evidence and version] | [Issue or None] |

<a id="a04-03"></a>

## A04-03 — Unresolved examples and boundary questions

[Provide the following: Unresolved examples and boundary questions. Use the required fields above; link their detailed values here instead of duplicating them.]

| Deliverable item | Content or native file reference | Supporting source / revision | Open issue / limitation |
| --- | --- | --- | --- |
| [Stable item ID or name] | [Specific content or resolvable file] | [Evidence and version] | [Issue or None] |

## Coverage

| Requirement | Criteria | Status | Gap or reason |
| --- | --- | --- | --- |
| [Requirement ID] | [Criterion IDs or None] | [Specified, Proposed, Partial, Blocked, Excluded, or Deferred] | [Question ID, decision, or scope evidence as applicable; for Proposed, the pending approval] |

Criteria written for proposed (unapproved) requirements are marked "Proposed — not approved" in their rows and have coverage status `Proposed`; they are not approved acceptance criteria.

## Child Artifact Register

| Child ID | Version | Location |
| --- | --- | --- |
| A04-01 | [Parent artifact version if embedded; exact child version if separate; Unknown if unverified] | [`#a04-01` if embedded; actual relative file path if separate; Unknown if unverified] |
| A04-02 | [Parent artifact version if embedded; exact child version if separate; Unknown if unverified] | [`#a04-02` if embedded; actual relative file path if separate; Unknown if unverified] |
| A04-03 | [Parent artifact version if embedded; exact child version if separate; Unknown if unverified] | [`#a04-03` if embedded; actual relative file path if separate; Unknown if unverified] |

## Acceptance and handoff

**Catalog acceptance checks:** Every criterion links to a requirement and describes observable behavior.

- **Check result and evidence:** [Assessed result, with evidence; Pending if not checked]
- **Missing information / open decisions:** [Specific gap, impact and owner; or None]
- **Next consumer / action:** [Applicable consumer and exact artifact version to hand off]

**Catalog handoff lookup:** Consumer and exact input are listed in these handoff rows: H013, H023, H031, H043, H046, H050, H058, H064, H086, H105, H109

**If rejected or incomplete:** Return invalid or incomplete output to define-acceptance-criteria. Retain the prior version and regenerate or correct the affected evidence. Failed test findings are valid evidence for triage, not permission to advance.

## Revision history

| Version | Date | Change | Prior version / finding references |
| --- | --- | --- | --- |
| [Version] | [Date] | [Initial draft or actual changes] | [References or Not applicable] |
