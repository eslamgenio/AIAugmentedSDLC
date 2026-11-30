---
artifact_id: A32
schema_version: "1.0"
artifact_version: null
producer_or_owner: report-test-progress
iteration_id: null
created_at: null
source_artifact_versions: []
status: DRAFT
evidence_refs: []
---

# A32 — Test Progress Outputs

> Template: replace placeholders and remove guidance when creating an artifact. See [template usage](README.md).

- **artifact_id:** A32
- **artifact_name:** Test Progress Outputs
- **iteration_id:** [ITER-xxx]
- **artifact_version:** [1.0]
- **Feature / project:** [Name]
- **Producer / owner:** report-test-progress
- **Prepared by / date:** [Actual author and date]
- **Document status:** DRAFT
- **Scope:** [Included behavior, boundaries and exclusions]
- **Output filename:** `A32_test-progress-outputs_{iteration_id}_v{artifact_version}.md`

## Child Artifact Register

| Child ID | Version | Location |
| --- | --- | --- |
| A32-01 | [Parent artifact_version if embedded; exact child version if separate; otherwise Unknown] | [#a32-01](#a32-01) |
| A32-02 | [Parent artifact_version if embedded; exact child version if separate; otherwise Unknown] | [#a32-02](#a32-02) |
| A32-03 | [Parent artifact_version if embedded; exact child version if separate; otherwise Unknown] | [#a32-03](#a32-03) |

> For a separate child, replace the embedded link with its exact path relative to this artifact. If its location is unverified, write `Unknown`. Do not infer child versions from filenames without evidence. Embedded entries point to the exact anchors below and inherit the explicit parent version. For native evidence, retain its format and link its exact path/revision or checksum.

## Source references

| Source artifact / document | Exact filename or URI | Version / revision | Relevant section / evidence |
| --- | --- | --- | --- |
| [ID or source name] | [Resolvable reference] | [Version or identified snapshot] | [Section or evidence] |

## Required content

Keep these catalog fields identifiable. Values may reference a detailed child section or a native deliverable below instead of duplicating it. Repeat record rows as needed.

| Field | Value or section reference |
| --- | --- |
| `reporting_period` | [Value, evidence or section reference; explicitly identify missing information] |
| `build_scope` | [Value, evidence or section reference; explicitly identify missing information] |
| `planned_executed_counts` | [Value, evidence or section reference; explicitly identify missing information] |
| `status_counts` | [Value, evidence or section reference; explicitly identify missing information] |
| `defects` | [Value, evidence or section reference; explicitly identify missing information] |
| `blockers` | [Value, evidence or section reference; explicitly identify missing information] |
| `forecast` | [Value, evidence or section reference; explicitly identify missing information] |

<a id="a32-01"></a>

## A32-01 — Test progress report with defined status counts

[Provide the following: Test progress report with defined status counts. Use the required fields above; link their detailed values here instead of duplicating them.]

| Deliverable item | Content or native file reference | Supporting source / revision | Open issue / limitation |
| --- | --- | --- | --- |
| [Stable item ID or name] | [Specific content or resolvable file] | [Evidence and version] | [Issue or None] |

<a id="a32-02"></a>

## A32-02 — Coverage, defect and blocker summary

[Provide the following: Coverage, defect and blocker summary. Use the required fields above; link their detailed values here instead of duplicating them.]

| Deliverable item | Content or native file reference | Supporting source / revision | Open issue / limitation |
| --- | --- | --- | --- |
| [Stable item ID or name] | [Specific content or resolvable file] | [Evidence and version] | [Issue or None] |

<a id="a32-03"></a>

## A32-03 — Forecast risks and recommended next actions

[Provide the following: Forecast risks and recommended next actions. Use the required fields above; link their detailed values here instead of duplicating them.]

| Deliverable item | Content or native file reference | Supporting source / revision | Open issue / limitation |
| --- | --- | --- | --- |
| [Stable item ID or name] | [Specific content or resolvable file] | [Evidence and version] | [Issue or None] |

This document reports progress from existing execution records. Counts are reconciled to those records by build and reporting period; the report does not execute tests or grant approval.

## Acceptance and handoff

**Catalog acceptance checks:** Counts reconcile to execution records. Builds and reporting periods are not mixed silently.

- **Check result and evidence:** [Assessed result, with evidence; Pending if not checked]
- **Missing information / open decisions:** [Specific gap, impact and owner; or None]
- **Next consumer / action:** [Applicable consumer and exact artifact version to hand off]

**Catalog handoff lookup:** Consumer and exact input are listed in these handoff rows: H099

**If rejected or incomplete:** Return invalid or incomplete output to report-test-progress. Retain the prior version and regenerate or correct the affected evidence. Failed test findings are valid evidence for triage, not permission to advance.

## Revision history

| Version | Date | Change | Prior version / finding references |
| --- | --- | --- | --- |
| [Version] | [Date] | [Initial draft or actual changes] | [References or Not applicable] |
