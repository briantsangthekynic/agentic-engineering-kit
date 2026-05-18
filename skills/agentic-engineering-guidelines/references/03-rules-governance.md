# 03 Rules Governance

Principle: Rules must be scoped, triggerable, and governed.

## Rule Layers

Use four layers:

- **L0 always-on**: collaboration, output format, basic safety.
- **L1 technical stack**: file/directory specific engineering standards.
- **L2 domain/business**: product or business invariants.
- **L3 workflow/SOP**: release, rollback, incident, migration, high-risk flow.

## Trigger Policy

MUST choose trigger mode by risk and scope:

- Always-on: low conflict, universal.
- File-scoped: technical or directory-specific.
- Intelligent: occasional but important.
- Manual: high-risk, rare, or disruptive.

MUST NOT put personal style preferences into project rules.

MUST NOT put high-risk SOPs into always-on rules.

## Governance

Add a rule only when it prevents a known failure.

Delete or downgrade a rule when it repeatedly distracts unrelated work.

Revise a rule when it is correct but triggers at the wrong time.

## Audit Checks

- Is each rule short enough to maintain?
- Does each rule have an owner/scope?
- Are personal preferences separated from project conventions?
- Are stale rules still loaded?
- Are rules duplicated across CLAUDE/AGENTS/skills?

## Failure Modes

- One giant rule becomes a noisy encyclopedia.
- Agent follows commit-message SOP while fixing UI code.
- Personal writing taste overrides team engineering constraints.
- Legacy rules silently win over current source-of-truth.
