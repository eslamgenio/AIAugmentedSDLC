# Workflows and skill contracts

A workflow file lists which skills run, in which order, and where a person must decide before the run continues. The [orchestrate-sdlc-workflow](../../../../.agents/skills/orchestrate-sdlc-workflow/README.md) skill follows it. Each skill's `contract.yaml` declares what that skill needs and produces. Both are plain YAML so that a deterministic runner can read the same files later.

## Workflows in this kit

| File | Steps | Use it when |
| --- | --- | --- |
| [requirements-to-readiness.yaml](requirements-to-readiness.yaml) | A01–A05, A15–A19, A28–A33 | You start from stakeholder notes and want to reach a test-exit assessment |
| [requirements-only.yaml](requirements-only.yaml) | A01–A05 | You need a reviewed requirements baseline only |
| [test-preparation.yaml](test-preparation.yaml) | A15–A19 | You already have A04 and A05, or requirements you supply |

## Workflow file format

```yaml
workflow_version: 1
name: requirements-only            # used in the run log filename
description: One line shown to users.
steps:
  - { skill: elicit-requirements }
  - { skill: review-requirements, checkpoint: human }
  - { skill: execute-regression-tests, optional: true }
rework:
  - { after: review-requirements, when: "A05 recommendation is REVISE", go_to: define-acceptance-criteria }
```

| Key | Meaning |
| --- | --- |
| `steps[].skill` | A skill folder name under `.agents/skills/`. Steps run in the listed order. |
| `steps[].checkpoint: human` | Stop after this step until the user confirms the artifact version. |
| `steps[].optional: true` | The user may skip the step; the reason is logged. |
| `rework[]` | When a gate is on hold after `after`, offer to return to `go_to` (a step in this workflow, or `stop`). The user decides. |

Inputs and outputs are not repeated in the workflow; they come from the contracts. A workflow may start mid-flow, as `test-preparation.yaml` does; the required inputs of its first steps must then already exist in the iteration.

## Contract file format

Each skill folder has a `contract.yaml` next to its `SKILL.md`:

```yaml
contract_version: 1
skill: plan-testing
produces:
  id: A15
  filename: A15_test-planning-outputs_{iteration_id}_v{artifact_version}.md
  phase_folder: Test Preparation
  template: AI/AI-SDLC/AIAugmentation/templates/A15_test-planning-outputs.md
requires:
  - { id: A05, need: required, use: "Reviewed requirements baseline and review gate" }
  - { id: A06, need: optional, use: "Risk register" }
gate: null
needs_from_user: []
```

| Key | Meaning |
| --- | --- |
| `produces` | The bundle the skill writes, its canonical filename pattern, phase folder and template. |
| `requires[]` | Input bundles. `required` inputs must exist before the step runs; `optional` inputs are used when present. |
| `requires_any_of` | At least one of these bundles must exist (for example one execution record before progress reporting). |
| `gate` | For review and assessment skills: the recommendation values that let the workflow continue (`pass`) or stop it (`hold`), and where human approval is recorded. |
| `needs_from_user[]` | Information the user must supply, such as a build, environment and commands. `unless_present` names an artifact that can supply it instead. |

The contract summarizes the skill's **Named input artifacts** section. The `SKILL.md` remains the authority on how the skill works; when you change a skill's inputs or output, update its contract in the same change.

## Write your own workflow

Copy a workflow file under a new name and edit the copy. Keep the order consistent with the contracts: a step should come after the steps that produce its required inputs. Keep the human checkpoints your team needs; removing a checkpoint does not remove the human approvals the skills require. Updates of the kit overwrite files with the kit's names, so do not edit the shipped files in place.
