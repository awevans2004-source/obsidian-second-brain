#!/usr/bin/env bash
# PostToolUse wrapper for this repo's clone-and-boot setup, where the repo
# root doubles as the Obsidian vault. The stock validator checks every .md
# under OBSIDIAN_VAULT_PATH, which here would also flag skill source files
# (commands/, references/, README, ...). Skip those, then delegate to the
# stock hooks/validate-ai-first.sh for real vault notes.

INPUT=$(cat)
FILE=$(printf '%s' "$INPUT" | jq -r '.tool_input.file_path // ""' 2>/dev/null)
[[ -z "$FILE" ]] && exit 0

ROOT="${CLAUDE_PROJECT_DIR:-$(cd "$(dirname "$0")/../.." && pwd)}"

case "$FILE" in
  "$ROOT"/commands/*|"$ROOT"/references/*|"$ROOT"/scripts/*|"$ROOT"/adapters/*|\
  "$ROOT"/hooks/*|"$ROOT"/tests/*|"$ROOT"/docs/*|"$ROOT"/integrations/*|\
  "$ROOT"/examples/*|"$ROOT"/media/*|"$ROOT"/.github/*|"$ROOT"/.claude/*|\
  "$ROOT"/dist/*|\
  "$ROOT"/CLAUDE.md|"$ROOT"/README.md|"$ROOT"/CHANGELOG.md|"$ROOT"/SKILL.md|\
  "$ROOT"/architecture.md|"$ROOT"/CONTRIBUTING.md|"$ROOT"/CODE_OF_CONDUCT.md|\
  "$ROOT"/SECURITY.md|"$ROOT"/ECOSYSTEM.md|"$ROOT"/FORK_INSIGHTS.md|\
  "$ROOT"/DELTAS.md|"$ROOT"/llms.txt)
    exit 0 ;;
esac

printf '%s' "$INPUT" | OBSIDIAN_VAULT_PATH="$ROOT" bash "$ROOT/hooks/validate-ai-first.sh"
