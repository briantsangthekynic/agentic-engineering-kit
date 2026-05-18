# Contributing

Contributions should preserve the package boundary: this project contains original, portable operational guidance only.

## Ground Rules

- Do not add third-party source documents, private notes, local wiki content, or company-specific material.
- Do not add repo-specific absolute paths.
- Keep `SKILL.md` files concise; move detailed guidance into one-hop references.
- Prefer specific failure modes, checks, and examples over broad motivational language.
- Keep install scripts safe by default: no overwrite unless `--force` is passed.

## Before Opening A PR

Run:

```sh
scripts/validate-package.sh
bash -n scripts/*.sh
```

If you change client adapter behavior, test the relevant installer against a temporary directory:

```sh
tmpdir=$(mktemp -d)
scripts/install-claude-code.sh --project "$tmpdir"
scripts/install-opencode.sh --project "$tmpdir"
```

## Release Checklist

- `README.md` install instructions are current.
- `CHANGELOG.md` has a new entry.
- `LICENSE` and `NOTICE.md` are present.
- `scripts/validate-package.sh` passes.
- Archive contents match the release directory.
