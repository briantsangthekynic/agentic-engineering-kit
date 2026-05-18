# Source Map And Portability

This package is a clean, portable execution framework for AI-assisted engineering. It contains only original, distilled instructions and does not include third-party source documents, private notes, local wiki pages, or repository-specific paths.

## What This Package Covers

- source-of-truth discovery;
- progressive context loading;
- spec discipline and acceptance criteria;
- minimal, local, verifiable implementation;
- skill, rule, and tool-interface design;
- long-loop state hygiene;
- verification and durable learning writeback;
- repo-level audit reporting through `/agentic-scan`.

## What This Package Does Not Include

- third-party articles, handbooks, training decks, or source documents;
- private repository paths, company data, personal preferences, or local wiki content;
- product-specific business rules;
- platform-specific install assumptions beyond standard skill folder copying.

## Porting Guidance

To use this in another repo:

1. Copy `skills/agentic-engineering-guidelines/` and `skills/agentic-scan/` into that repo's skill directory or your global skill directory.
2. Add a short mention in the repo's `CLAUDE.md` or `AGENTS.md`: use `agentic-engineering-guidelines` for coding, repo workflow design, skill/rule/tool design, and reliability review; use `agentic-scan` for `/agentic-scan` audits.
3. Keep this package as a behavior layer. Repo-local instructions, tests, schemas, and runtime skills still win.
4. Create a local source map only for the target repo's own docs, scripts, generated layers, and validation commands.
5. Do not copy generated dashboards, local mirrors, or private notes unless the target repo explicitly declares them canonical.

## Attribution And Independence

This is an independent framework. It is not an official package, not endorsed by any third party, and does not redistribute third-party source materials. Third-party product or organization names should not be added to this package unless the project owner intentionally adds attribution with verified permission and clear license boundaries.
