# OpenCode Adapter

OpenCode supports `SKILL.md` folders directly. It can discover this kit from:

- project-local `.opencode/skills/<name>/SKILL.md`
- global `~/.config/opencode/skills/<name>/SKILL.md`
- Claude-compatible `.claude/skills/<name>/SKILL.md`
- agent-compatible `.agents/skills/<name>/SKILL.md`

Use the bundled installer for native OpenCode paths:

```sh
scripts/install-opencode.sh
```

Project-local install:

```sh
scripts/install-opencode.sh --project /path/to/repo
```

Overwrite existing installed copies:

```sh
scripts/install-opencode.sh --force
```

The installer also copies `agentic-scan.md` into OpenCode's `commands/` directory, so `/agentic-scan` works as a TUI command that asks OpenCode to load the `agentic-scan` skill.

## Recommended Files

- `AGENTS.snippet.md`: project rules snippet.
- `opencode.snippet.jsonc`: optional config snippet for allowing this skill family.
- `commands/agentic-scan.md`: command template used by the installer.
