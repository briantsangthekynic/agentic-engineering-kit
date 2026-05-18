# Agentic Engineering Audit Rubric

Score each area from 0 to 3.

## Score Meaning

- **0 Absent**: no visible system; agent must guess.
- **1 Weak**: some docs/scripts exist but are stale, vague, or not connected to execution.
- **2 Usable**: source-of-truth and checks exist, but coverage or trigger boundaries are incomplete.
- **3 Strong**: clear source-of-truth, scoped rules/skills/tools, verification, and learning writeback.

## Areas

### 1. Context Engineering

Evidence:

- entrypoint map;
- progressive indexes;
- canonical vs mirror/generated labels;
- stale path handling.

### 2. Spec Discipline

Evidence:

- specs/RFCs for ambiguous work;
- elicitation across intent, stakeholders, lifecycle, failure modes, integration, completeness, and quality;
- requirement types and TBDs when relevant;
- Good Enough checks for information types, breadth, and depth;
- quality checklist: complete, consistent, correct, feasible, necessary, prioritized, traceable, unambiguous, verifiable;
- acceptance criteria;
- testable contracts;
- diff-vs-rebuild distinction.

### 3. Skill Engineering

Evidence:

- clear trigger/negative trigger;
- single responsibility;
- failure paths;
- references one hop away;
- eval/regression cases.

### 4. Rules Governance

Evidence:

- L0-L3 separation;
- trigger scope;
- no noisy always-on rules;
- pruning/update policy.

### 5. Tool Interface

Evidence:

- clear names/descriptions;
- flat schemas;
- defaults/enums/patterns/ranges;
- stable handling for complex arrays;
- actionable errors;
- small tool set;
- output pagination/filtering;
- stdout/stderr protocol hygiene for MCP or stdio tools.

### 6. Agent Loop Hygiene

Evidence:

- external plan/checklist;
- verification state;
- unresolved finding capture;
- compaction/drift recovery.

### 7. Verification

Evidence:

- tests/lint/doctor scripts;
- CI or local checks;
- manual verification protocol;
- failure handling.

### 8. Compounding Learning

Evidence:

- tests from bugs;
- rules/skills updated from real failures;
- indexes/source maps updated;
- stale lessons removed.

## Severity

- **Must fix**: likely causes wrong edits, silent drift, unsafe actions, or unverifiable completion.
- **Should fix**: increases cost, ambiguity, or repeat errors.
- **Optional hardening**: improves scale, portability, or maintainability.
