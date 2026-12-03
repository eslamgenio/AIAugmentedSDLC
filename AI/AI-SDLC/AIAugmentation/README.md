# Dev Skill Kit

**Reusable, project-agnostic AI-agent skills for the software development lifecycle.**

Dev Skill Kit helps teams turn development activities into repeatable workflows
that an AI agent can perform or assist with inside an existing project.

## Our target

Support an end-to-end, increasingly autonomous SDLC from requirements and
solution design through development, testing, release, and maintenance.
Each skill focuses on one activity and produces artifacts that can become
inputs to subsequent activities, with human decisions and approvals where required.

The intended flow is:

**Requirements → Design → Development → Testing → Release → Maintenance**

This is the target, not a fully implemented workflow. The implemented skills can be
run in sequence with the [workflow orchestrator](#run-a-workflow).

## Why use Dev Skill Kit?

- **Reduce repetitive work:** give agents reusable procedures for common activities.
- **Keep outputs consistent:** use shared artifact structures and review criteria.
- **Maintain traceability:** connect outputs to their requirements, sources, and revisions.
- **Adapt to your project:** keep domain rules and local conventions in project
  instructions and optional guides, while shared skills remain reusable.

## Available today

v2.0.2 provides sixteen skills plus the `orchestrate-sdlc-workflow`
orchestrator. The skills are five for Requirements (A01–A05), five for
Test Preparation (A15–A19) and six for Test Execution (A28–A33). See
[inputs, outputs and examples](#use-the-sixteen-skills).

**Working flow:** Requirements → Plan testing → Create test cases → Review coverage →
Prepare test resources → Build test automation → Execute tests → Report progress →
Assess test readiness.

These skills capture, analyze and review requirements, plan testing, design and review tests,
prepare test data, environments and automation, execute or record tests, report progress,
and assess readiness against exit criteria.
The execution skills run tests only when asked, against an identified build and
environment; none of the skills deploys, fixes defects or grants approval. The
[workflow orchestrator](#run-a-workflow) can run them in sequence, stopping at every human
checkpoint. Skills for other lifecycle activities and a deterministic workflow runner are
not yet implemented. Human owners retain test-exit and release decisions.

An optional, separately supplied workbook describes **45 proposed skills** and
**48 activity or decision-gate associations** in the wider framework.

## Get started

Follow the [quick start](min_user_guide.md), configure your project context,
and supply your own requirements and acceptance criteria. Sample data and the
broader framework catalog are not required. The skills flag missing information
rather than inventing expected behavior.

## Documentation

- [Install or update the kit](#install-or-update-the-kit)
- [Configure project context](#complete-the-project-context)
- [Use the sixteen skills](#use-the-sixteen-skills)
- [Run a workflow](#run-a-workflow)
- [Customize individual skills with project guides](project_guides/README.md)
- [Artifact templates](templates/README.md)
- [Artifact storage and handoffs](#artifact-folders-and-handoffs)

## Set up the kit in an existing project

This file, `AI/AI-SDLC/AIAugmentation/README.md`, contains the kit overview, setup and usage
guidance. The updater installs this guide and `AI/AI-SDLC/AIAugmentation/min_user_guide.md`
while preserving your project's existing root README.

For manual installation:

1. Copy the kit's skill folders into your project's `.agents/skills/` and
   its reusable resources into `AI/AI-SDLC/AIAugmentation/`, retaining the relative
   paths. Include this README, `min_user_guide.md`, `templates/`, `workflows/` and `project_guides/`. Merge
   with existing directories and review file conflicts rather than
   replacing existing project files.
2. Set up the team instructions from the kit's `AI/AI-SDLC/AGENTS.team.md`
   (see [Set up AGENTS.md](#set-up-agentsmd)). Agents read `AGENTS.md`
   from the project root:
   - If the project has no `AGENTS.md`, move `AGENTS.team.md` to the
     project root and rename it to `AGENTS.md`.
   - If the project already has an `AGENTS.md`, merge the content of
     `AGENTS.team.md` into it instead of overwriting it, resolve
     conflicting conventions explicitly, then delete `AGENTS.team.md`.
3. Complete the **Project context** section of `AGENTS.md` using the
   guidance below.
4. Add optional activity-specific customization under
   `AI/AI-SDLC/AIAugmentation/project_guides/<skill-name>-guide.md`, using the skill's
   frontmatter `name`. See the [project-guide instructions](project_guides/README.md).

After updater installation and project-context setup, the layout is:

```text
your-project/
├── README.md                      # Your project README (preserved)
├── AGENTS.md                      # From AGENTS.team.md: team instructions and project context
├── .agents/skills/                # Reusable skill packages
└── AI/AI-SDLC/
    ├── AGENTS.team.md             # Shared instruction template; move or merge into the root AGENTS.md
    ├── update-skill-kit.ps1       # Copied separately by the team
    └── AIAugmentation/
        ├── README.md              # Kit overview, setup and usage
        ├── min_user_guide.md      # Kit quick start
        ├── templates/             # Reusable artifact templates
        ├── workflows/             # Workflow definitions for the orchestrator
        ├── project_guides/        # Missing released guides added; existing files kept
        ├── artifacts/             # Your SDLC artifacts, by iteration
        └── skill-kit-version.txt  # Installed release tag
```

### Install or update the kit

Prerequisites: Windows PowerShell 5.1 or PowerShell 7, Git, and authenticated read
access to [the private GitHub repository](https://github.com/eslamgenio/AIAugmentedSDLC).
The current updater defaults to this repository. The explicit repository in the
examples also works with older updater copies. Never put a token in the script
or repository URL.

Copy the kit's `AI/AI-SDLC/update-skill-kit.ps1` into the same folder of your project once.
The updater does not install or replace itself, so take a fresh copy when
release notes say so (v2.0.0 requires one; see
[Upgrade from v1.x](#upgrade-from-v1x)).
The same command supports first-time installation and later upgrades. The
project directory must exist; kit folders do not need to exist yet.
From the project root, preview and install an available release tag:

```powershell
& '.\AI\AI-SDLC\update-skill-kit.ps1' -Repository 'https://github.com/eslamgenio/AIAugmentedSDLC.git' -Version v2.0.2 -WhatIf
& '.\AI\AI-SDLC\update-skill-kit.ps1' -Repository 'https://github.com/eslamgenio/AIAugmentedSDLC.git' -Version v2.0.2
```

`v2.0.2` must be a published tag; select another only if it has been published. The updater
fetches the exact Git tag, not the latest branch. `-WhatIf` downloads and
validates the tag but does not change project files or directories. The
project is the current directory unless you pass `-ProjectPath`
to select a different existing project directory.

The updater copies all released skill packages under `.agents/skills/`,
the reusable `AI/AI-SDLC/AIAugmentation/templates/` and `AI/AI-SDLC/AIAugmentation/workflows/`, `AI/AI-SDLC/AIAugmentation/README.md`,
`AI/AI-SDLC/AIAugmentation/min_user_guide.md`, and the `AI/AI-SDLC/AGENTS.team.md` instruction
template. Both kit guides are overwritten on updates. The project root
`README.md` and `AGENTS.md` are preserved, including when installing older releases.
Releases before v2.0.0 install in their original layout (`AIAugmentation/`
and `AGENTS.team.md` at the project root).

The updater also creates missing `Requirements/`, `Solution Design/`,
`Test Preparation/`, `Test Execution/`, and `External Inputs/` folders under
`AI/AI-SDLC/AIAugmentation/artifacts/ITER-001/`. Existing folders and their contents
are preserved; no sample files or placeholders are added. Select another
iteration with `-IterationId`:

```powershell
& '.\AI\AI-SDLC\update-skill-kit.ps1' -Repository 'https://github.com/eslamgenio/AIAugmentedSDLC.git' -Version v2.0.2 -IterationId ITER-002
```

Iteration names must start with a letter or digit and contain only letters,
digits, underscores or hyphens. Only the selected iteration is scaffolded;
other iterations are untouched. `-WhatIf` reports missing folders to create.

It records the installed tag in `AI/AI-SDLC/AIAugmentation/skill-kit-version.txt` after
copying and folder creation succeed.

It also installs `AI/AI-SDLC/AIAugmentation/project_guides/` from the release, including
its README and any starter guides. Only missing files are added: existing
guide files are never overwritten, including on later upgrades. Older
releases without this folder remain supported.

Project guides, artifacts, root `AGENTS.md`, application
code, and skills whose folder names are absent from the release remain
untouched. Every install or update places a fresh `AI/AI-SDLC/AGENTS.team.md`;
merge any relevant changes from it into your project's root `AGENTS.md`, then
delete it (see [Set up AGENTS.md](#set-up-agentsmd)). Keep customizations in project
guides: files with matching names in the shared kit areas are overwritten.

Commit or back up local shared-file edits before upgrading. Review the diff,
run a representative creation-and-review example, then commit the update.
The updater never commits, pushes, or executes downloaded scripts. It does
not delete retired files or replace itself; follow release notes for removals
or a newer updater. If a copy fails, some shared files may already be updated;
fix the error and rerun. The version file is written only after all copies
and folder creation succeed.

### Upgrade from v1.x

v2.0.0 moves the kit from the project root into `AI/AI-SDLC/`; `.agents/skills/`
and your root `AGENTS.md` stay where they are.

1. Commit or back up your project first.
2. Download the latest v2 `AI/AI-SDLC/update-skill-kit.ps1` into `AI/AI-SDLC/` in your
   project. Older updater copies cannot install v2 releases: they stop with
   "Release is missing required file" and change nothing.
3. Run it once with `-MigrateLayout`:

   ```powershell
   & '.\AI\AI-SDLC\update-skill-kit.ps1' -Version v2.0.2 -MigrateLayout -WhatIf
   & '.\AI\AI-SDLC\update-skill-kit.ps1' -Version v2.0.2 -MigrateLayout
   ```

   It moves your root `AIAugmentation/` folder (artifacts, project guides and
   all) to `AI/AI-SDLC/AIAugmentation/` and the root `AGENTS.team.md` to
   `AI/AI-SDLC/AGENTS.team.md`, then installs the release. It refuses if
   `AI/AI-SDLC/AIAugmentation/` already exists, and it deletes nothing.
   Without `-MigrateLayout`, a v2 install into a project that still has a
   root `AIAugmentation/` stops and explains this step.
4. Merge the new `AI/AI-SDLC/AGENTS.team.md` into your root `AGENTS.md` and delete it
   (see [Set up AGENTS.md](#set-up-agentsmd)).
5. Update any `AIAugmentation/...` paths in your own `AGENTS.md` and project
   guides to `AI/AI-SDLC/AIAugmentation/...`, delete a root
   `update-skill-kit.ps1` copy you no longer need, review the diff and commit.

For kit maintainers: commit the intended kit files and publish a version tag
(for example, `v2.0.2`) with release notes describing changes and any removals.
The tag must include `.agents/skills/`, `AI/AI-SDLC/AIAugmentation/templates/`,
`AI/AI-SDLC/AIAugmentation/workflows/`, `AI/AI-SDLC/AIAugmentation/README.md`, `AI/AI-SDLC/AGENTS.team.md` and
`AI/AI-SDLC/AIAugmentation/min_user_guide.md`. No separate ZIP asset is needed.
Treat published tags as fixed; publish a new version for subsequent changes.
Mirror each tag to both the GitHub and GitLab remotes.
When a skill's named inputs or output change, update its `contract.yaml` in the
same change and rerun the workflow checks; see the [workflows guide](workflows/README.md).

### Set up AGENTS.md

Agents read their instructions from `AGENTS.md` at the project root, so the
installed `AI/AI-SDLC/AGENTS.team.md` must end up there. The updater never
creates or changes the root `AGENTS.md`; do this yourself after each install
or update:

- **No `AGENTS.md` at the project root (first installation):** move
  `AI/AI-SDLC/AGENTS.team.md` to the project root and rename it to `AGENTS.md`:

  ```powershell
  Move-Item -LiteralPath '.\AI\AI-SDLC\AGENTS.team.md' -Destination '.\AGENTS.md'
  ```

- **`AGENTS.md` already exists:** merge the content of
  `AI/AI-SDLC/AGENTS.team.md` into it instead of overwriting it. Keep your
  completed project context, add new or changed team instructions, resolve
  conflicting conventions explicitly, then delete `AI/AI-SDLC/AGENTS.team.md`.
  After an update, compare the new file with the previous release to see what
  changed.

Then complete the project context below. Supply your own input artifacts
and optional project guides. The updater does not generate them or install
samples, the workbook, diagram, or supporting framework documents.

### Complete the project context

Replace placeholders with verified project information, remove optional
sections that do not apply, and do not include secrets. Keep the completed
context in the project's `AGENTS.md` so it is available during skill use.

- **Project identity:** supply the project name, purpose, intended users
  and components or features in scope.
- **Project directory map:** add a concise tree of relevant directories
  with their purposes. Use paths relative to the project root; omit
  dependencies and generated files.
- **Sources and working locations:** identify requirements, architecture
  documentation, source code and existing tests. Keep
  `AI/AI-SDLC/AIAugmentation/artifacts/` as the artifact location or specify the
  project's chosen location. Set the active iteration or supply it in
  each task.
- **Project-specific instructions:** record terminology, domain rules,
  supported technologies and environments, naming conventions, relevant
  checks and commands, and access or data-handling constraints.

Keep shared project context in `AGENTS.md` and activity-specific details
in the corresponding project guide. Link to existing product and
architecture documentation rather than duplicating it. Unfilled fields
are missing information; they need not block work that can proceed using
the supplied inputs.

## Use the sixteen skills

| Skill | Inputs | Deliverable |
| --- | --- | --- |
| [elicit-requirements](../../../.agents/skills/elicit-requirements/SKILL.md) | Source material and stakeholder inputs | **A01:** elicitation record and open questions |
| [define-scope](../../../.agents/skills/define-scope/SKILL.md) | A01 and applicable constraints or decisions | **A02:** boundaries, exclusions and open scope decisions |
| [analyze-requirements](../../../.agents/skills/analyze-requirements/SKILL.md) | A01 and A02, with evidence | **A03:** analyzed requirements, conflicts and gaps |
| [define-acceptance-criteria](../../../.agents/skills/define-acceptance-criteria/SKILL.md) | A03 and applicable source records | **A04:** testable acceptance criteria (proposed and labelled unapproved where the requirement awaits approval) and unresolved rules |
| [review-requirements](../../../.agents/skills/review-requirements/SKILL.md) | Exact A01–A04 revisions and relevant evidence | **A05:** reviewed baseline or source pointers, findings and readiness recommendation |
| [plan-testing](../../../.agents/skills/plan-testing/SKILL.md) | Requirements baseline and acceptance criteria, with available scope, risks, design, schedule, policies and environment records; prior plan and feedback for revisions | **A15:** scoped test strategy, levels, responsibilities, schedule, environment needs and measurable entry, exit and suspension criteria |
| [create-test-cases](../../../.agents/skills/create-test-cases/SKILL.md) | Requirements, acceptance criteria, A15 plan when available and relevant context; prior cases and feedback for revisions | **A16:** test cases, setup/data summary, questions and automation candidates |
| [review-test-coverage](../../../.agents/skills/review-test-coverage/SKILL.md) | The same requirements and candidate cases; prior findings for re-review | **A17:** coverage matrix, gaps, duplicates and actionable findings |
| [prepare-test-resources](../../../.agents/skills/prepare-test-resources/SKILL.md) | Designed cases with data and setup needs, product context, data-handling policies and environment records | **A18:** permitted synthetic or masked datasets, environment setup scripts or checklist, readiness evidence and cleanup procedure |
| [build-test-automation](../../../.agents/skills/build-test-automation/SKILL.md) | Selected designed cases and their coverage review, components under test, repository and CI conventions, and A18 resources | **A19:** automated checks and fixtures, run configuration and reporting, setup guide and automation validation results |
| [execute-integration-tests](../../../.agents/skills/execute-integration-tests/SKILL.md) | Designed integration cases, interface contracts, an identified build and authorized environment, and test resources | **A28:** integration results with build, environment and contract versions, request/response/event evidence and defect candidates |
| [execute-functional-tests](../../../.agents/skills/execute-functional-tests/SKILL.md) | Designed cases with expected results, acceptance criteria, an identified build and authorized environment | **A29:** actual results per case, requirement-linked evidence, failure details, blocked-test reasons and defect candidates |
| [execute-nonfunctional-tests](../../../.agents/skills/execute-nonfunctional-tests/SKILL.md) | Sourced quality targets, workloads, policies and risks, an identified build and authorized environment | **A30:** measurements against targets with workload, tools, limitations and findings |
| [execute-regression-tests](../../../.agents/skills/execute-regression-tests/SKILL.md) | Changes in the build, existing cases and automation, the build and authorized environment | **A31:** change-traced regression selection, results, new failures, exclusions and residual risks |
| [report-test-progress](../../../.agents/skills/report-test-progress/SKILL.md) | Execution records (A27–A31, A36), plan, defects, coverage and milestones | **A32:** reconciled planned/executed and status counts per build, coverage, defects, blockers and forecast |
| [assess-test-readiness](../../../.agents/skills/assess-test-readiness/SKILL.md) | A15 exit criteria, execution, coverage, defect and progress evidence, recorded decisions | **A33:** criterion-by-criterion exit assessment, gaps, residual risks and a READY / NOT READY recommendation for the human gate |

User guides: [Elicit requirements](../../../.agents/skills/elicit-requirements/README.md) · [Define scope](../../../.agents/skills/define-scope/README.md) · [Analyze requirements](../../../.agents/skills/analyze-requirements/README.md) · [Define acceptance criteria](../../../.agents/skills/define-acceptance-criteria/README.md) · [Review requirements](../../../.agents/skills/review-requirements/README.md) · [Plan testing](../../../.agents/skills/plan-testing/README.md) · [Create test cases](../../../.agents/skills/create-test-cases/README.md) · [Review test coverage](../../../.agents/skills/review-test-coverage/README.md) · [Prepare test resources](../../../.agents/skills/prepare-test-resources/README.md) · [Build test automation](../../../.agents/skills/build-test-automation/README.md) · [Execute integration tests](../../../.agents/skills/execute-integration-tests/README.md) · [Execute functional tests](../../../.agents/skills/execute-functional-tests/README.md) · [Execute non-functional tests](../../../.agents/skills/execute-nonfunctional-tests/README.md) · [Execute regression tests](../../../.agents/skills/execute-regression-tests/README.md) · [Report test progress](../../../.agents/skills/report-test-progress/README.md) · [Assess test readiness](../../../.agents/skills/assess-test-readiness/README.md) · [Orchestrate an SDLC workflow](../../../.agents/skills/orchestrate-sdlc-workflow/README.md). Each guide explains inputs, prompts, outputs, statuses and revision handling.

Example requests (run from your project root; replace bracketed placeholders):

```text
Use $elicit-requirements with [provided sources] for [iteration]. Keep unknowns open.

Use $review-requirements with [pinned A01–A04 revisions]. Flag blockers and pending approvals.

Use $plan-testing with [requirements file or folder].

Use $create-test-cases with [requirements file or folder].

Use $review-test-coverage with [requirements file or folder] and [A16 file].

Use $create-test-cases to revise [A16 file] using [A17 file].

Use $prepare-test-resources with [A16 file] for [environment].

Use $build-test-automation with [A16 file] and [A18 file] for the automation candidates.

Use $execute-functional-tests with [A16 file] on build [build ID] in [environment].

Use $report-test-progress for [reporting period] with [execution records or folder].

Use $assess-test-readiness for candidate [candidate or build ID] with [A15 file] and [evidence folder].

Use $orchestrate-sdlc-workflow for [iteration]. Stop at each human checkpoint.

Use $orchestrate-sdlc-workflow with AI/AI-SDLC/AIAugmentation/workflows/test-preparation.yaml for [iteration], one step at a time.
```

Supply your own requirements and acceptance criteria using existing filenames
or text. A05 can embed the baseline or reference an accessible source. Use the
configured artifact location; the default is `AI/AI-SDLC/AIAugmentation/artifacts/<iteration_id>/`.

Optional practice materials live under `AI/AI-SDLC/AIAugmentation/dummy/` in the full library
repository, with instructions in its README. The updater does not install this
folder. Samples are not required for normal skill use. Keep sample baselines
unchanged if you download them separately.

The packages live in `.agents/skills/` for this project. If the current session has not picked them up, explicitly ask to read and use the linked `SKILL.md` file. Each package is self-contained and can be copied to another project's `.agents/skills/` folder.

Use each matching template for the canonical Markdown handoff; alternate views do not replace it. They need no Python setup. Missing behavior becomes a question rather than an invented expected result. The planning, design and review skills do not execute application tests. `prepare-test-resources` and `build-test-automation` write datasets, setup scripts and test code as new project files; they run setup or validation only when your request asks for it, never use real personal data and never change application code. The execution skills (A28–A31) run tests only when your request asks for execution, using the build, environment and commands you or the project instructions identify; otherwise they record a supplied run or mark tests NOT RUN. `report-test-progress` and `assess-test-readiness` work only from existing records. No skill grants human approval or test exit.

The documents preserve the catalog's A15–A19 and A28–A33 names and child IDs. The reviewer may recommend READY with disclosed nonblocking suggestions; unresolved blocking issues require correction or clarification. The readiness assessor recommends READY only when every exit criterion is met or waived by a recorded human decision; its recommendation is not test-exit approval.

### Optional project-specific guides

The skills are project-agnostic. A project may add supplemental instructions under [project_guides](project_guides/README.md) using `<skill-name>-guide.md`. For example, `AI/AI-SDLC/AIAugmentation/project_guides/create-test-cases-guide.md` is loaded by `create-test-cases` when present. The orchestrator reads `orchestrate-sdlc-workflow-guide.md` the same way, for a default workflow, iteration or run mode. No guide is required for the generic workflow.

## Run a workflow

The [orchestrate-sdlc-workflow](../../../.agents/skills/orchestrate-sdlc-workflow/README.md)
skill runs the skills above in sequence for one iteration. It follows a workflow file
from [`AI/AI-SDLC/AIAugmentation/workflows/`](workflows/README.md), runs one skill at a time and
verifies each artifact (canonical filename, the nine front matter keys, matching
versions and recorded inputs) before moving on.

```text
Use $orchestrate-sdlc-workflow for ITER-001.

Use $orchestrate-sdlc-workflow with AI/AI-SDLC/AIAugmentation/workflows/test-preparation.yaml for ITER-001, one step at a time.
```

| Workflow | Steps |
| --- | --- |
| `requirements-to-readiness` (default) | A01–A05, A15–A19, A28–A33 |
| `requirements-only` | A01–A05 |
| `test-preparation` | A15–A19, from an existing requirements baseline |

The next step is always computed from the artifacts on disk rather than from memory,
so a skipped or out-of-order step shows up as incomplete instead of being missed, and a
new version of an earlier artifact makes later ones stale. The orchestrator stops at human checkpoints (after A05, A15, A17 and A33
by default), at a REVISE, BLOCKED or NOT READY gate, at a missing required input, and
whenever it needs a build, environment, commands or another decision only you can
make. Each step is recorded in `workflow-run_{workflow}_{iteration_id}.md` in the
iteration folder. Confirming a checkpoint lets the run continue; it is not recorded
approval.

Each skill declares what it requires and produces in a `contract.yaml` beside its
`SKILL.md`. The [workflows guide](workflows/README.md) describes both formats and how
to write your own workflow.

## Artifact folders and handoffs

For new iterations using phase layout, organize artifacts by iteration,
then by the producer's phase from the workbook's **Skill Artifact Flow**
sheet. The table below records that mapping so using the kit does not
require a local copy of the workbook.

| Phase folder | Skill output bundles |
| --- | --- |
| Requirements | A01–A05 |
| Solution Design | A06–A10 |
| Delivery Planning | A11–A14 |
| Test Preparation | A15–A19 |
| Development | A20–A23 |
| Build And Integration | A24–A27 |
| Test Execution | A28–A33 |
| Defect Resolution | A34–A36 |
| Acceptance And Release | A37–A41, A45 |
| Production And Feedback | A42–A44 |

For skills with an `Also:` phase in the sheet, use the first-listed phase
as the default storage location and reference that artifact from other
phases. A project may explicitly configure another location. Folder order
does not authorize skill execution or imply that a phase is complete.

```text
AI/AI-SDLC/AIAugmentation/artifacts/ITER-001/
├── Requirements/
│   ├── A04_acceptance-criteria-outputs_ITER-001_v1.0.md
│   └── A05_requirements-review-outputs_ITER-001_v1.0.md
├── Solution Design/
│   └── A06_feasibility-assessment-outputs_ITER-001_v1.0.md
├── Delivery Planning/
├── Test Preparation/
│   ├── A15_test-planning-outputs_ITER-001_v1.0.md
│   ├── A16_test-case-creation-outputs_ITER-001_v1.0.md
│   ├── A17_test-coverage-review-outputs_ITER-001_v1.0.md
│   ├── A18_test-resources-outputs_ITER-001_v1.0.md
│   └── A19_test-automation-outputs_ITER-001_v1.0.md
├── Test Execution/
│   ├── A29_functional-testing-outputs_ITER-001_v1.0.md
│   ├── A32_test-progress-outputs_ITER-001_v1.0.md
│   └── A33_test-exit-assessment-outputs_ITER-001_v1.0.md
└── External Inputs/
    └── E06_test-and-defect-baselines_ITER-001_v1.0.md
```

Create folders only when needed. `External Inputs/` is the kit's convention
for E01–E10 external/human input bundles, not an additional lifecycle phase
from the sheet. Explicit source links outside that folder remain valid.

Use the sheet's **Input artifacts** to identify a skill's dependencies and
**Output artifacts** to identify its result. Locate inputs across the active
iteration's root and subfolders by artifact ID and compatible version, and
record exact paths. Reference original files instead of copying them into
each consuming phase. Honor conditional inputs for revisions and re-review;
do not make optional evidence mandatory merely because it appears in the sheet.
Flag duplicate artifact/version candidates and conflicting baselines rather
than choosing silently. Use another iteration only through an explicit input
or baseline reference.

For example, `plan-testing` reads A02/A04/A05 from `Requirements/`, available
A06/A09 from `Solution Design/`, A14 from `Delivery Planning/`, and relevant
external inputs; it writes A15 under `Test Preparation/`. `create-test-cases` reads A04/A05 from `Requirements/`, available
A06/A09 from `Solution Design/`, A15 from `Test Preparation/`, and relevant
external inputs; it writes A16 under `Test Preparation/`. `review-test-coverage`
reads that A16 with the same source baseline and writes A17 in the same phase.
`prepare-test-resources` reads A16 with E02, E03 and E07 from `External Inputs/` and
writes A18; `build-test-automation` reads A16/A17 and A18, A09 from `Solution Design/`
and E05, and writes A19, both under `Test Preparation/`.
The execution skills read A16/A17 and, where used, A18/A19 from `Test Preparation/`, the deployed build
from `Build And Integration/` (A26) and relevant external inputs; they write
A28–A31 under `Test Execution/`. `report-test-progress` and `assess-test-readiness`
read those results, with defect records from `Defect Resolution/` when available,
and write A32 and A33 in the same phase.
Their required and optional input rules remain unchanged.

Set the layout in the project's instruction file. Existing flat iteration
folders remain supported; standalone skills default to the flat layout if
no layout is configured. Explicit output paths take precedence, followed
by the prior artifact's folder for revisions, then the configured layout.
Do not move existing artifacts automatically. Preserve `.md` filenames,
IDs and version conventions. The implemented skills are A01–A05, A15–A19 and A28–A33;
the phase map also covers proposed skills.

## Artifact templates

The [templates index](templates/README.md) links to a template for every catalog artifact: **45 skill output bundles and 10 external input bundles**, including all **135 child deliverables** as sections. Each includes source references, required content, acceptance checks and revision history.

Skills read the matching template, fill it with sourced content, and save the result under `AI/AI-SDLC/AIAugmentation/artifacts/<iteration_id>/` using the canonical basename plus iteration and version, with a phase subfolder when configured. All sixteen implemented skills use their matching templates. For example, with phase layout the A16 template becomes `AI/AI-SDLC/AIAugmentation/artifacts/ITER-001/Test Preparation/A16_test-case-creation-outputs_ITER-001_v1.0.md`; without a configured layout, it remains directly in `ITER-001/`.

The canonical handoff uses Markdown with the template's nine YAML front matter keys, stable sections and exact upstream versions. Do not emit a parallel JSON payload or manifest. Native deliverables such as code, datasets and build packages are linked from the document. Empty templates do not represent completed work or approvals.

## Optional framework reference

The full library repository includes `AI/AI-SDLC/AIAugmentation/docs/framework-reference.md`
for the workbook walkthrough, proposed artifact contracts, and lifecycle diagram.
This reference and its supporting resources are not installed by the updater
and are not required for normal skill use.
