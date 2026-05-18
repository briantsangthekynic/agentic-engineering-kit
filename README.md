# Agentic Engineering Kit

Portable `SKILL.md` workflows for making AI coding agents safer, more local, and more verifiable.

Agentic Engineering Kit is a small set of skills for Codex, Claude Code, OpenCode, and other agents that support `SKILL.md`-style workflows. It helps an agent find the real source of truth, make smaller changes, verify work, and turn repeated failures into durable repo assets.

```text
map source-of-truth -> define acceptance -> make the smallest safe change -> verify -> write back durable lessons
```

## Why This Exists

AI coding failures usually do not come from syntax alone. They come from workflow mistakes:

- editing a mirror or generated file instead of the canonical source;
- implementing a vague one-line request without acceptance criteria;
- rewriting more code than the task needs;
- claiming completion without running checks;
- fixing the same failure repeatedly without adding tests, lint, docs, or skills.

This kit turns those failure modes into executable agent instructions.

## What's Included

| Skill | Purpose |
|---|---|
| `agentic-engineering-guidelines` | Behavior layer for coding, repo workflow design, skills/rules/tools, verification gates, and durable learning writeback. |
| `agentic-scan` | Read-only repo audit command exposed as `/agentic-scan`. |

The guidelines are split into one-hop references so agents only load what they need:

- source-of-truth and context engineering;
- spec discipline and acceptance criteria;
- minimal coding discipline;
- skill and rules governance;
- tool/interface design;
- long-loop hygiene;
- verification and writeback;
- audit rubric and failure-mode eval seeds.

## Client Support

| Client | Native install path | Installer |
|---|---|---|
| Codex | `$CODEX_HOME/skills` | `scripts/install-codex-skills.sh` |
| Claude Code | `~/.claude/skills` or project `.claude/skills` | `scripts/install-claude-code.sh` |
| OpenCode | `~/.config/opencode/skills` or project `.opencode/skills` | `scripts/install-opencode.sh` |

Claude Code and OpenCode both support `SKILL.md` skills directly. OpenCode also supports a command file, so this package ships an OpenCode `/agentic-scan` command adapter.

## Quick Start

Clone the repo and run the installer for your client:

```sh
git clone <repo-url> agentic-engineering-kit
cd agentic-engineering-kit
scripts/validate-package.sh
```

Install for Codex:

```sh
scripts/install-codex-skills.sh
```

Install for Claude Code:

```sh
scripts/install-claude-code.sh
```

Install for OpenCode:

```sh
scripts/install-opencode.sh
```

Project-local install examples:

```sh
scripts/install-claude-code.sh --project /path/to/repo
scripts/install-opencode.sh --project /path/to/repo
```

Installers refuse to overwrite existing skill folders unless you pass `--force`:

```sh
scripts/install-claude-code.sh --force
scripts/install-opencode.sh --force
```

## Usage

For normal engineering work, ask the agent to use:

```text
agentic-engineering-guidelines
```

For a repo-level audit, run:

```text
/agentic-scan
```

The scan is read-only by default. It should report findings and a minimal patch plan. It should not edit files unless you explicitly ask it to implement fixes.

## Recommended Repo Wiring

Add this to a target repo's `AGENTS.md` or `CLAUDE.md`:

```md
Use `agentic-engineering-guidelines` for AI-assisted coding, repo workflow design, skill/rule/tool design, verification gates, and durable learning writeback.

Use `/agentic-scan` for repo-level AI engineering audits. The scan is read-only unless the user explicitly asks for fixes.

Local repo instructions, tests, schemas, and runtime skills override these general guidelines.
```

Client-specific snippets are available in:

- `adapters/claude-code/CLAUDE.snippet.md`
- `adapters/opencode/AGENTS.snippet.md`
- `adapters/opencode/opencode.snippet.jsonc`

## Example Audit

See `examples/agentic-scan-report.md` for the expected report shape:

- executive judgment;
- source-of-truth map;
- 0-3 scores across eight areas;
- must-fix / should-fix / optional hardening;
- checks run and not checked;
- minimal patch plan.

## Package Layout

```text
skills/
  agentic-engineering-guidelines/
    SKILL.md
    references/
      execution-constitution.md
      minimal-coding-discipline.md
      01-context-engineering.md
      02-skill-engineering.md
      03-rules-governance.md
      04-spec-coding.md
      05-tool-interface.md
      06-agent-loop-hygiene.md
      07-compounding-learning.md
      audit-rubric.md
      failure-modes.md
      output-template.md
      source-map.md
  agentic-scan/
    SKILL.md
scripts/
  install-codex-skills.sh
  install-claude-code.sh
  install-opencode.sh
  validate-package.sh
adapters/
  claude-code/
    README.md
    CLAUDE.snippet.md
  opencode/
    README.md
    AGENTS.snippet.md
    opencode.snippet.jsonc
    commands/agentic-scan.md
examples/
  agentic-scan-report.md
```

## Validation

Run before publishing:

```sh
scripts/validate-package.sh
bash -n scripts/*.sh
```

The validator checks required files, shell syntax, and known non-portable markers.

## Boundary

This is an independent open-source package. It contains original, distilled operational guidance only.

It does not include:

- third-party source documents;
- private wiki material;
- company or personal data;
- repository-specific local paths;
- generated dashboards or runtime mirrors.

Local repo instructions, tests, schemas, and runtime skills always override this general behavior layer.

## License

MIT. See `LICENSE`.
