# /agentic-scan Output Template

Use this exact report shape unless the user asks for a different format.

```md
# /agentic-scan Report

## Executive Judgment
[2-4 sentence judgment: usable / fragile / high-risk / strong.]

## Source-of-truth Map
| Layer | Files / Paths | Status | Notes |
|---|---|---|---|
| Canonical instructions | | | |
| Local skills / rules | | | |
| Generated or mirrors | | | |
| Scripts / hooks / CI | | | |
| Schemas / indexes | | | |
| Dashboards / reports | | | |

## Scores
| Area | Score 0-3 | Evidence | Risk |
|---|---:|---|---|
| Context Engineering | | | |
| Spec Discipline | | | |
| Skill Engineering | | | |
| Rules Governance | | | |
| Tool Interface | | | |
| Agent Loop Hygiene | | | |
| Verification | | | |
| Compounding Learning | | | |

## Must Fix
- [P1/P2] Finding with file/path evidence and impact.

## Should Fix
- Finding with evidence and impact.

## Optional Hardening
- Improvement with tradeoff.

## Checks Run
- `command` -> result

## Not Checked
- Item not checked and why.

## Suggested Next Patch Plan
1. Minimal next action.
2. Verification.
```

Rules:

- Findings come before general praise.
- Do not claim a score without evidence.
- Do not run destructive commands.
- Do not edit files during scan unless the user asks for implementation.
