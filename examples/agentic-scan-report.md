# /agentic-scan Report

## Executive Judgment

The repo is usable but has source-of-truth risk: the canonical instructions exist, but generated outputs and local mirrors are not labeled clearly enough. Fixing the source map and verification gate should come before broad feature work.

## Source-of-truth Map

| Layer | Files / Paths | Status | Notes |
|---|---|---|---|
| Canonical instructions | `AGENTS.md`, `CLAUDE.md` | Usable | Needs owner hierarchy if both exist |
| Local skills / rules | `.claude/skills/` | Usable | Skill triggers need negative conditions |
| Generated or mirrors | `.agents/skills/`, `DASHBOARD.md` | Risk | Mirror status needs explicit sync rule |
| Scripts / hooks / CI | `scripts/diagnostics/*` | Usable | Doctor should be non-mutating by default |
| Schemas / indexes | `_schema.md`, `_index.md` | Usable | Freshness markers missing |
| Dashboards / reports | `DASHBOARD.md` | Weak | Generated file should say how to refresh |

## Scores

| Area | Score 0-3 | Evidence | Risk |
|---|---:|---|---|
| Context Engineering | 2 | Entrypoints exist | Mirror/generated boundaries unclear |
| Spec Discipline | 1 | No visible acceptance template | Ambiguous changes may become rewrites |
| Skill Engineering | 2 | Skills exist | Some failure paths missing |
| Rules Governance | 1 | Rules exist | Trigger scope unclear |
| Tool Interface | 2 | Scripts exist | Errors are not always actionable |
| Agent Loop Hygiene | 1 | No external plan state | Long tasks may drift |
| Verification | 2 | Doctor exists | Coverage incomplete |
| Compounding Learning | 1 | Some docs updated | Repeated failures not always converted to checks |

## Must Fix

- [P1] Label canonical vs mirror/generated files and add one verification command for drift.

## Should Fix

- Add negative triggers and validation steps to high-use skills.

## Optional Hardening

- Add a small spec template for cross-module work.

## Checks Run

- `scripts/diagnostics/workflow-doctor.sh` -> passed with warnings

## Not Checked

- CI was not checked because no CI config was present.

## Suggested Next Patch Plan

1. Add source-of-truth map to repo instructions.
2. Make doctor detect mirror drift.
3. Re-run doctor and one representative task check.
