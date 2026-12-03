# elicit-requirements — User guide

Use this skill to turn stakeholder notes, a brief or an interview into source-linked stakeholder needs, candidate requirements and focused clarification questions, or to update an earlier elicitation brief. It produces **A01 — Requirements Elicitation Outputs**, which [define-scope](../define-scope/README.md) and [analyze-requirements](../analyze-requirements/README.md) read. It does not approve scope, set priorities or write acceptance criteria.

## What you need

The minimum input is some source material: stakeholder notes, a brief, interview notes, current workflows or feedback. Files and pasted text are acceptable. With no sources, the skill returns a question-led brief and no invented requirements.

The skill reads these when present in the selected iteration folder:

| Artifact | Canonical filename prefix | What it supplies |
| --- | --- | --- |
| E01 | `E01_business-context` | Business brief, constraints and stakeholders |
| A44 | `A44_product-feedback-outputs` | Earlier product feedback, when supplied and relevant |
| A01 | `A01_requirements-elicitation-outputs` | Prior brief, when updating |

Append `_{iteration_id}_v{artifact_version}.md` to each prefix. Explicit paths and versions take precedence. Explicitly supplied legacy JSON is read as evidence only; no JSON is produced.

## Elicit requirements

Example prompts use paths relative to the project root:

```text
Use $elicit-requirements with [provided sources] for [iteration]. Keep unknowns open.
```

To choose a different output location, append:

```text
Save the output under [output folder].
```

If the skill is not recognized, use:

```text
Read and follow .agents/skills/elicit-requirements/SKILL.md with [provided sources].
```

## Project-specific conventions

For activity-specific source locations, identifiers and output conventions, use the optional `AI/AI-SDLC/AIAugmentation/project_guides/elicit-requirements-guide.md`. The skill checks this guide before working and continues with its generic workflow when it is absent. Guides cannot override higher-priority instructions, explicit user requests, authorization boundaries or the skill's fixed scope.

## What you receive

Without a configured layout, the output is `AI/AI-SDLC/AIAugmentation/artifacts/ITER-001/A01_requirements-elicitation-outputs_ITER-001_v1.0.md`, using the selected iteration. With phase layout, it goes under that iteration's `Requirements/` folder. A supplied output location takes precedence; revisions otherwise stay in the prior A01 folder. If the location or naming metadata is unresolved, the skill returns the Markdown draft inline.

| Section | Contents |
| --- | --- |
| A01-01 | Stakeholder needs (`NEED-###`) with actor, problem, source locator and owner |
| A01-02 | Candidate requirements and scenarios (`RQ-###`) linked to needs, marked `stated`, `inferred` or `disputed` |
| A01-03 | Decision questions (`Q-###`), consequential ones first, with Decisions and Assumptions kept distinct |

Sources get `SRC-###` IDs with precise locators. `stated` means directly sourced, not approved. Conflicting stakeholder statements stay visible with both sources. The artifact `status` is not scope approval or readiness.

The project uses the [A01 template](../../../AI/AI-SDLC/AIAugmentation/templates/A01_requirements-elicitation-outputs.md).

## Revise and hand off

```text
Use $elicit-requirements to update [A01 file] with [new notes or answers].
```

An update preserves source and requirement IDs, gives new facts new source IDs, retires split or replaced IDs and links their successors without recycling them. Each revision is a new version; prior artifacts are never overwritten.

Pass A01 to [define-scope](../define-scope/README.md). The skill stops at elicitation; it does not create scope or analysis artifacts unless asked.
