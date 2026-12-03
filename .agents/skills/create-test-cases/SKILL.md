---
name: create-test-cases
description: DSK Create or revise requirement-linked software test cases with preconditions, data, expected results, and open questions. Use for test design from requirements or acceptance criteria, including corrections requested by a coverage review. Produces the A16 test-design bundle; does not execute tests.
---

# Create test cases

Turn the user's requirements into test cases another tester can carry out. Work across domains; choose steps, data and coverage appropriate to the supplied feature. Use the supplied requirements directly; no custom runner or other skill is required.

## Optional project guide

Before designing cases, look for `AI/AI-SDLC/AIAugmentation/project_guides/create-test-cases-guide.md` relative to the project root. If it exists, read it and apply its relevant project-specific conventions together with this skill. If it is absent, continue with the generic instructions here. The guide may specialize defaults such as source locations, domain rules, identifiers, checks and output conventions, but it does not override higher-priority instructions, the user's explicit request or this skill's authorization and test-design boundaries.

## Inputs and scope

- Read the supplied requirements and acceptance criteria, plus any relevant design details, risks, domain rules or test template. Files, pasted text and existing project documents are acceptable. Preserve source IDs and versions where provided.
- For revisions, also read the prior test cases and the review findings or user feedback.
- If the feature requirements are absent, ask for them. Otherwise start with the usable information. Missing formal approval, risk documents or a template does not prevent a clearly marked draft.
- Do not invent behavior, interface details, limits, messages or error codes. Record a targeted question when missing information changes the expected result; continue unaffected cases. Distinguish user requirements from suggested additional checks.
- If source statements lack IDs, assign local REQ/AC labels and show the source-text mapping. These labels organize existing statements; they do not create new acceptance criteria.

### Named input artifacts


Resolve explicit input paths first. For folder-based discovery, establish the active iteration root (not just a supplied phase subfolder), then search that root and its subfolders for the named inputs, including other phases and `External Inputs/`. Match artifact IDs and compatible versions, and record exact source paths. Do not select files from other iterations unless explicitly supplied or referenced by the baseline. If multiple candidates claim the same artifact/version or sources conflict, flag the ambiguity and resolve it before using the affected input; continue unaffected work. Reference original inputs instead of copying them between phases. Existing flat iteration folders remain supported.

In the selected input/iteration folder, read the following named artifacts when they exist. Obtain the requirements baseline from A05 and its embedded content or referenced baseline, together with A04 acceptance criteria. Also accept supplied requirements documents or text regardless of filename; no particular requirements filename is mandatory. If A05 embeds the complete behavior, context and scope, a separate requirements file is unnecessary. Follow an external baseline reference when needed to obtain missing content; ask only when essential behavior or scope is still missing or conflicting. Substitute the selected iteration and artifact version in each filename pattern; respect explicitly supplied versions and record the exact files used. When no version is specified, use the latest compatible artifact versions within the selected iteration, checking their baseline references rather than mixing snapshots silently. These are the project Markdown names; also accept a supplied equivalent format. Missing optional supporting artifacts do not prevent a useful draft or review under the rules above.

- `A05_requirements-review-outputs_{iteration_id}_v{artifact_version}.md`
- `A04_acceptance-criteria-outputs_{iteration_id}_v{artifact_version}.md`
- `E09_human-decisions_{iteration_id}_v{artifact_version}.md`
- `A15_test-planning-outputs_{iteration_id}_v{artifact_version}.md`
- `A06_feasibility-assessment-outputs_{iteration_id}_v{artifact_version}.md`
- `A09_system-component-design-outputs_{iteration_id}_v{artifact_version}.md`
- `E06_test-and-defect-baselines_{iteration_id}_v{artifact_version}.md`
- `E01_business-context_{iteration_id}_v{artifact_version}.md`

For revisions, also read the supplied prior `A16_test-case-creation-outputs_{iteration_id}_v{artifact_version}.md` and, when present, `A17_test-coverage-review-outputs_{iteration_id}_v{artifact_version}.md`.

## Design the cases

1. Identify observable behavior, applicable constraints and the conditions that change an outcome. Cover normal flows, meaningful negative cases and boundaries. Include roles, states, transitions or integrations when relevant to the supplied feature; avoid an unrelated test-category checklist.
2. Select representative values for equivalent input categories. Use precise below/at/above values for specified boundaries. A particular example value is mandatory only when required by the source or agreed coverage rules.
3. Give each case a stable test ID, title, requirement/criterion links, test type, preconditions, concrete data, numbered steps and observable expected results. State expected intermediate results when they matter. Derive expectations from the source, not from assumptions or existing implementation behavior alone.
4. Mark scenarios with unresolved expectations as BLOCKED and link their question IDs. Use READY FOR REVIEW for specified cases; neither status means execution passed. Do not write a guessed result as a fact.
5. Keep cases distinct and sufficient. Split scenarios whose outcomes or setup differ; avoid multiplying identical behavior solely to increase the case count.
6. Identify automation candidates with a short reason based on repeatability, observable results and setup. This is a suggestion, not a claim that automation exists.

