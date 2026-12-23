#!/usr/bin/env bash
# explore.sh — the factory's first station: a ticket becomes a spec.
#
# Reads factory/tickets/<slug>.md and writes factory/specs/<slug>.md from the
# agent's reply. The agent never touches the filesystem: it gets read-only
# tools and prints the spec, and this runner is the only writer. It never
# pushes and never edits source.
#
# Usage: factory/bin/explore.sh <ticket-file> [--dry-run]
# Env:   AGENT_CMD   agent fed the prompt on stdin; its stdout IS the spec
#                    (default: claude -p --allowedTools Read,Grep,Glob)
set -euo pipefail
cd "$(dirname "$0")/../.."

DRY_RUN=0
TICKET=""
for arg in "$@"; do
  case "$arg" in
    --dry-run) DRY_RUN=1 ;;
    *) TICKET="$arg" ;;
  esac
done

die() { echo "explore: $*" >&2; exit 1; }

[ -n "$TICKET" ] || die "usage: factory/bin/explore.sh <ticket-file> [--dry-run]"
[ -f "$TICKET" ] || die "no such ticket: $TICKET"

for section in "## What hurts" "## Done when" "## Out of scope"; do
  grep -qF "$section" "$TICKET" \
    || die "ticket is missing '$section' (copy factory/tickets/TEMPLATE.md)"
done

slug=$(basename "$TICKET" .md)
spec="factory/specs/$slug.md"
[ "$slug" != "TEMPLATE" ] || die "that is the template; copy it to a ticket first"

PROMPT=$(mktemp)
{
  cat factory/prompts/explore.md
  cat "$TICKET"
} > "$PROMPT"

if [ "$DRY_RUN" = "1" ]; then
  cat "$PROMPT"
  rm -f "$PROMPT"
  exit 0
fi

AGENT_CMD="${AGENT_CMD:-claude -p --allowedTools Read,Grep,Glob}"
REPLY=$(mktemp)
echo "explore: $TICKET -> $spec via: $AGENT_CMD"
AGENT_STATUS=0
$AGENT_CMD < "$PROMPT" > "$REPLY" || AGENT_STATUS=$?
rm -f "$PROMPT"

# Judge the reply before anything is written. Headings alone are not a spec:
# each section needs content, acceptance criteria need numbered items, and a
# crashed agent is never a handoff, however much it printed first.
REQUIRED=("## Context" "## Acceptance criteria" "## Files to touch" "## Out of scope" "## Risks")

# A required heading is a line of its own: `## Acceptance criteriaX` is a
# malformed heading, not that section, so it opens no section and satisfies
# nothing. Trailing whitespace is tolerated; a suffix is not. Prints the body of
# a heading that is present and exits 3 when it is absent, so presence and body
# come from the same rule.
section() {
  awk -v h="$1" '
    { line = $0; sub(/[ \t\r]+$/, "", line) }
    line == h { seen = 1; inside = 1; next }
    inside && /^## / { inside = 0 }
    inside { print }
    END { exit(seen ? 0 : 3) }
  ' "$REPLY"
}

# The numbered item has to be under Acceptance criteria: a numbered line
# anywhere else in the reply, such as a numbered Risks list, is not a criterion.
criteria_numbered() {
  section "## Acceptance criteria" | grep -qE '^[0-9]+\.'
}

missing=""
empty=""
for heading in "${REQUIRED[@]}"; do
  if ! body=$(section "$heading"); then
    missing="$missing $heading"
  elif ! printf '%s\n' "$body" | grep -q '[^[:space:]]'; then
    empty="$empty $heading"
  fi
done

status="needs-human"
if [ "$AGENT_STATUS" -ne 0 ]; then
  reason="agent exited $AGENT_STATUS"
elif [ -n "$missing" ]; then
  reason="reply is missing:$missing"
elif [ -n "$empty" ]; then
  reason="sections with no content:$empty"
elif ! criteria_numbered; then
  reason="acceptance criteria are not a numbered list"
elif grep -qF "## Blocker" "$REPLY"; then
  status="blocked"
  reason="the agent reported a Blocker"
else
  status="spec-ready"
  reason="all required sections present, with numbered criteria"
fi

# The canonical spec must never point at an artifact this run did not write.
spec_recorded="$spec"
if [ "$status" = "spec-ready" ]; then
  [ -f "$spec" ] && mv "$spec" "$spec.previous"
  mv "$REPLY" "$spec"
  echo "explore: wrote $spec"
else
  if [ -f "$spec" ]; then
    mv "$spec" "$spec.previous"
    echo "explore: previous spec moved to $spec.previous" >&2
  fi
  cp "$REPLY" "$spec.rejected"
  rm -f "$REPLY"
  spec_recorded="(none — this run wrote no spec)"
  echo "explore: reply kept at $spec.rejected ($reason)" >&2
fi

n=1
while [ -f "factory/runs/$slug-explore-$n.md" ]; do n=$((n + 1)); done
run="factory/runs/$slug-explore-$n.md"

{
  printf '# Run — %s #%d (explore)\n\n' "$slug" "$n"
  printf -- '- **task:** explore\n'
  printf -- '- **trigger:** %s\n' "$TICKET"
  printf -- '- **status:** %s\n' "$status"
  printf -- '- **spec:** %s\n' "$spec_recorded"
  printf -- '- **checks:** required spec sections — %s\n' "$reason"
  case "$status" in
    spec-ready) printf -- '- **next trigger:** implement, once the spec is reviewed\n' ;;
    blocked)    printf -- '- **next trigger:** needs-human — the ticket cannot be executed as written\n' ;;
    *)          printf -- '- **next trigger:** needs-human — rerun explore or fix the ticket\n' ;;
  esac
} > "$run"

echo "explore: $status -> $run"
[ "$status" = "spec-ready" ]
