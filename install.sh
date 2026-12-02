#!/usr/bin/env bash
# kilroy-anti-slop installer: installs the skill into every detected agent skill
# catalog and appends the binding snippet to the matching instructions file.
# Idempotent. Override with env vars; see INSTALL.md.
set -euo pipefail

SRC_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_NAME="kilroy-anti-slop"

# Copilot mode: installs the GitHub Copilot files into a repository's .github folder.
# Usage: install.sh --copilot [target-repo-dir]   (default target: current directory)
if [ "${1:-}" = "--copilot" ]; then
  TARGET_REPO="${2:-$PWD}"
  mkdir -p "$TARGET_REPO/.github/instructions" "$TARGET_REPO/.github/prompts" "$TARGET_REPO/.github/chatmodes"
  cp "$SRC_DIR/copilot/copilot-instructions.md" "$TARGET_REPO/.github/copilot-instructions.md"
  cp "$SRC_DIR/copilot/instructions/kilroy-anti-slop.instructions.md" "$TARGET_REPO/.github/instructions/kilroy-anti-slop.instructions.md"
  cp "$SRC_DIR/copilot/prompts/kilroy-anti-slop.prompt.md" "$TARGET_REPO/.github/prompts/kilroy-anti-slop.prompt.md"
  cp "$SRC_DIR/copilot/chatmodes/kilroy-anti-slop.chatmode.md" "$TARGET_REPO/.github/chatmodes/kilroy-anti-slop.chatmode.md"
  echo "Copilot files installed -> $TARGET_REPO/.github/"
  echo "  copilot-instructions.md      applies the standard to every Copilot request in this repo"
  echo "  instructions/…instructions.md  applies it to markdown edits (scoped by applyTo glob)"
  echo "  prompts/…prompt.md             call it in Copilot Chat: #kilroy-anti-slop"
  echo "  chatmodes/…chatmode.md         pick 'kilroy-anti-slop' in the chat mode picker"
  echo "Commit the .github folder so the whole team and the Copilot coding agent get it."
  exit 0
fi

# Detect skill catalog directories (override: KILROY_ANTI_SLOP_SKILLS_DIR)
declare -a TARGETS
if [ -n "${KILROY_ANTI_SLOP_SKILLS_DIR:-}" ]; then
  TARGETS+=("$KILROY_ANTI_SLOP_SKILLS_DIR")
else
  for d in "$HOME/.agents/skills" "$HOME/.claude/skills"; do
    [ -d "$d" ] && TARGETS+=("$d")
  done
  if [ ${#TARGETS[@]} -eq 0 ]; then
    TARGETS+=("$HOME/.agents/skills")
  fi
fi

for target in "${TARGETS[@]}"; do
  mkdir -p "$target/$SKILL_NAME"
  cp "$SRC_DIR/$SKILL_NAME/SKILL.md" "$target/$SKILL_NAME/SKILL.md"
  echo "installed skill -> $target/$SKILL_NAME/SKILL.md"
done

# Detect instructions file (override: KILROY_ANTI_SLOP_AGENTS_FILE)
if [ -n "${KILROY_ANTI_SLOP_AGENTS_FILE:-}" ]; then
  AGENTS_FILE="$KILROY_ANTI_SLOP_AGENTS_FILE"
else
  AGENTS_FILE=""
  for f in "$HOME/.agents/AGENTS.md" "$HOME/.claude/CLAUDE.md" "$HOME/.codex/AGENTS.md"; do
    [ -f "$f" ] && AGENTS_FILE="$f" && break
  done
  [ -z "$AGENTS_FILE" ] && AGENTS_FILE="$HOME/.agents/AGENTS.md"
fi

if grep -q "kilroy-anti-slop" "$AGENTS_FILE" 2>/dev/null; then
  echo "snippet already present in $AGENTS_FILE, skipping append"
else
  {
    echo ""
    echo "# BEGIN kilroy-anti-slop block (communication standards)"
    cat "$SRC_DIR/integration/AGENTS-snippet.md"
    echo "# END kilroy-anti-slop block"
  } >> "$AGENTS_FILE"
  echo "snippet appended -> $AGENTS_FILE"
fi

# Verify
MISSING=0
for target in "${TARGETS[@]}"; do
  [ -f "$target/$SKILL_NAME/SKILL.md" ] || { echo "MISSING: $target/$SKILL_NAME/SKILL.md"; MISSING=1; }
done
[ "$MISSING" -eq 0 ] && echo "verify: all skill copies present" || { echo "verify FAILED"; exit 1; }

echo ""
echo "Done. Restart agent sessions so skill catalogs reload, then verify the"
echo "skill '$SKILL_NAME' appears in the session skill list."
echo "Try the advisory linter on any draft: tools/cadence_lint.sh draft.md"
echo "Uninstall: bash uninstall.sh"
