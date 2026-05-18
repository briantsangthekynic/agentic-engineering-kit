# 04 Spec Coding

Principle: move uncertainty to the requirements/spec phase before implementation.

## Required Spec For Non-Trivial Work

MUST define:

- user-visible goal;
- stakeholder/user impact;
- existing behavior to preserve;
- delta to implement;
- data/API/UI/workflow contract;
- acceptance criteria;
- verification method;
- out-of-scope items.

MUST clarify whether the task is:

- new implementation;
- diff modification on existing code;
- migration;
- refactor with same behavior;
- bug fix.

MUST NOT reinterpret diff modification as rebuild-from-zero.

## Requirement Elicitation

Before implementation, SHOULD mine ambiguous requirements across seven dimensions:

1. intent: root problem, success criteria, alternatives;
2. stakeholders: direct users, indirect users, roles, normal and edge scenarios;
3. introduction: new data, state, interactions, dependencies;
4. inverse: opt-out, absence, failure modes, undo, rollback;
5. system integration: existing features, consistency, conflicts, upstream/downstream impact;
6. completeness: CRUD, lifecycle, roles, state transitions;
7. quality: observability, debuggability, testability, reversibility, performance, security.

MUST ask focused user questions when the missing answer cannot be discovered from local artifacts and would materially affect behavior.

MUST NOT ask only surface questions when failure modes, lifecycle, or integration are still unknown.

## Requirement Types

For substantial work, classify requirements when useful:

- business: why the change exists;
- user/stakeholder: what roles need to accomplish;
- solution: capabilities needed to satisfy stakeholder goals;
- functional: concrete behavior;
- nonfunctional: quality attributes;
- external interface: user/system/hardware/API boundaries;
- transition: migration, compatibility, rollout, rollback.

## Spec/RFC Shape

For non-trivial feature or workflow changes, SHOULD produce a concise Spec/RFC with:

1. background and objective;
2. requirement type overview;
3. functional requirements with IDs;
4. nonfunctional requirements;
5. external interfaces;
6. transition requirements when relevant;
7. constraints and assumptions;
8. priorities;
9. technical design/RFC: as-is, target state, options, detailed design, implementation/migration/testing/rollback;
10. TBD list.

Trivial patches may compress this into a short explicit spec, but MUST still preserve goal, scope, acceptance criteria, and verification.

## Good Enough Gate

Before coding from a spec, evaluate whether it is "good enough" across:

- information types: functional behavior plus quality attributes, constraints, business rules, interfaces, data sources;
- knowledge breadth: whether known scope is covered and omissions are marked TBD;
- detail depth: whether normal behavior, edge cases, errors, and nonfunctional requirements are precise enough to verify.

Requirement quality checklist:

- complete: known requirements captured, known omissions marked TBD;
- consistent: no contradictions across requirement types;
- correct: reflects stakeholder intent and confirmed context;
- feasible: implementable under known technical constraints;
- necessary: every requirement maps to a goal;
- prioritized: order or importance is explicit when tradeoffs exist;
- traceable: requirements map to source, design, code, or tests;
- unambiguous: avoids vague terms without operational definition;
- verifiable: has an objective check.

MUST NOT proceed as if ambiguity is resolved when the spec fails the Good Enough gate. If the user explicitly insists on early development, state the known ambiguity and risk before proceeding.

## Design-To-Code

For design inputs, MUST identify source quality:

- Figma link;
- screenshot;
- component mapping;
- existing design system;
- code component references.

SHOULD prefer modular execution and verification over whole-page generation.

MUST validate visual changes with screenshots or focused UI checks when possible.

## Audit Checks

- Is there a spec for cross-module work?
- Did elicitation cover intent, stakeholders, lifecycle, failure modes, integration, completeness, and quality?
- Are requirement types or omissions explicit where they matter?
- Are requirements traceable to tasks?
- Are acceptance criteria testable?
- Did the spec pass completeness, consistency, correctness, feasibility, necessity, priority, traceability, unambiguity, and verifiability checks?
- Did the agent preserve existing code structure?
- Were PRD/design gaps explicitly called out?

## Failure Modes

- AI creates a fresh implementation when the task required a diff.
- AI implements a one-sentence requirement without mining lifecycle, edge cases, or integration.
- Spec records happy path only and omits NFR/interface/transition requirements.
- Figma/design link is treated as complete truth without component mapping.
- PRD images or edge cases vanish during conversion.
- Large task executes all phases before any validation.
