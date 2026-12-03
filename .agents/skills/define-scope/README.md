# define-scope — User guide

Use this skill to define or update the boundaries of a release, feature or initiative from a brief or elicited requirements. It produces **A02 — Scope Definition Outputs**, which [analyze-requirements](../analyze-requirements/README.md) reads as its scope baseline. It does not elicit needs, design the solution or approve scope: a scope proposal is not approval of that proposal.

## What you need

The minimum input is a release target or goal and an elicitation brief or equivalent requirements. Files and pasted text are acceptable. If the boundary is unclear, the skill labels a working interpretation and keeps affected items provisional.

The skill reads these when present in the selected iteration folder:

| Artifact | Canonical filename prefix | What it supplies |
| --- | --- | --- |
| A01 | `A01_requirements-elicitation-outputs` | Needs, candidate requirements and open questions |
| E01 | `E01_business-context` | Business goals and constraints |
| E02 | `E02_product-and-architecture-context` | Existing product boundaries |
| E03 | `E03_engineering-and-governance-policies` | Policy constraints |
| E04 | `E04_delivery-planning-records` | Budget and schedule constraints |
| E09 | `E09_human-decisions` | Recorded scope decisions and approvals |

Append `_{iteration_id}_v{artifact_version}.md` to each prefix. Explicit paths and versions take precedence; unverified versions are not silently substituted. Duplicate candidates or conflicting sources are flagged before use.

## Define scope

```text
Use $define-scope with [A01 file or folder] for [release or initiative].
```

To choose a different output location, append:

```text
Save the output under [output folder].
```

If the skill is not recognized, use:

```text
Read and follow .agents/skills/define-scope/SKILL.md with [A01 file or folder].
```

## Project-specific conventions

For activity-specific boundaries, identifiers and output conventions, use the optional `AI/AI-SDLC/AIAugmentation/project_guides/define-scope-guide.md`. The skill checks this guide before working and continues with its generic workflow when it is absent. Guides cannot override higher-priority instructions, explicit user requests, authorization boundaries or the skill's fixed scope.

## What you receive

Without a configured layout, the output is `AI/AI-SDLC/AIAugmentation/artifacts/ITER-001/A02_scope-definition-outputs_ITER-001_v1.0.md`, using the selected iteration. With phase layout, it goes under that iteration's `Requirements/` folder. A supplied output location takes precedence; revisions otherwise stay in the prior A02 folder.

| Section | Contents |
| --- | --- |
| A02-01 | Scope ID, target and scope register: `RQ ID`, parent if split, capability, disposition, decision state, evidence and rationale |
| A02-02 | Goals with metric, target, units or time window and source; "Not yet agreed" when no target is supported |
| A02-03 | Constraints, assumptions, dependencies, open decisions and agreement status |
| Handoff | In-scope items with decision states and the dependencies that block analysis |

Each item gets one disposition: **In scope**, **Out of scope**, **Deferred** or **Undecided**. Proposed and confirmed inclusions are kept distinct. Agreement status is `Draft`, `Pending approval` or `Approved`; `Approved` needs an attributable decision covering this exact scope. Silence, a checklist or a priority label is not approval.

The project uses the [A02 template](../../../AI/AI-SDLC/AIAugmentation/templates/A02_scope-definition-outputs.md).

## Revise and hand off

```text
Use $define-scope to revise [A02 file] using [new decisions or feedback].
```

Existing IDs are preserved and never reused for different content; new local IDs are chosen so they do not clash with IDs already in the inputs. Partly included requirements are split into slices such as `RQ-004.a`. Approval carries forward only for unchanged boundaries.

Pass A02 with A01 to [analyze-requirements](../analyze-requirements/README.md). Deferred, excluded and undecided items stay visible; they are not converted into acceptance criteria.
