#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
force=false
skills_dest="$HOME/.config/opencode/skills"
commands_dest="$HOME/.config/opencode/commands"

usage() {
  printf 'Usage: scripts/install-opencode.sh [--force] [--project /path/to/repo] [skills-destination]\n'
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
      skills_dest="$2/.opencode/skills"
      commands_dest="$2/.opencode/commands"
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      skills_dest="$1"
      commands_dest="$(dirname "$1")/commands"
      shift
      ;;
  esac
done

mkdir -p "$skills_dest" "$commands_dest"

for skill in agentic-engineering-guidelines agentic-scan; do
  if [[ -e "$skills_dest/$skill" && "$force" != true ]]; then
    printf 'destination exists: %s\n' "$skills_dest/$skill" >&2
    printf 'rerun with --force to overwrite\n' >&2
    exit 1
  fi
  if [[ -e "$skills_dest/$skill" ]]; then
    rm -rf "$skills_dest/$skill"
  fi
  cp -R "$repo_root/skills/$skill" "$skills_dest/$skill"
done

command_file="$commands_dest/agentic-scan.md"
if [[ -e "$command_file" && "$force" != true ]]; then
  printf 'destination exists: %s\n' "$command_file" >&2
  printf 'rerun with --force to overwrite\n' >&2
  exit 1
fi
cp "$repo_root/adapters/opencode/commands/agentic-scan.md" "$command_file"

printf 'Installed OpenCode skills to %s\n' "$skills_dest"
printf 'Installed OpenCode command to %s\n' "$command_file"
