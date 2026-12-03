# analyze-requirements — User guide

Use this skill to analyze elicited or scoped requirements for consistency, conflicts, priority rationale and testability, and to normalize them into traceable obligations. It produces **A03 — Requirements Analysis Outputs**, which [define-acceptance-criteria](../define-acceptance-criteria/README.md) reads. It does not elicit needs, approve scope, write acceptance criteria or perform the independent requirements review.

## What you need

The minimum input is the requirements to analyze, ideally the versioned A01 brief and A02 scope baseline. Equivalent documents or pasted excerpts are acceptable.

The skill reads these when present in the selected iteration folder:

| Artifact | Canonical filename prefix | What it supplies |
| --- | --- | --- |
| A01 | `A01_requirements-elicitation-outputs` | Needs, candidate requirements and questions |
| A02 | `A02_scope-definition-outputs` | Scope boundaries and decision states |
| E09 | `E09_human-decisions` | Approved decisions and pending agreement |

Append `_{iteration_id}_v{artifact_version}.md` to each prefix. Explicit paths and versions take precedence. Historical JSON is read only when explicitly supplied; no JSON is produced.

## Analyze requirements

```text
Use $analyze-requirements with [A01 and A02 files or folder].
```

To choose a different output location, append:

```text
Save the output under [output folder].
```

If the skill is not recognized, use:

```text
Read and follow .agents/skills/analyze-requirements/SKILL.md with [A01 and A02 files or folder].
```

## Project-specific conventions

For activity-specific vocabulary, priority schemes and output conventions, use the optional `AI/AI-SDLC/AIAugmentation/project_guides/analyze-requirements-guide.md`. The skill checks this guide before working and continues with its generic workflow when it is absent. Guides cannot override higher-priority instructions, explicit user requests, authorization boundaries or the skill's fixed scope.

## What you receive

Without a configured layout, the output is `AI/AI-SDLC/AIAugmentation/artifacts/ITER-001/A03_requirements-analysis-outputs_ITER-001_v1.0.md`, using the selected iteration. With phase layout, it goes under that iteration's `Requirements/` folder. A supplied output location takes precedence; revisions otherwise stay in the prior A03 folder.

| Section | Contents |
| --- | --- |
| A03-01, A03-03 | One testable obligation per row: ID, requirement, evidence, scope, analysis state, testability, priority, rationale, constraints and dependencies |
| A03-02 | Current and resolved conflicts, and clarification status per question or decision |
| Handoff | Which IDs are eligible for approved or for proposed criteria, and why the rest are not |

Analysis states are `confirmed`, `proposed`, `blocked`, `out-of-scope` and `deferred`; testability is `ready` or `not-ready`. Eligibility for criteria:

| Item | Eligible for |
| --- | --- |
| In scope, `confirmed` + `ready` | Approved acceptance criteria |
| In scope, `proposed` + `ready` | Proposed criteria only, labelled unapproved until E09 evidence confirms them |
| `blocked`, `not-ready`, `deferred`, `out-of-scope` | No criteria |

Missing priorities stay `Unknown`; suggested priorities are labelled proposed. No rule, value or priority is filled in.

The project uses the [A03 template](../../../AI/AI-SDLC/AIAugmentation/templates/A03_requirements-analysis-outputs.md).

## Revise and hand off

```text
Use $analyze-requirements to revise [A03 file] using [new decisions or changed A01/A02].
```

Upstream IDs are preserved verbatim; split items keep a parent and child IDs such as `RQ-007.a`, and duplicates are linked as aliases. Every incoming ID is accounted for as retained, split, aliased or excluded. Prior versions are preserved.

Pass A03 to [define-acceptance-criteria](../define-acceptance-criteria/README.md).
