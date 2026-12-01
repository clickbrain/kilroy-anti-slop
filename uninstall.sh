#!/usr/bin/env bash
# kilroy-anti-slop uninstaller: removes installed skill copies and marked blocks.
# Mirrors the installer's target detection exactly: if the installer ran with
# KILROY_ANTI_SLOP_SKILLS_DIR set, run the uninstaller with the same variable set.
set -euo pipefail

SKILL_NAME="kilroy-anti-slop"

declare -a TARGETS
if [ -n "${KILROY_ANTI_SLOP_SKILLS_DIR:-}" ]; then
  TARGETS+=("$KILROY_ANTI_SLOP_SKILLS_DIR")
else
  for d in "$HOME/.agents/skills" "$HOME/.claude/skills"; do
    [ -d "$d/$SKILL_NAME" ] && TARGETS+=("$d")
  done
fi

for d in "${TARGETS[@]}"; do
  if [ -d "$d/$SKILL_NAME" ]; then
    rm -rf "$d/$SKILL_NAME"
    echo "removed $d/$SKILL_NAME"
  fi
done

AGENTS_FILE="${KILROY_ANTI_SLOP_AGENTS_FILE:-}"
if [ -z "$AGENTS_FILE" ]; then
  for f in "$HOME/.agents/AGENTS.md" "$HOME/.claude/CLAUDE.md" "$HOME/.codex/AGENTS.md"; do
    [ -f "$f" ] && AGENTS_FILE="$f" && break
  done
fi

if [ -n "$AGENTS_FILE" ] && [ -f "$AGENTS_FILE" ] && grep -q "BEGIN kilroy-anti-slop block" "$AGENTS_FILE"; then
  sed -i '' '/# BEGIN kilroy-anti-slop block/,/# END kilroy-anti-slop block/d' "$AGENTS_FILE"
  echo "removed marked block from $AGENTS_FILE"
fi

echo "uninstall complete. Restart agent sessions to refresh catalogs."
