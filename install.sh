#!/usr/bin/env bash
# communication-standards installer: copies the human-cadence skill into your
# agent skill catalog and appends the binding snippet to your global AGENTS.md.
# Idempotent: safe to run twice. Override targets with env vars.
set -euo pipefail

SRC_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_DIR="${HUMAN_CADENCE_SKILLS_DIR:-$HOME/.agents/skills}"
AGENTS_FILE="${HUMAN_CADENCE_AGENTS_FILE:-$HOME/.agents/AGENTS.md}"

mkdir -p "$SKILLS_DIR/human-cadence"
cp "$SRC_DIR/human-cadence/SKILL.md" "$SKILLS_DIR/human-cadence/SKILL.md"
echo "installed skill -> $SKILLS_DIR/human-cadence/SKILL.md"

if [ -f "$AGENTS_FILE" ]; then
  if grep -q "human-cadence" "$AGENTS_FILE"; then
    echo "snippet already present in $AGENTS_FILE, skipping append"
  else
    {
      echo ""
      echo "# BEGIN human-cadence block (communication-standards)"
      cat "$SRC_DIR/integration/AGENTS-snippet.md"
      echo "# END human-cadence block"
    } >> "$AGENTS_FILE"
    echo "snippet appended -> $AGENTS_FILE"
  fi
else
  mkdir -p "$(dirname "$AGENTS_FILE")"
  {
    echo "# Global agent rules"
    echo ""
    cat "$SRC_DIR/integration/AGENTS-snippet.md"
  } > "$AGENTS_FILE"
  echo "created $AGENTS_FILE with the snippet"
fi

echo ""
echo "Done. Restart agent sessions so the skill catalog reloads, then verify:"
echo "  the skill 'human-cadence' appears in your session's skill list."
echo "Uninstall: delete $SKILLS_DIR/human-cadence and the marked block in $AGENTS_FILE."
