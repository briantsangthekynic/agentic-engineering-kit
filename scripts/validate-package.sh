#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

required=(
  "README.md"
  "LICENSE"
  "NOTICE.md"
  "CHANGELOG.md"
  "CONTRIBUTING.md"
  "adapters/claude-code/CLAUDE.snippet.md"
  "adapters/opencode/AGENTS.snippet.md"
  "adapters/opencode/commands/agentic-scan.md"
  "skills/agentic-engineering-guidelines/SKILL.md"
  "skills/agentic-engineering-guidelines/references/execution-constitution.md"
  "skills/agentic-engineering-guidelines/references/minimal-coding-discipline.md"
  "skills/agentic-scan/SKILL.md"
)

for path in "${required[@]}"; do
  if [[ ! -f "$repo_root/$path" ]]; then
    printf 'missing required file: %s\n' "$path" >&2
    exit 1
  fi
done

for script in "$repo_root"/scripts/*.sh; do
  bash -n "$script"
done

blocked_patterns=(
  'Byte''Dance'
  'TR''AE'
  'Tr''ae'
  '字''节'
  '/Use''rs/'
  'content''-os'
  'wiki''/sources'
  'do''cx'
  'LIN''LEE'
  'Lemon'' Tea'
  'brian''tsang'
  'Cy''N1'
)

for pattern in "${blocked_patterns[@]}"; do
  if grep -RInF "$pattern" "$repo_root" --exclude-dir=.git --exclude='*.tar.gz'; then
    printf 'found non-portable or third-party source marker: %s\n' "$pattern" >&2
    exit 1
  fi
done

printf 'package validation ok\n'
