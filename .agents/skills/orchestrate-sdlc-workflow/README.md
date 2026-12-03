# orchestrate-sdlc-workflow — User guide

Use this skill to run several Dev Skill Kit skills in sequence for one iteration, instead of starting each skill yourself. It follows a workflow file, runs one skill at a time, checks each output before moving on and stops whenever a person needs to decide something. It produces no SDLC bundle of its own; each step's skill produces its usual artifact.

## What you need

- The skills listed in the workflow, each with its `contract.yaml` in `.agents/skills/<skill>/`.
- A workflow file from `AI/AI-SDLC/AIAugmentation/workflows/`. See the [workflows guide](../../../AI/AI-SDLC/AIAugmentation/workflows/README.md).
- The inputs the first step needs: for the default workflow, stakeholder notes or a business brief (E01).
- An active iteration, set in `AGENTS.md` or named in your request.

| Workflow | Steps | Starts from |
| --- | --- | --- |
| `requirements-to-readiness` (default) | A01–A05, A15–A19, A28–A33 | Stakeholder notes or E01 |
| `requirements-only` | A01–A05 | Stakeholder notes or E01 |
| `test-preparation` | A15–A19 | Existing A04 and A05, or requirements you supply |

## Run a workflow

Open the project in Codex and run from the project root:

```text
Use $orchestrate-sdlc-workflow for ITER-001.
```

To choose a workflow or run one step at a time, add:

```text
Use $orchestrate-sdlc-workflow with AI/AI-SDLC/AIAugmentation/workflows/test-preparation.yaml for ITER-001, one step at a time.
```

To continue after a stop, answer the question it asked and say `continue`. The skill re-reads the artifacts each time, so you can also continue in a new session.

If the skill is not recognized, use:

```text
Read and follow .agents/skills/orchestrate-sdlc-workflow/SKILL.md for ITER-001.
```

## Where it stops

The skill always stops and reports when:

- A **human checkpoint** is reached: after requirements review (A05), test planning (A15), coverage review (A17) and the test-exit assessment (A33) in the default workflow. Confirm to continue. Your confirmation lets the workflow continue; formal approval still belongs in E09.
- A **gate** is on hold: A05 or A17 is REVISE or BLOCKED, or A33 is NOT READY. It offers the rework step from the workflow, for example revising A16 after A17 findings.
- A **required input** is missing, such as E01 for elicitation or a deployed build for execution.
- It needs **information only you can give**: the build, the environment you are authorized to test and the commands, a reporting period or a candidate build.
- An output **fails its checks**: wrong filename, missing front matter keys or mismatched versions.

Integration, non-functional and regression execution are optional steps. The skill asks whether to run, record or skip each one, and logs the reason for a skip.

## How it keeps the order

The next step is always computed from the artifacts on disk, never remembered. A step is done only when its artifact exists, passes the checks and is not older than the inputs it used. If an earlier artifact gets a new version, later artifacts become stale and their steps run again in order.

## What you receive

- The artifacts of each skill that ran, in their usual locations.
- A run log, `workflow-run_{workflow}_{iteration_id}.md`, in the iteration folder. It lists each step, its result, the artifact version, the inputs used, the checks and your confirmations. It is an audit trail, not approval evidence.

## Project-specific conventions

Use the optional `AI/AI-SDLC/AIAugmentation/project_guides/orchestrate-sdlc-workflow-guide.md` to set a default workflow, iteration or run mode. To change the order or the checkpoints, copy a workflow file under a new name and edit the copy; see the [workflows guide](../../../AI/AI-SDLC/AIAugmentation/workflows/README.md).

The orchestrator never approves requirements or plans, grants test exit, deploys, fixes defects or changes application code.
