#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
force=false
dest="$HOME/.claude/skills"

usage() {
  printf 'Usage: scripts/install-claude-code.sh [--force] [--project /path/to/repo] [destination]\n'
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --force)
      force=true
      shift
      ;;
    --project)
      if [[ $# -lt 2 ]]; then
        printf 'missing path after --project\n' >&2
        exit 2
      fi
      dest="$2/.claude/skills"
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      dest="$1"
      shift
      ;;
  esac
done

mkdir -p "$dest"

for skill in agentic-engineering-guidelines agentic-scan; do
  if [[ -e "$dest/$skill" && "$force" != true ]]; then
    printf 'destination exists: %s\n' "$dest/$skill" >&2
    printf 'rerun with --force to overwrite\n' >&2
    exit 1
  fi
  if [[ -e "$dest/$skill" ]]; then
    rm -rf "$dest/$skill"
  fi
  cp -R "$repo_root/skills/$skill" "$dest/$skill"
done

printf 'Installed Claude Code skills to %s\n' "$dest"
