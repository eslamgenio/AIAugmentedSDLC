# define-acceptance-criteria — User guide

Use this skill to turn analyzed requirements into observable, traceable Given/When/Then acceptance criteria. It produces **A04 — Acceptance Criteria Outputs**, which [review-requirements](../review-requirements/README.md) reviews and [plan-testing](../plan-testing/README.md) uses. It does not generate executable tests, approve criteria or settle unresolved product decisions.

## What you need

The minimum input is analyzed requirements, ideally the A03 bundle with its acceptance-criteria handoff. Files and pasted text are acceptable.

The skill reads these when present in the selected iteration folder:

| Artifact | Canonical filename prefix | What it supplies |
| --- | --- | --- |
| A03 | `A03_requirements-analysis-outputs` | Analyzed requirements and criteria eligibility |
| A01 | `A01_requirements-elicitation-outputs` | Source evidence and unresolved intent |
| A02 | `A02_scope-definition-outputs` | Scope decisions |
| E09 | `E09_human-decisions` | Human decisions |
| E01–E03 | `E01_business-context`, `E02_product-and-architecture-context`, `E03_engineering-and-governance-policies` | Business, product and policy context |
| A04 | `A04_acceptance-criteria-outputs` | Existing criteria whose IDs are reused |

Append `_{iteration_id}_v{artifact_version}.md` to each prefix. Explicit paths and versions take precedence.

## Define criteria

```text
Use $define-acceptance-criteria with [A03 file or folder].
```

To choose a different output location, append:

```text
Save the output under [output folder].
```

If the skill is not recognized, use:

```text
Read and follow .agents/skills/define-acceptance-criteria/SKILL.md with [A03 file or folder].
```

## Project-specific conventions

For activity-specific criteria styles, identifiers and output conventions, use the optional `AI/AI-SDLC/AIAugmentation/project_guides/define-acceptance-criteria-guide.md`. The skill checks this guide before working and continues with its generic workflow when it is absent. Guides cannot override higher-priority instructions, explicit user requests, authorization boundaries or the skill's fixed scope.

## What you receive

Without a configured layout, the output is `AI/AI-SDLC/AIAugmentation/artifacts/ITER-001/A04_acceptance-criteria-outputs_ITER-001_v1.0.md`, using the selected iteration. With phase layout, it goes under that iteration's `Requirements/` folder. A supplied output location takes precedence; revisions otherwise stay in the prior A04 folder.

| Section | Contents |
| --- | --- |
| A04-01, A04-02 | One row per criterion: `ac_id`, `req_id`, precondition, action, expected result (Given/When/Then), evidence and kind |
| A04-03 | Boundary questions: question ID, requirement IDs, decision needed and evidence |
| Coverage | Every input requirement with its criteria, status and gap or reason |

Criteria are written for confirmed, ready, in-scope requirements. For proposed, ready, in-scope requirements, criteria are also written but marked **"Proposed — not approved"**; they are never presented as approved. Blocked, not-ready, deferred and out-of-scope requirements get no criteria.

Coverage statuses: `Specified`, `Proposed` (criteria await approval in E09), `Partial` (some obligations unresolved), `Blocked`, `Excluded` and `Deferred`. No threshold, error status, role, default or timing is invented; unresolved rules become boundary questions.

The project uses the [A04 template](../../../AI/AI-SDLC/AIAugmentation/templates/A04_acceptance-criteria-outputs.md).

## Revise and hand off

```text
Use $define-acceptance-criteria to revise [A04 file] using [changed A03, decisions or review findings].
```

Existing `AC-###` IDs are reused for the same obligation; replaced criteria are marked superseded and linked, never reused for different obligations. Prior versions are preserved.

Pass A04 with A02 and A03 to [review-requirements](../review-requirements/README.md).
