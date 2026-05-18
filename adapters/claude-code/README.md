# Claude Code Adapter

Claude Code supports `SKILL.md` folders directly. Installing this kit into either `~/.claude/skills/` or a project `.claude/skills/` directory makes both skills available:

- `/agentic-engineering-guidelines`
- `/agentic-scan`

Use the bundled installer:

```sh
scripts/install-claude-code.sh
```

Project-local install:

```sh
scripts/install-claude-code.sh --project /path/to/repo
```

Overwrite existing installed copies:

```sh
scripts/install-claude-code.sh --force
```

## Recommended `CLAUDE.md` Snippet

Copy `CLAUDE.snippet.md` into a project `CLAUDE.md` when you want the repo to advertise this workflow explicitly.

Claude Code should discover the skills without the snippet, but the snippet helps future sessions understand when to prefer `/agentic-scan` and how local repo rules should override the general behavior layer.
