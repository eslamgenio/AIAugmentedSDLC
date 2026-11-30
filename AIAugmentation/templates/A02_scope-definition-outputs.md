---
artifact_id: A02
schema_version: "1.0"
artifact_version: null
producer_or_owner: define-scope
iteration_id: null
created_at: null
source_artifact_versions: []
status: DRAFT
evidence_refs: []
---

# A02 — Scope Definition Outputs

> Template: populate front matter from verified project metadata; the two list fields hold exact references, not prose placeholders. Replace placeholders and remove guidance when creating an artifact. See [template usage](README.md).

- **artifact_id:** A02
- **artifact_name:** Scope Definition Outputs
- **iteration_id:** [ITER-xxx]
- **artifact_version:** [1.0]
- **Feature / project:** [Name]
- **Producer / owner:** define-scope
- **Prepared by / date:** [Actual author and date]
- **Document status:** DRAFT
- **Scope:** [Included behavior, boundaries and exclusions]
- **Output filename:** `A02_scope-definition-outputs_{iteration_id}_v{artifact_version}.md`

## Source references

| Source artifact / document | Exact filename or URI | Version / revision | Relevant section / evidence |
| --- | --- | --- | --- |
| [ID or source name] | [Resolvable reference] | [Version or identified snapshot] | [Section or evidence] |

## Required content

Keep these catalog fields identifiable. Values may reference a detailed child section or a native deliverable below instead of duplicating it. Repeat record rows as needed.

| Field | Value or section reference |
| --- | --- |
| `scope_id` | [Value, evidence or section reference; explicitly identify missing information] |
| `included` | [Value, evidence or section reference; explicitly identify missing information] |
| `excluded` | [Value, evidence or section reference; explicitly identify missing information] |
| `constraints` | [Value, evidence or section reference; explicitly identify missing information] |
| `agreement_status` | [Draft, Pending approval, or Approved — use Approved only with an attributable decision covering this exact scope] |

### `goals` records

| Goal | Metric (`metric`) | Target (`target`) | Units or time window | Source or open decision |
| --- | --- | --- | --- | --- |
| [Goal] | [metric] | [target, or Not yet agreed] | [Units or time window] | [Source, or open decision ID] |

## Child Artifact Register

For an embedded child, use the actual parent version and the exact section anchor below. For a separate child, replace the anchor with the verified relative path from this file and use the child's actual version. If a value is not verified, mark it Unknown; never guess or make an unknown path a link.

| Child ID | Version | Location |
| --- | --- | --- |
| A02-01 | [Parent version if embedded; otherwise exact child version or Unknown] | [Scope statement](#a02-01) |
| A02-02 | [Parent version if embedded; otherwise exact child version or Unknown] | [Business goals and success measures](#a02-02) |
| A02-03 | [Parent version if embedded; otherwise exact child version or Unknown] | [Constraints, assumptions and agreement checklist](#a02-03) |

<a id="a02-01"></a>

## A02-01 — Scope statement with inclusions and exclusions

[Provide the following: Scope statement with inclusions and exclusions. Use the required fields above; link their detailed values here instead of duplicating them.]

- **Scope ID:** [Stable scope ID]
- **Release / initiative target:** [Target boundary]

| RQ ID | Parent RQ ID if split | Capability or boundary | Disposition | Decision state | Evidence/decision refs | Rationale or condition |
| --- | --- | --- | --- | --- | --- | --- |
| [RQ ID] | [Parent RQ ID or None] | [Capability or boundary] | [In scope, Out of scope, Deferred, or Undecided] | [Proposed or Confirmed] | [Evidence and decision references] | [Rationale, condition or revisit trigger] |

<a id="a02-02"></a>

## A02-02 — Business goals and success measures

[Provide the following: Business goals and success measures. Use the `goals` records above; link or expand them here instead of duplicating them. Write "Not yet agreed" and link the open decision when no target is supported.]

<a id="a02-03"></a>

## A02-03 — Constraints, assumptions and agreement checklist

[Provide the following: Constraints, assumptions and agreement checklist. Use the required fields above; link their detailed values here instead of duplicating them.]

| Deliverable item | Content or native file reference | Supporting source / revision | Open issue / limitation |
| --- | --- | --- | --- |
| [Constraint, assumption, dependency or open decision ID] | [Content; for dependencies, affected RQ IDs, status and impact] | [Evidence and version] | [Owner, required evidence or approval, or None] |

- **Agreement status:** [Draft, Pending approval, or Approved]
- **Decision reference / approving role or person / date:** [Attributable E09 decision covering this exact scope, or None]

## Handoff to requirements analysis

[In-scope RQ IDs with decision states; dependencies that actually block analysis; deferred, excluded and undecided items kept visible without converting them into acceptance criteria.]

## Acceptance and handoff

**Catalog acceptance checks:** Scope boundaries and measurable goals are consistent. Agreement is not inferred.

- **Check result and evidence:** [Assessed result, with evidence; Pending if not checked]
- **Missing information / open decisions:** [Specific gap, impact and owner; or None]
- **Next consumer / action:** [Applicable consumer and exact artifact version to hand off]

**Catalog handoff lookup:** Consumer and exact input are listed in these handoff rows: H007, H009, H013, H018, H118, H131

**If rejected or incomplete:** Return invalid or incomplete output to define-scope. Retain the prior version and regenerate or correct the affected evidence. Failed test findings are valid evidence for triage, not permission to advance.

## Revision history

| Version | Date | Change | Prior version / finding references |
| --- | --- | --- | --- |
| [Version] | [Date] | [Initial draft or actual changes] | [References or Not applicable] |
