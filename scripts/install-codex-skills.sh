#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
force=false
dest="${CODEX_HOME:-$HOME/.codex}/skills"

for arg in "$@"; do
  case "$arg" in
    --force)
      force=true
      ;;
    -h|--help)
      printf 'Usage: scripts/install-codex-skills.sh [--force] [destination]\n'
      exit 0
      ;;
    *)
      dest="$arg"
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

printf 'Installed skills to %s\n' "$dest"
