#!/usr/bin/env bash
# kilroy-anti-slop advisory linter: flags candidate cadence-ban shapes in a draft.
# ADVISORY ONLY. It flags candidates for a human or second-agent read; it does not
# judge cadence. Expect false positives (a quoted ban example, a sourced absolute).
# Usage: cadence_lint.sh draft.md [--strict]   (--strict exits 1 on any hit)
# Exit codes: 0 clean or hits in advisory mode, 1 hits in strict mode, 2 usage error.

FILE="${1:?usage: cadence_lint.sh draft.md [--strict]}"
STRICT="${2:-}"
[ -f "$FILE" ] || { echo "no such file: $FILE"; exit 2; }

HITS=0
OUT=""

# name:regex pairs (one per line)
PATTERNS="reveal:^(The trick|The real story|Here's the thing|What I can't shake)
scold:^(Stop|Start|Remember|Don't) 
audience-call:^(For anyone|If you're)
absolute:the only .*(cannot|can't|never)|nothing will (ever|be safe)
metaphor-as-argument:known lever|beats? scale|unlock(s|ing)? the power"

while IFS=: read -r name regex; do
  [ -z "$name" ] && continue
  matches=$(grep -niE "$regex" "$FILE" 2>/dev/null || true)
  if [ -n "$matches" ]; then
    while IFS= read -r m; do
      OUT="$OUT${m%%:*}  [$name]  ${m#*:}
"
      HITS=$((HITS+1))
    done <<< "$matches"
  fi
done <<< "$PATTERNS"

# Slogan closer: final non-empty line ends on an abstraction flag
last=$(grep -v '^[[:space:]]*$' "$FILE" | tail -1 || true)
if echo "$last" | grep -qiE "(wins|loses|changes everything|the future of)"; then
  OUT="$OUT[last-line]  [slogan-closer]  $last
"
  HITS=$((HITS+1))
fi

# Restated aphorism: the same contrast shape used more than twice
c=$(grep -ciE " not [^.]* but | instead of " "$FILE" || true)
if [ "$c" -gt 2 ]; then
  OUT="$OUT[restated-aphorism]  contrast shape used $c times; state it once in the summary
"
  HITS=$((HITS+1))
fi

if [ "$HITS" -eq 0 ]; then
  echo "no candidate shapes flagged. Advisory only: run the read-aloud gate anyway."
  exit 0
fi

printf '%s' "$OUT"
echo ""
echo "$HITS candidate shape(s) flagged in $FILE. Advisory only: a human or second-agent read decides."
if [ "$STRICT" = "--strict" ]; then exit 1; fi
exit 0
