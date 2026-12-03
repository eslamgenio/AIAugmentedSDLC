# review-requirements — User guide

Use this skill to independently review a Requirements-phase packet (scope, requirements and acceptance criteria) before test design, or to verify closure against a revised packet. It produces **A05 — Requirements Review Outputs**, which [plan-testing](../plan-testing/README.md) and test design read as the reviewed baseline and gate. It does not rewrite source artifacts, approve requirements or run tests.

## What you need

The minimum input is the requirements and criteria to review, ideally pinned A02, A03 and A04 revisions. If only unversioned text is supplied, it is reviewed as a snapshot.

The skill reads these when present in the selected iteration folder:

| Artifact | Canonical filename prefix | What it supplies |
| --- | --- | --- |
| A02 | `A02_scope-definition-outputs` | Scope, exclusions and deferrals |
| A03 | `A03_requirements-analysis-outputs` | Analyzed requirements |
| A04 | `A04_acceptance-criteria-outputs` | Acceptance criteria and coverage |
| E01, E03, E04 | `E01_business-context`, `E03_engineering-and-governance-policies`, `E04_delivery-planning-records` | Primary source evidence |
| E09 | `E09_human-decisions` | Authorized decisions and agreement |
| A05 | `A05_requirements-review-outputs` | Prior review, for closure |

Append `_{iteration_id}_v{artifact_version}.md` to each prefix. The skill uses the versions requested or designated authoritative, not whichever file is newest.

## Review requirements

```text
Use $review-requirements with [pinned A01–A04 revisions]. Flag blockers and pending approvals.
```

To choose a different output location, append:

```text
Save the output under [output folder].
```

If the skill is not recognized, use:

```text
Read and follow .agents/skills/review-requirements/SKILL.md with [pinned revisions].
```

## Project-specific conventions

For activity-specific review priorities, finding categories and output conventions, use the optional `AI/AI-SDLC/AIAugmentation/project_guides/review-requirements-guide.md`. The skill checks this guide before working and continues with its generic workflow when it is absent. Guides cannot override higher-priority instructions, explicit user requests, authorization boundaries or the skill's fixed scope.

## What you receive

Without a configured layout, the output is `AI/AI-SDLC/AIAugmentation/artifacts/ITER-001/A05_requirements-review-outputs_ITER-001_v1.0.md`, using the selected iteration. With phase layout, it goes under that iteration's `Requirements/` folder. A supplied output location takes precedence; revisions otherwise stay in the prior A05 folder.

| Section | Contents |
| --- | --- |
| A05-01 | Findings (`RR-###`) with status, category, priority, affected IDs, gap, consequence and next action |
| A05-02 | Proposed baseline or source pointers with the revision table |
| A05-03 | Agreement record with pending decisions |

The overall gate is the worst status in the requested scope:

| Gate | Meaning |
| --- | --- |
| **READY** | Revisions identified, expected outcomes evidenced, no material finding left in scope |
| **REVISE** | Intended behavior is established, but wording, coverage or assertions need correction |
| **BLOCKED** | A required source or consequential decision is missing or conflicting |

Findings are `OPEN`, `CLOSED` or `UNVERIFIED`. Criteria marked "Proposed — not approved" are reviewed like any other, but approval still requires E09 evidence: READY does not approve a proposed baseline, and it does not mean the implementation or its tests passed.

The project uses the [A05 template](../../../AI/AI-SDLC/AIAugmentation/templates/A05_requirements-review-outputs.md) and the [review format](references/review-format.md).

## Verify closure and hand off

```text
Use $review-requirements to verify closure of [A05 file] against [revised A02–A04 files].
```

Every prior open finding is re-checked against the exact revised evidence; `RR-###` IDs are kept for the same issue and never recycled. Without a prior review, a fresh review is performed. Source artifacts stay untouched; suggested edits are proposals.

Pass A05 to [plan-testing](../plan-testing/README.md).