Before delivery, check that IDs are unique, references resolve, steps are executable as written, expectations follow the source, and every requirement/criterion is covered or explicitly listed as blocked, out of scope or needing clarification. Explain any exclusions.

## Output: A16 — Test Case Creation Outputs

When working in this project, read and follow the [A16 template](../../../AI/AI-SDLC/AIAugmentation/templates/A16_test-case-creation-outputs.md) before writing the output. Fill its applicable sections, replace placeholders, and retain stable child IDs. If the template cannot be read (for example the skill is copied elsewhere or the template file is missing), disclose that in the header and handoff and use the self-contained layout below; do not claim canonical template conformance. The repository template governs the canonical artifact.

Write one canonical, readable Markdown document, named `A16_test-case-creation-outputs_{iteration_id}_v1.0.md` for a first standalone draft. Substitute the source iteration ID; if none is available, start with `ITER-001`. Reuse supplied iteration/version conventions; increment the version for revisions and avoid replacing unrelated existing work. If file writing is unavailable, return the same content in the conversation.


Resolve the output folder in this order: an explicitly requested location; the prior version's folder when revising this artifact; a location configured by project instructions or the optional guide; otherwise the active `AI/AI-SDLC/AIAugmentation/artifacts/<iteration_id>/` folder. When phase layout is configured without a specific output override, use `Test Preparation/` beneath the active iteration root for this artifact. Respect a configured artifact root, create only the needed output folder, and do not relocate earlier files. Write an actual, readable Markdown artifact using the canonical filename and extension. Preserve the artifact ID, exact input revisions, evidence links and version metadata; do not emit a JSON payload or parallel JSON manifest. Keep native evidence in its original format and link it.

Include a short header with the feature, A16 version, source filenames/versions or source-text mapping, scope and draft/review status. Fill the template's **Required content** table with the catalog fields `test_ids`, `req_ids`, `ac_ids`, `suite_type`, `preconditions`, `data`, `steps`, `expected`, `questions` and `automation_candidates`, referencing the child sections rather than duplicating them. Then use these stable sections:

- **A16-01 — Requirement-linked test cases and scenarios:** the cases, with the fields above. Prefer per-case blocks if a wide table would hide steps or expectations.
- **A16-02 — Preconditions, data needs and expected results:** a compact setup/data summary by test ID. Reference the detailed expected results in A16-01 rather than maintain conflicting copies. Note required accounts, fixtures or environment capabilities only where relevant.
- **A16-03 — Coverage questions and automation candidates:** questions with ID, affected cases/requirements and blocking impact; list automation candidate test IDs with reasons. State explicitly when there are none.

Use YAML front matter with exactly these nine canonical keys: artifact_id, schema_version, artifact_version, producer_or_owner, iteration_id, created_at, source_artifact_versions, status, evidence_refs. Use null for unknown scalar metadata and empty lists for unavailable source/evidence references, with the reason in the body. Preserve the template's `## Child Artifact Register` (`Child ID | Version | Location`) for A16-01 through A16-03; write `Unknown` for an unknown version or location (`null` is only for unknown scalar YAML metadata) and verify resolved references. Use the same contract in the standalone layout. An incompatible requested format must not replace the canonical Markdown artifact; explain the mismatch.

## Revisions and handoff

Before delivery, verify that Markdown links within the output to project artifacts are relative and resolve from the output document's folder. Avoid machine-specific absolute paths for project files; disclose missing targets rather than inventing replacements.

Preserve all source/input files and prior output versions. Save each revision as a new file with an incremented artifact version in its filename and document header; never overwrite an existing source or prior version.

Preserve IDs for the same logical cases. Assign new IDs to new cases; record removed or superseded cases without reusing their IDs. Include a short response for each review finding: changed, retained with explanation, or blocked pending clarification. Cite the affected test IDs. Do not mark review findings independently verified; the reviewer does that.

Finish with a link to A16 and a brief note about unresolved questions. It can be passed, together with the same source requirements, to `review-test-coverage`. Invoke that skill only when the user's scope includes review. Do not automatically repeat creation/review, execute tests or publish to a test-management system.
