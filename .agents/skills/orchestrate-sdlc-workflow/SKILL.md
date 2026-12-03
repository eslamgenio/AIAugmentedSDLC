---
name: orchestrate-sdlc-workflow
description: DSK Run a defined sequence of Dev Skill Kit skills for one iteration from a YAML workflow, choosing each next step from the artifacts on disk, checking required inputs, gates and each output before moving on, and stopping at human checkpoints. Coordinates the existing skills and keeps a run log; produces no SDLC bundle of its own, does not replace any skill's procedure, and never grants approval, waives a gate or authorizes test execution.
---

# Orchestrate an SDLC workflow

Guide one iteration through the steps of a workflow file, one skill at a time. Each skill still does its own work by following its own `SKILL.md`. This skill decides which skill runs next, confirms it can run, confirms it produced a valid artifact and records the result.

The user starts a workflow explicitly. That request is the user's permission to continue from one listed step to the next, up to the next human checkpoint. It does not extend to steps outside the workflow, to test execution without a named build, environment and commands, or to any approval.

## Optional project guide

Before starting, look for `AI/AI-SDLC/AIAugmentation/project_guides/orchestrate-sdlc-workflow-guide.md` relative to the project root. If it exists, read it and apply its relevant project-specific conventions together with this skill, such as a default workflow, iteration or run mode. If it is absent, continue with the generic instructions here. The guide does not override higher-priority instructions, the user's explicit request or this skill's checkpoint and authorization boundaries.

## Inputs

- **Workflow:** the file the user names, otherwise the project guide's default, otherwise `AI/AI-SDLC/AIAugmentation/workflows/requirements-to-readiness.yaml`. List the files in `AI/AI-SDLC/AIAugmentation/workflows/` when the choice is unclear.
- **Contracts:** `.agents/skills/<skill>/contract.yaml` for every skill in the workflow. A contract declares the bundle the skill `produces` (ID, filename pattern, phase folder, template), what it `requires` (`required` or `optional` artifact IDs, and `requires_any_of`), the `gate` it sets, if any, and what it `needs_from_user`. If a contract is missing or unreadable, stop and report it; do not reconstruct it from memory.
- **Iteration:** the active iteration from the user or project context. Use `AI/AI-SDLC/AIAugmentation/artifacts/<iteration_id>/` unless the project context configures another artifact root. Never use files from another iteration unless the user supplies them.
- **Run mode:** `until-checkpoint` (default) runs steps until a human checkpoint, a missing input, a hold gate or the end. `one-step` runs exactly one step and stops. Use the mode the user asks for.

## Run the workflow

Repeat this loop. Recompute everything from files at the start of each pass; never rely on what you remember from an earlier pass, an earlier conversation or the run log.

