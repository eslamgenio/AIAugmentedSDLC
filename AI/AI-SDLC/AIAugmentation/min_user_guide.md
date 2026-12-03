# Dev Skill Kit — Quick start

You need an AI agent that can read the skill instructions and your project's
requirements and acceptance criteria. The skills themselves need no Python setup.

1. **Install the kit.** Follow [installation and prerequisites](README.md#install-or-update-the-kit).
   The updater supports first-time setup and later upgrades. It updates the
   kit guides inside `AI/AI-SDLC/AIAugmentation/`, installs the workflow definitions in
   `AI/AI-SDLC/AIAugmentation/workflows/` and preserves your project root README.
   It creates missing `Requirements`, `Solution Design`, `Test Preparation`,
   `Test Execution` and `External Inputs` folders under `AI/AI-SDLC/AIAugmentation/artifacts/ITER-001/`,
   preserving existing content. Use `-IterationId ITER-002` to select another
   iteration; add `-WhatIf` to preview without changing files or folders.
2. **Configure your project.** Move `AI/AI-SDLC/AGENTS.team.md` to the project
   root and rename it to `AGENTS.md`. If `AGENTS.md` already exists, merge the
   content into it instead and delete `AGENTS.team.md`; repeat this merge after
   each update ([details](README.md#set-up-agentsmd)). Then complete its
   [project context](README.md#complete-the-project-context). Add
   [optional project guides](project_guides/README.md) only when
   activity-specific conventions are needed.
3. **Start with requirements.** If you do not already have a usable baseline,
   use [the five Requirements skills](README.md#use-the-sixteen-skills) in order:
   [elicit requirements](../../../.agents/skills/elicit-requirements/README.md) (A01),
   [define scope](../../../.agents/skills/define-scope/README.md) (A02),
   [analyze requirements](../../../.agents/skills/analyze-requirements/README.md) (A03),
   [define acceptance criteria](../../../.agents/skills/define-acceptance-criteria/README.md) (A04),
   then [review](../../../.agents/skills/review-requirements/README.md) the exact artifact
   revisions (A05). Leave unanswered rules open. Requirements still awaiting
   approval get criteria labelled "Proposed — not approved". A draft or review
   does not grant approval.
4. **Plan testing.** Bring the reviewed baseline and acceptance criteria to the
   [test planning guide](../../../.agents/skills/plan-testing/README.md) to produce
   A15: scope, risk priorities, levels, responsibilities, environment needs and
   measurable entry, exit and suspension criteria. Missing owners or dates stay open.
5. **Create test cases.** Bring a usable requirements baseline, acceptance
   criteria and the A15 plan when available to the [creation guide](../../../.agents/skills/create-test-cases/README.md).
   Record pending decisions and restrict work to what the evidence supports.
6. **Review coverage.** Use the same baseline and the exact A16 revision with
   the [coverage review guide](../../../.agents/skills/review-test-coverage/README.md).
   Revise and re-review on new versions when needed.
7. **Prepare resources and automation.** Use the [test resources guide](../../../.agents/skills/prepare-test-resources/README.md)
   to produce A18: permitted synthetic or masked datasets, environment setup and a
   readiness record with evidence. Then use the [test automation guide](../../../.agents/skills/build-test-automation/README.md)
   to produce A19 for the selected cases, with fixtures, run configuration and
   recorded validation. Name the environment and commands when you want setup or
   validation run; otherwise readiness stays UNVERIFIED and checks NOT VALIDATED.
8. **Execute tests.** When you are ready to run tests, name the build, the
   environment you are authorized to test and the commands to use, then use the
   [integration](../../../.agents/skills/execute-integration-tests/README.md),
   [functional](../../../.agents/skills/execute-functional-tests/README.md),
   [non-functional](../../../.agents/skills/execute-nonfunctional-tests/README.md) or
   [regression](../../../.agents/skills/execute-regression-tests/README.md) guide to
   produce A28–A31. The skills can also record a run that already happened.
   Failed results become defect candidates; blocked and not-run tests keep their reasons.
9. **Report progress.** Use the [progress guide](../../../.agents/skills/report-test-progress/README.md)
   to produce A32 from the execution records, with counts per build and reporting period.
10. **Assess test readiness.** Use the [readiness guide](../../../.agents/skills/assess-test-readiness/README.md)
   to assess each A15 exit criterion for a candidate build and produce A33 with a
   READY or NOT READY recommendation. The human test owner makes the exit decision.

**Or run the steps as a workflow.** Instead of starting each skill yourself, use the
[workflow orchestrator](../../../.agents/skills/orchestrate-sdlc-workflow/README.md):
`Use $orchestrate-sdlc-workflow for ITER-001.` It runs steps 3–10 in order from a
[workflow file](workflows/README.md), checks each artifact before moving on and stops
at every human checkpoint, missing input or gate on hold. Use `requirements-only` or
`test-preparation` from the same folder to run part of the flow. To resume after a
stop, answer its question and say `continue`; it re-reads the artifacts, so a new
session works too.

Use the matching [Markdown templates](templates/README.md) for handoffs.
The resource and automation skills never use real personal data or change
application code. The execution skills run tests only when asked and never deploy,
fix defects or change code. No skill approves scope or test plans, grants test exit or authorizes release.

For later releases, return to [install or update](README.md#install-or-update-the-kit),
then review and commit the changes in your project.
