---
name: agentic-scan
description: Use when the user says /agentic-scan. Runs a repo AI engineering audit using the agentic-engineering-guidelines constitution, rubric, output template, and failure modes. The scan audits source-of-truth, context architecture, Skills, Rules, MCP/tools/scripts, agent-loop hygiene, verification, and durable learning writeback before proposing fixes.
license: MIT
compatibility: "claude-code, opencode, codex"
metadata:
  package: agentic-engineering-kit
---

# /agentic-scan

This is a scan-only wrapper. Do not edit the repo during the scan unless the user explicitly asks to implement fixes.

## Required References

Read these from the sibling global skill before scanning:

- `../agentic-engineering-guidelines/references/execution-constitution.md`
- `../agentic-engineering-guidelines/references/audit-rubric.md`
- `../agentic-engineering-guidelines/references/output-template.md`
- `../agentic-engineering-guidelines/references/failure-modes.md`

Read only if needed:

- `../agentic-engineering-guidelines/references/source-map.md` for portability boundaries.
- Specific constitution modules when an area is relevant:
  - `01-context-engineering.md`
  - `02-skill-engineering.md`
  - `03-rules-governance.md`
  - `04-spec-coding.md`
  - `05-tool-interface.md`
  - `06-agent-loop-hygiene.md`
  - `07-compounding-learning.md`

## Scan Procedure

1. Identify repo root and current branch/status.
2. Map source-of-truth files: `CLAUDE.md`, `AGENTS.md`, README, docs, local skills, rule files, schemas, routers, hooks, scripts, CI, dashboards, generated or mirror folders.
3. Detect canonical vs mirror/generated boundaries.
4. Inspect context architecture and indexes.
5. Inspect Skill/Rules quality and trigger boundaries.
6. Inspect scripts/MCP/tool interfaces and error behavior.
7. Inspect verification gates and doctor/lint/test commands.
8. Inspect durable learning/writeback paths.
9. Run safe repo checks when available; do not run destructive commands.
10. Output using `output-template.md`.

## Output Rules

- Findings first; no generic praise.
- Use scores from `audit-rubric.md`.
- Cite file paths and line numbers where useful.
- Separate Must Fix, Should Fix, and Optional Hardening.
- State checks actually run and checks not run.
- End with a minimal patch plan only if fixes are needed.