1. **Read the state.** For each workflow step, find its `produces` artifact in the iteration root and its subfolders, following the input discovery rules in `AGENTS.md`. For each candidate, read its YAML front matter. Use the highest artifact version. If two files claim the same ID and version, stop and ask which one is authoritative.
2. **Choose the next step.** Walk the steps in workflow order. The next step is the first one that is not complete. A step is complete when its artifact exists, passes the output checks in step 7 or was accepted by the user under that step, and is not stale. It is stale when its `source_artifact_versions` records an older version of a required input than the one now present. A step marked `optional: true` that the user or a recorded reason has skipped counts as complete. Never run a step that comes after an incomplete one.
3. **Check required inputs.** Every `required` input must exist in the iteration, unless the contract notes an accepted substitute (for example requirements the user supplies instead of A05) and the user has supplied it. Every `requires_any_of` list must have at least one artifact present. If an input produced by an earlier step is missing, return to that step. If it comes from outside the workflow (an E bundle or an unimplemented A bundle such as A26), stop and ask the user for it. Missing optional inputs never block a step; the skill records them as limitations.
4. **Check earlier gates.** For each completed step whose contract has a `gate`, read the recommendation from that artifact's body (for example the A05 readiness recommendation or the A17 review recommendation). If the value is missing, ambiguous or not one of the contract's `pass` or `hold` values, treat it as a hold: stop, quote what the artifact says and ask the user how to proceed. If it is in `hold`, stop. Report the value and the findings that caused it, and offer the matching `rework` entry from the workflow. Apply rework only when the user agrees. Rework creates a new version of the earlier artifact, which makes later artifacts stale under step 2.
5. **Stop at checkpoints.** If the previous completed step has `checkpoint: human` and the run log does not record the user's confirmation for that artifact version, stop. Show what the person must decide, such as approving the requirements baseline in E09, accepting the test plan, or making the test-exit decision. Continue only after the user confirms in the conversation, and record the confirmation in the run log. A user's confirmation lets the workflow continue; it is not recorded approval in E09, and you must not write E09 on the user's behalf unless they ask you to record their decision there.
6. **Collect user inputs, then run one skill.** If the contract lists `needs_from_user` items that are not already supplied or covered by an `unless_present` artifact, ask for them and stop. Never guess a build, environment, command or reporting period. For optional execution steps, ask whether to run, record or skip them, and record the reason for a skip. Then read the step's `SKILL.md` and follow it completely, including its own optional project guide, template and output checks. Pass it the exact input files and versions you found.
7. **Verify the output.** Confirm all of the following before treating the step as complete:
   - The file exists with the contract's filename pattern and the iteration and version substituted, in the contract's `phase_folder` when phase layout is configured, or in the iteration root otherwise.
   - The front matter parses, contains each of the nine canonical keys exactly once, and its `artifact_id`, `iteration_id` and `artifact_version` match the filename.
   - `source_artifact_versions` names the version of every required input that was used.
   - The template's required sections are present: a section for each child ID of the bundle (for example `A15-01`), `## Child Artifact Register`, `## Acceptance and handoff` and `## Revision history`. Other template headings are guidance and are not checked here; the skill's own output checks cover them.
   If a check fails for an artifact produced in this run, the step is not complete. Report the failure, let the skill correct it in a new version, and do not move on.

   For an artifact that already existed before this run, such as one produced before the kit had contracts, a check failure is reported but does not by itself make the step incomplete. Show the user which checks failed and ask whether to accept the artifact as it is or revise it with its skill. Record the choice in the run log as `ACCEPTED BY USER — checks failed: …` or as a rework. When `source_artifact_versions` does not record a required input, staleness cannot be determined for that input: say so in the report instead of assuming the artifact is current.
8. **Record the step.** Append a row to the run log (below).
9. **Continue or stop.** In `until-checkpoint` mode, return to step 1. Stop at the first checkpoint, hold gate, missing input, failed check or the end of the workflow.

## Run log

Keep one Markdown run log per workflow and iteration: `workflow-run_{workflow_name}_{iteration_id}.md` in the iteration root. Create it on the first run and append to it on later runs; never rewrite earlier rows. Start it with a short header naming the workflow file, iteration and artifact root, then a table:

| When (UTC) | Step | Skill | Result | Artifact and version | Inputs used | Checks | Note |
| --- | --- | --- | --- | --- | --- | --- | --- |

Use these results: `COMPLETED`, `SKIPPED — reason`, `STOPPED — checkpoint`, `STOPPED — gate <value>`, `STOPPED — missing <input>`, `FAILED CHECK — detail`, `CONFIRMED BY USER`, `ACCEPTED BY USER — checks failed: detail`. Link artifacts with relative paths.

The run log is an audit trail, not the source of truth for progress. When the log and the artifacts disagree, the artifacts win: report the mismatch and add a row that records it. The only rows read back from the log are `CONFIRMED BY USER` and `ACCEPTED BY USER` rows, and each applies only to the exact artifact version named in that row; a new version needs a new confirmation. The log is not an SDLC artifact, has no template and must not be used as approval evidence.

## Boundaries

- Do not do a skill's work yourself, merge two steps into one, change the step order or add steps that are not in the workflow. A user who wants a different order can choose or write another workflow file.
- Do not modify skills, contracts, workflows or templates while running a workflow. Report suggested improvements separately.
- Do not mark a hold gate as passed, treat READY as approval, write approvals for the user, deploy, fix defects or change application code.
- Run tests only through an execution skill, and only with the build, environment and commands the user named for that run.
- Preserve every input and earlier artifact version, as each skill requires.

## Report

At each stop, report briefly:

- The workflow, iteration and run mode.
- Each step completed in this run, with links to the artifacts and their versions.
- Why the run stopped, and exactly what the user must decide or supply to continue.
- The next step that will run once that happens.
- Any skipped optional step with its reason, and any stale artifact detected.
