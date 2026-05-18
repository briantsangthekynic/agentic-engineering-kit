---
name: agentic-engineering-guidelines
description: Strong execution rules for AI-assisted engineering. Use for repo workflow design, Skill/Rules/MCP design, code review, refactoring, debugging, context architecture, verification gates, and durable lesson writeback. For the explicit audit command /agentic-scan, use the agentic-scan skill.
license: MIT
compatibility: "claude-code, opencode, codex"
metadata:
  package: agentic-engineering-kit
---

# Agentic Engineering Guidelines

This skill is a strict behavior layer for AI-assisted engineering. It turns recurring AI coding and repo-workflow failure patterns into executable constraints, not a summary.

Local repo instructions still win. When local `CLAUDE.md`, `AGENTS.md`, tests, schemas, or runtime skills conflict with this skill, follow the local source-of-truth and report the conflict.

## Core Contract

Use `references/execution-constitution.md` as the normative document. It defines the MUST / MUST NOT / SHOULD rules.

Default operating loop:

```text
map source-of-truth -> define spec/acceptance -> execute minimal change -> verify -> write back durable lessons
```

Before non-trivial work, the agent MUST be able to name:

- canonical runtime/source-of-truth files;
- generated or mirrored layers;
- relevant domain rules or skills;
- validation commands or manual checks;
- what is explicitly out of scope.

If it cannot name those, it MUST map the repo first.

## Load References By Need

- **General execution**: read `references/execution-constitution.md`.
- **Repo context architecture**: read `references/01-context-engineering.md`.
- **Skill creation or review**: read `references/02-skill-engineering.md`.
- **Rule systems / CLAUDE.md / AGENTS.md**: read `references/03-rules-governance.md`.
- **Ambiguous implementation or design-to-code**: read `references/04-spec-coding.md`.
- **MCP, scripts, CLI tools, function schemas**: read `references/05-tool-interface.md`.
- **Long tasks, drift, compaction, autonomous loops**: read `references/06-agent-loop-hygiene.md`.
- **Retros, recurring failures, workflow repair**: read `references/07-compounding-learning.md`.
- **Implementation restraint / local edits**: read `references/minimal-coding-discipline.md`.
- **Audits and scoring**: read `references/audit-rubric.md` and `references/output-template.md`.
- **Failure diagnosis**: read `references/failure-modes.md`.
- **Portability and project boundaries**: read `references/source-map.md`.

Do not bulk-load every reference unless the user asks for a full methodology review.

## Completion Gate

Before claiming completion:

- Re-check the original request and latest user instruction.
- State what source-of-truth was used.
- State exact files changed, if any.
- State verification run, or why it was not run.
- Record unresolved risks or discovered-but-unfixed issues.
- Keep the user-facing summary concise.
