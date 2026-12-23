#!/bin/bash
# builder-gate.sh — Stop hook: a builder may not finish until the repository's
# own declared check passes.
#
# Fails closed: a repository with no declared check is blocked, not allowed.
# The check always runs under a deadline, with or without GNU coreutils.
#
# Usage:  builder-gate.sh [project-dir]      (Stop hook JSON arrives on stdin)
# Env:    CLAUDE_PROJECT_DIR            default target directory
#         BUILDER_GATE_TIMEOUT          seconds before the check is abandoned (600)
#         BUILDER_GATE_FORCE_FALLBACK=1 skip timeout/gtimeout, use the portable
#                                       watchdog (set by check-kit so the path
#                                       that runs on macOS is covered in CI)

INPUT=$(cat)
ROOT="${1:-${CLAUDE_PROJECT_DIR:-$PWD}}"
DEADLINE="${BUILDER_GATE_TIMEOUT:-600}"

# A stop that is already being blocked gets through, so a red check cannot
# wedge the session in an endless stop/retry cycle. The 3-iteration cap in
# loop.sh is the other half of that brake. This runs before every other check
# so no blocked state is the one that cannot clear.
stop_is_active() {
  if command -v jq >/dev/null 2>&1; then
    printf '%s' "$INPUT" | jq -e '.stop_hook_active == true' >/dev/null 2>&1
  else
    printf '%s' "$INPUT" | grep -qE '"stop_hook_active"[[:space:]]*:[[:space:]]*true'
  fi
}

if stop_is_active; then
  exit 0
fi

cd "$ROOT" 2>/dev/null || { echo "Blocked: cannot enter $ROOT" >&2; exit 2; }

# A bad deadline blocks rather than removing the bound: GNU timeout parses
# suffixes like `10m`, the portable watchdog cannot, so refuse both.
if ! [[ "$DEADLINE" =~ ^[1-9][0-9]*$ ]]; then
  echo "Blocked: BUILDER_GATE_TIMEOUT must be a positive integer of seconds, got '$DEADLINE'." >&2
  exit 2
fi

if [ -f package.json ] && grep -q '"test"[[:space:]]*:' package.json; then
  CHECK="npm test --silent"
elif [ -f Makefile ] && grep -qE '^check:' Makefile; then
  CHECK="make check"
elif [ -f Cargo.toml ]; then
  CHECK="cargo test --quiet"
elif [ -f go.mod ]; then
  CHECK="go test ./..."
else
  echo "Blocked: no declared check in $ROOT" >&2
  echo "Declare one (package.json test script, Makefile check target, Cargo.toml, or go.mod)." >&2
  echo "A builder that cannot be checked is not finished." >&2
  exit 2
fi

# The deadline is never optional: GNU timeout or gtimeout when present, else a
# portable watchdog. A check with no bound would let one hanging test hold the
# session open forever.
TIMEOUT_BIN=""
if [ "${BUILDER_GATE_FORCE_FALLBACK:-0}" != "1" ]; then
  if command -v timeout >/dev/null 2>&1; then
    TIMEOUT_BIN="timeout"
  elif command -v gtimeout >/dev/null 2>&1; then
    TIMEOUT_BIN="gtimeout"
  fi
fi

OUTPUT_FILE=$(mktemp)

run_deadline() {
  if [ -n "$TIMEOUT_BIN" ]; then
    "$TIMEOUT_BIN" "$DEADLINE" bash -c "$CHECK"
    return $?
  fi
  # Job control gives the check its own process group, so a deadline hit stops
  # the check's children too — a signal to the leader alone orphans npm/node.
  set -m
  bash -c "$CHECK" &
  local pid=$!
  set +m
  local waited=0
  while kill -0 "$pid" 2>/dev/null; do
    if [ "$waited" -ge "$DEADLINE" ]; then
      kill -TERM -"$pid" 2>/dev/null || kill -TERM "$pid" 2>/dev/null
      sleep 1
      kill -KILL -"$pid" 2>/dev/null || kill -KILL "$pid" 2>/dev/null
      # The group can still gain members while the leader dies, so confirm it
      # is empty instead of assuming one signal was enough.
      if command -v pgrep >/dev/null 2>&1; then
        for _ in 1 2 3; do
          pgrep -g "$pid" >/dev/null 2>&1 || break
          kill -KILL -"$pid" 2>/dev/null
          sleep 0.3
        done
      fi
      wait "$pid" 2>/dev/null
      return 124
    fi
    sleep 1
    waited=$((waited + 1))
  done
  wait "$pid"
}

run_deadline >"$OUTPUT_FILE" 2>&1
STATUS=$?

if [ "$STATUS" -eq 124 ]; then
  echo "Blocked: check exceeded ${DEADLINE}s and was stopped." >&2
  tail -n 40 "$OUTPUT_FILE" >&2
  echo "A check that hangs is a failure. Fix it or raise BUILDER_GATE_TIMEOUT." >&2
  rm -f "$OUTPUT_FILE"
  exit 2
fi

if [ "$STATUS" -ne 0 ]; then
  echo "Blocked: '$CHECK' failed (exit $STATUS). Last 40 lines:" >&2
  tail -n 40 "$OUTPUT_FILE" >&2
  echo "Fix the code, not the check. If the check itself is wrong, escalate to a human." >&2
  rm -f "$OUTPUT_FILE"
  exit 2
fi

rm -f "$OUTPUT_FILE"
exit 0
