#!/usr/bin/env bash
# land.sh — the merge-time gate.
#
# A PR merges only when all three of these hold, and the script says which one
# failed when one does:
#
#   1. the declared check (package.json test script -> `npm test`) is green at
#      the PR's exact head sha. Who ran it depends on what the base branch can
#      enforce: when it requires status checks (a public repo with branch
#      protection), the hosted run at that sha is the authority and is read, not
#      re-run; otherwise this script runs the check fresh in a worktree detached
#      at that sha — never read from a prior log;
#   2. a run record in factory/runs/ attests that sha green (read from the head
#      commit's tree, so it cannot be fabricated in a dirty working tree);
#   3. the PR is open, not a draft, mergeable, and its head contains the base
#      branch tip, so the merge cannot combine checked code with unchecked base.
#
# Why this exists rather than the pre-push hook: .githooks/pre-push:8 supports
# `git push --no-verify`, and a merge made in the GitHub UI runs no client hook
# at all. This is the check that runs on the merge side, after the code has
# already left the machine.
#
# Usage: bash factory/bin/land.sh <pr-number> [--dry-run] [--base <branch>]
#
#   --dry-run   perform every check, print the merge command, merge nothing
#   --base      base branch to require in the head (default: the PR's base)
#
# Exit 0: merged, or (with --dry-run) every check passed.
# Exit 1: refused. One `land: REFUSED: <reason>` line on stderr names the
#         condition that failed.
#
# Safe to run twice: a second run against a PR already merged at the same head
# sha, with this gate's own record on disk, exits 0 and merges nothing.
#
# Env: LAND_GH      the gh binary (default: gh). Fixtures point it at a stub, so
#                   the git-side checks stay real while the API is faked.
#      LAND_CHECK_CONTEXT  the required status check that carries the declared
#                   check (default: check-kit, this repo's workflow job name).

set -uo pipefail

RUN_RECORD_OPEN='```run-record'
DECLARED_CHECK="npm test --silent"
# The required status check whose run *is* the declared check. A base branch can
# require several contexts; a green lint job must not authorize a merge that
# never ran the declared check. Override per repo (the workflow's job name).
CHECK_CONTEXT="${LAND_CHECK_CONTEXT:-check-kit}"

usage() {
  cat <<'USAGE'
Usage: bash factory/bin/land.sh <pr-number> [--dry-run]

  --dry-run   perform every check, print the merge command, merge nothing

There is deliberately no way to name a different base: the base checked is the
PR's own baseRefName, because that is where GitHub will merge it.
USAGE
}

refuse() {
  echo "land: REFUSED: $*" >&2
  exit 1
}

PR=""
DRY_RUN=0
while [ $# -gt 0 ]; do
  case "$1" in
    --dry-run) DRY_RUN=1 ;;
    -h|--help) usage; exit 0 ;;
    ''|*[!0-9]*) refuse "usage: bash factory/bin/land.sh <pr-number> [--dry-run] (got '$1')" ;;
    *)
      [ -z "$PR" ] || refuse "one PR number per run (got '$PR' and '$1')"
      PR="$1" ;;
  esac
  shift
done
[ -n "$PR" ] || refuse "usage: bash factory/bin/land.sh <pr-number> [--dry-run]"

GH_BIN="${LAND_GH:-gh}"
command -v "$GH_BIN" >/dev/null 2>&1 || refuse "no gh binary at '$GH_BIN'"
command -v python3 >/dev/null 2>&1 || refuse "python3 is required to read gh's JSON"

# A hook, or any `git push`, exports GIT_DIR/GIT_WORK_TREE into its children, and
# `git -C <dir>` still honours them -- so a gate started from a hook would read
# the pushing repo instead of the one it was pointed at. Look where we stand.
unset GIT_DIR GIT_WORK_TREE GIT_INDEX_FILE GIT_PREFIX GIT_COMMON_DIR

ROOT=$(git rev-parse --show-toplevel 2>/dev/null) || refuse "not inside a git work tree"
RUNS="$ROOT/factory/runs"
WT=""
TMPDIR_LAND=$(mktemp -d)
CHECK_LOG="$TMPDIR_LAND/check.log"
BLOCKS="$TMPDIR_LAND/blocks"

cleanup() {
  [ -n "$WT" ] && git -C "$ROOT" worktree remove --force "$WT" >/dev/null 2>&1
  rm -rf "$TMPDIR_LAND"
}
trap cleanup EXIT

# --- 1. what GitHub says about the PR ---------------------------------------

info=$("$GH_BIN" pr view "$PR" --json number,state,isDraft,headRefOid,headRefName,baseRefName,mergeable,mergeStateStatus,url 2>&1) \
  || refuse "cannot read PR #$PR: $(printf '%s' "$info" | tail -n 2 | tr '\n' ' ')"

pr_field() {
  printf '%s' "$info" | python3 -c '
import json, sys
value = json.load(sys.stdin).get(sys.argv[1])
if value is True:  print("true")
elif value is False: print("false")
elif value is None: print("")
else: print(value)
' "$1" 2>/dev/null
}

STATE=$(pr_field state)
HEAD_SHA=$(pr_field headRefOid)
HEAD_REF=$(pr_field headRefName)
BASE_BRANCH=$(pr_field baseRefName)
[ -n "$BASE_BRANCH" ] || refuse "PR #$PR reports no base branch"
SHORT=$(printf '%s' "$HEAD_SHA" | cut -c1-8)
OWN_RECORD="$RUNS/land-pr$PR-$SHORT.md"

case "$HEAD_SHA" in
  ''|*[!0-9a-f]*)
    if [ "$STATE" = "MERGED" ] && [ -f "$OWN_RECORD" ]; then
      echo "land: already merged (#$PR, head $HEAD_SHA) — nothing to merge"
      exit 0
    fi
    refuse "PR #$PR has no usable head sha (headRefOid='$HEAD_SHA', state=$STATE)" ;;
esac
[ ${#HEAD_SHA} -eq 40 ] || refuse "PR #$PR head sha '$HEAD_SHA' is not a full 40-character sha"

echo "land: PR #$PR — $HEAD_REF -> $BASE_BRANCH at $HEAD_SHA"

if [ "$STATE" = "MERGED" ]; then
  if [ -f "$OWN_RECORD" ] && grep -qxF "head: $HEAD_SHA" "$OWN_RECORD"; then
    echo "land: already merged at $HEAD_SHA — this gate merged it; nothing to do"
    exit 0
  fi
  refuse "PR #$PR is already MERGED at $HEAD_SHA and this gate has no record of merging it"
fi
[ "$STATE" = "OPEN" ] || refuse "PR #$PR is $STATE, not OPEN"

if [ "$(pr_field isDraft)" = "true" ]; then
  refuse "PR #$PR is still a draft; a draft is not a merge candidate"
fi

MERGEABLE=$(pr_field mergeable)
MERGE_STATE=$(pr_field mergeStateStatus)
case "$MERGEABLE" in
  MERGEABLE) ;;
  CONFLICTING) refuse "GitHub reports conflicts for PR #$PR (mergeable=CONFLICTING)" ;;
  *) refuse "GitHub cannot say whether PR #$PR is mergeable (mergeable='$MERGEABLE', state='$MERGE_STATE'); rerun once GitHub has computed it" ;;
esac
case "$MERGE_STATE" in
  CLEAN|HAS_HOOKS) ;;
  BEHIND) refuse "PR #$PR is BEHIND $BASE_BRANCH; merging would combine checked head with unchecked base commits" ;;
  *)
    refuse "PR #$PR merge state is '$MERGE_STATE'; only CLEAN or HAS_HOOKS is landable" ;;
esac

# --- 2. git facts: the head sha moved, and is it behind its base? -----------

git -C "$ROOT" fetch --quiet origin "$BASE_BRANCH" 2>/dev/null \
  || refuse "cannot fetch origin $BASE_BRANCH"
# Fetch into a private ref rather than reading FETCH_HEAD: FETCH_HEAD is one
# file per clone, so two gate runs in the same checkout -- or any concurrent
# fetch -- overwrite each other's entry and this would compare the wrong sha.
LAND_REF="refs/land/pr-$PR"
git -C "$ROOT" fetch --quiet origin "+refs/pull/$PR/head:$LAND_REF" 2>/dev/null \
  || refuse "cannot fetch refs/pull/$PR/head; is #$PR a PR in this repo?"
FETCHED=$(git -C "$ROOT" rev-parse --verify "$LAND_REF^{commit}" 2>/dev/null)
[ "$FETCHED" = "$HEAD_SHA" ] \
  || refuse "the PR head moved: GitHub reports $HEAD_SHA, origin reports ${FETCHED:-nothing}; rerun against the new head"
git -C "$ROOT" cat-file -e "$HEAD_SHA^{commit}" 2>/dev/null \
  || refuse "head $HEAD_SHA is not a commit in this clone"

BASE_SHA=$(git -C "$ROOT" rev-parse "origin/$BASE_BRANCH^{commit}" 2>/dev/null) \
  || refuse "origin/$BASE_BRANCH does not resolve to a commit"
git -C "$ROOT" merge-base --is-ancestor "$BASE_SHA" "$HEAD_SHA" 2>/dev/null \
  || refuse "head $HEAD_SHA does not contain origin/$BASE_BRANCH ($BASE_SHA): merging now would merge code the check never saw"

# --- 3. the check definition must be the base's, not the PR's --------------
# A pull request that rewrites the declared check -- the `test` script, an npm
# lifecycle hook that runs before it, or a script file those invoke -- would
# otherwise be executed by this gate and attested green. That is the failure the
# gate exists to prevent: a check satisfiable without the work.
#
# So the fingerprint is deliberately broad, because "which files does the check
# read" is a question a PR can answer for you:
#
#   * every script in package.json (`pretest`, `test`, `posttest`, anything npm
#     may run), not just the `test` value;
#   * every tracked file under the definition paths, so the script itself and
#     anything beside it count;
#   * `.npmrc`, which can change what npm runs (`script-shell`);
#   * `node_modules/`, because npm puts `node_modules/.bin` on the PATH of every
#     script it runs -- a committed `node_modules/.bin/bash` shadows the real one
#     without touching package.json at all;
#   * `.github/workflows/`, because when a hosted run is the authority (3d), the
#     thing being trusted is this workflow's definition. A PR that replaced the
#     check step with `exit 0` and left package.json alone would otherwise be
#     attested by the run it had just neutered.
#
# If that is noisy for a repo, widen it further: the correct failure direction is
# a human verifying the new check, never a gate attesting a definition it has not
# read.
CHECK_DEF_PATHS="${LAND_CHECK_DEF:-scripts/ .npmrc node_modules/ .github/workflows/}"

scripts_json_at() {  # every package.json script, sorted: hooks included
  git -C "$ROOT" show "$1:package.json" 2>/dev/null | python3 -c '
import json, sys
try:
    print(json.dumps(json.load(sys.stdin).get("scripts", {}), sort_keys=True))
except Exception:
    print("")
' 2>/dev/null
}

def_tree_at() {  # one "<blob> <path>" line per tracked file under the paths
  local rev=$1 path
  for path in $CHECK_DEF_PATHS; do
    git -C "$ROOT" ls-tree -r "$rev" -- "$path" 2>/dev/null
  done | sort -k4
}

check_definition_at() {  # $1 = rev-ish; fingerprint of everything the check runs
  local scripts
  scripts=$(scripts_json_at "$1")
  printf 'scripts=%s\n' "$scripts"
  def_tree_at "$1"
}

BASE_DEF=$(check_definition_at "origin/$BASE_BRANCH")
HEAD_DEF=$(check_definition_at "$HEAD_SHA")
if [ "$BASE_DEF" != "$HEAD_DEF" ]; then
  def_changed=""
  BASE_SCRIPTS=$(scripts_json_at "origin/$BASE_BRANCH")
  HEAD_SCRIPTS=$(scripts_json_at "$HEAD_SHA")
  [ "$BASE_SCRIPTS" = "$HEAD_SCRIPTS" ] \
    || def_changed=" package.json(scripts: pretest/test/posttest/...)"
  def_paths=$(git -C "$ROOT" diff --name-only "origin/$BASE_BRANCH" "$HEAD_SHA" -- $CHECK_DEF_PATHS 2>/dev/null | tr '\n' ' ')
  [ -n "$def_paths" ] && def_changed="$def_changed $def_paths"
  refuse "check definition changed:${def_changed:- package.json or the files the check runs}; a human must verify the new check before this gate can attest it"
fi
echo "land: check definition matches origin/$BASE_BRANCH"

# --- 3d. the hosted check is the authority when the base requires it -------
# A public repo gets a hosted run of the declared check for free, and branch
# protection makes GitHub itself refuse a merge that lacks it -- no local
# process, and no `--no-verify`, can skip that. When the base branch declares
# required status checks, those runs are therefore the authority: this gate
# reads their conclusion at the exact head sha and does not re-run the check.
#
# A private repo on this plan has no hosted runs and no protection, so there the
# local run below stays the only evidence there is. Every run says which of the
# two it is relying on, so "the check is green" is never ambiguous about who ran
# it -- and "unavailable" is never reported as either green or red.
NWO=$("$GH_BIN" repo view --json nameWithOwner -q .nameWithOwner 2>/dev/null) || NWO=""
REQUIRED_CONTEXTS=""
SERVER_AUTHORITY=0
if [ -n "$NWO" ]; then
  protection=$("$GH_BIN" api "repos/$NWO/branches/$BASE_BRANCH/protection" 2>/dev/null) || protection=""
  REQUIRED_CONTEXTS=$(printf '%s' "$protection" | python3 -c '
import json, sys
try:
    rules = json.load(sys.stdin).get("required_status_checks") or {}
except Exception:
    sys.exit(0)
for context in rules.get("contexts") or []:
    print(context)
' 2>/dev/null) || REQUIRED_CONTEXTS=""
fi

# How many steps an Actions job actually executed. The REST check-run object
# carries no `steps` array, so a failure cannot be told apart from a job that
# never started by looking at the check run alone; the jobs API can.
#   0 = it ran something, 2 = no step ever ran, 1 = could not tell
job_steps_ran() {  # <details_url> <job name>
  local run_id jobs
  run_id=$(printf '%s' "$1" | sed -n 's#.*/actions/runs/\([0-9][0-9]*\).*#\1#p')
  [ -n "$run_id" ] || return 1
  jobs=$("$GH_BIN" api "repos/$NWO/actions/runs/$run_id/jobs?per_page=100" 2>/dev/null) || return 1
  printf '%s' "$jobs" | python3 -c '
import json, sys
name = sys.argv[1]
try:
    jobs = json.load(sys.stdin).get("jobs") or []
except Exception:
    sys.exit(1)
named = [job for job in jobs if not name or job.get("name") == name]
if not named:
    sys.exit(1)
sys.exit(0 if any(job.get("steps") for job in named) else 2)
' "$2" 2>/dev/null
}

if [ -n "$REQUIRED_CONTEXTS" ]; then
  # An API error here is not "no run": it is the gate failing to read the thing
  # it is about to trust, so it refuses rather than degrade into a merge.
  CHECKS=$("$GH_BIN" api "repos/$NWO/commits/$HEAD_SHA/check-runs?per_page=100" 2>/dev/null) \
    || refuse "cannot read the check runs at $HEAD_SHA from $NWO, and $BASE_BRANCH requires them"

  ALL_GREEN=1
  UNAVAILABLE=""
  declared_seen=0
  while IFS= read -r context; do
    [ -n "$context" ] || continue
    [ "$context" = "$CHECK_CONTEXT" ] && declared_seen=1
    # <status> <TAB> <conclusion> <TAB> <details_url>. A run for another sha is
    # not this sha's run.
    verdict=$(printf '%s' "$CHECKS" | python3 -c '
import json, sys
name, head = sys.argv[1], sys.argv[2]
try:
    runs = json.load(sys.stdin).get("check_runs") or []
except Exception:
    sys.exit(0)
for run in runs:
    if run.get("name") != name:
        continue
    if run.get("head_sha") and run.get("head_sha") != head:
        continue
    print("%s\t%s\t%s" % (run.get("status") or "", run.get("conclusion") or "",
                           run.get("details_url") or ""))
' "$context" "$HEAD_SHA" 2>/dev/null | tail -n 1)
    status=""; conclusion=""; details=""
    if [ -n "$verdict" ]; then
      status=${verdict%%$'\t'*}
      rest=${verdict#*$'\t'}
      conclusion=${rest%%$'\t'*}
      details=${rest#*$'\t'}
    fi
    if [ -z "$verdict" ]; then
      ALL_GREEN=0
      UNAVAILABLE="${UNAVAILABLE:+$UNAVAILABLE; }no run for '$context' at $HEAD_SHA"
    elif [ "$status" = "completed" ] && [ "$conclusion" = "success" ]; then
      echo "land: hosted check '$context' green at $HEAD_SHA (required by $BASE_BRANCH protection)"
    elif [ "$status" = "completed" ] && [ -n "$conclusion" ]; then
      # It finished and it did not pass. Whether that is a verdict on this tree
      # depends on whether anything ran: a job that never started (a billing
      # lock, a run cancelled before a runner picked it up) is silence, not a
      # red check. On any doubt this refuses rather than guessing.
      steps_state=0
      job_steps_ran "$details" "$context" || steps_state=$?
      case "$steps_state" in
        0) refuse "required check '$context' concluded '$conclusion' at $HEAD_SHA after running; not success" ;;
        2) ALL_GREEN=0
           UNAVAILABLE="${UNAVAILABLE:+$UNAVAILABLE; }'$context' never started (conclusion '$conclusion', no steps ran)" ;;
        *) refuse "required check '$context' concluded '$conclusion' at $HEAD_SHA and this gate cannot tell whether it ran; refusing rather than guessing" ;;
      esac
    else
      ALL_GREEN=0
      UNAVAILABLE="${UNAVAILABLE:+$UNAVAILABLE; }'$context' has no result yet (status '${status:-unknown}')"
    fi
  done <<EOF
$REQUIRED_CONTEXTS
EOF

  # A green run of some other required check is not an attestation of the
  # declared check: if this repo's check is not among the required contexts,
  # nothing hosted has run `npm test` for this PR.
  # A configuration error, not a degraded run: the base branch protects itself
  # with checks that are not this repo's declared check, so a green required
  # context would say nothing about `npm test`. Say so instead of merging.
  if [ "$declared_seen" = "0" ]; then
    refuse "the declared check '$CHECK_CONTEXT' is not among the required status checks on $BASE_BRANCH ($(printf '%s' "$REQUIRED_CONTEXTS" | tr '\n' ' ')); protection is not gating this check (set LAND_CHECK_CONTEXT if the job is named differently)"
  fi

  if [ "$ALL_GREEN" = "1" ]; then
    SERVER_AUTHORITY=1
  else
    # Degrade honestly: say the hosted check could not attest, then do the work
    # here and record which authority the merge actually rested on.
    FALLBACK_REASON=$UNAVAILABLE
    echo "land: the hosted check cannot attest ($UNAVAILABLE); running the declared check here instead"
  fi
fi

# --- 3c. the declared check, fresh, at the head sha ------------------------

if [ "$SERVER_AUTHORITY" = "1" ]; then
  echo "land: relying on the hosted check; no local run"
else
WT="$TMPDIR_LAND/head"
git -C "$ROOT" worktree add --detach "$WT" "$HEAD_SHA" >/dev/null 2>&1 \
  || refuse "cannot create a clean worktree at $HEAD_SHA"
AT_HEAD=$(git -C "$WT" rev-parse HEAD 2>/dev/null)
[ "$AT_HEAD" = "$HEAD_SHA" ] || refuse "clean worktree is at ${AT_HEAD:-nothing}, not $HEAD_SHA"

if ! grep -q '"test"[[:space:]]*:' "$WT/package.json" 2>/dev/null; then
  refuse "no declared check at $HEAD_SHA (no package.json test script); a head that cannot be checked is not landable"
fi

echo "land: running '$DECLARED_CHECK' in a clean worktree at $HEAD_SHA"
( cd "$WT" && bash -c "$DECLARED_CHECK" ) >"$CHECK_LOG" 2>&1
CHECK_STATUS=$?
if [ "$CHECK_STATUS" -ne 0 ]; then
  echo "--- $DECLARED_CHECK at $HEAD_SHA exited $CHECK_STATUS (last 40 lines) ---" >&2
  tail -n 40 "$CHECK_LOG" >&2
  refuse "the declared check ($DECLARED_CHECK) is red at $HEAD_SHA (exit $CHECK_STATUS)"
fi
CHECK_TAIL=$(tail -n 6 "$CHECK_LOG")
echo "land: declared check green at $HEAD_SHA"
fi

# --- 3b. the base can move while the check runs ----------------------------
# The check takes seconds; another merge can land in that window, turning
# "checked head" into "checked head plus an unchecked base tip". Re-read the
# base and refuse when the head no longer contains it. This shrinks the window
# to the gap between this fetch and the merge call; only a server-side
# up-to-date constraint closes it entirely.
git -C "$ROOT" fetch --quiet origin "$BASE_BRANCH" 2>/dev/null \
  || refuse "cannot re-fetch origin $BASE_BRANCH after the check"
BASE_NOW=$(git -C "$ROOT" rev-parse "origin/$BASE_BRANCH^{commit}" 2>/dev/null) \
  || refuse "origin/$BASE_BRANCH no longer resolves after the check"
if [ "$BASE_NOW" != "$BASE_SHA" ]; then
  git -C "$ROOT" merge-base --is-ancestor "$BASE_NOW" "$HEAD_SHA" 2>/dev/null \
    || refuse "origin/$BASE_BRANCH advanced from $(printf '%s' "$BASE_SHA" | cut -c1-8) to $(printf '%s' "$BASE_NOW" | cut -c1-8) while the check ran, and $HEAD_SHA does not contain it; rebase and rerun"
  echo "land: origin/$BASE_BRANCH moved to $(printf '%s' "$BASE_NOW" | cut -c1-8) during the check and the head already contains it"
  BASE_SHA=$BASE_NOW
fi

# --- 4. a run record that attests this sha green ---------------------------
#
# Records are read from the head commit's tree, not the working tree: an
# attestation that only exists on one laptop is not evidence that a station ran.
# A record block is:
#
#   ```run-record
#   head: <40-hex sha>
#   check: npm test
#   result: PASS
#   ```

records_at() {
  git -C "$ROOT" ls-tree -r --name-only "$1" -- factory/runs/ 2>/dev/null \
    | grep -E '\.md$' | grep -vE '/(TEMPLATE|README)\.md$'
}

record_blocks() {
  local files path
  files=$TMPDIR_LAND/record-files
  records_at "$1" > "$files"
  while IFS= read -r path; do
    [ -n "$path" ] || continue
    git -C "$ROOT" show "$1:$path" 2>/dev/null | awk -v f="$path" '
      /^```run-record[ \t]*$/ { inb = 1; head = ""; res = ""; chk = ""; next }
      inb && /^```[ \t]*$/ {
        if (head != "" && res != "") printf "%s\t%s\t%s\t%s\n", f, head, chk, res
        inb = 0; next
      }
      inb {
        line = $0
        if (match(line, /^[A-Za-z]+[ \t]*:/)) {
          key = substr(line, 1, RLENGTH); sub(/[ \t]*:$/, "", key)
          val = substr(line, RLENGTH + 1)
          gsub(/^[ \t]+/, "", val); gsub(/[ \t]+$/, "", val)
          if (key == "head") head = val
          else if (key == "result") res = val
          else if (key == "check") chk = val
        }
      }'
  done < "$files"
}

# Prints "<record path><TAB><attested sha>" for the first record that attests
# $1 green. A record naming a sha cannot be committed in that same sha, so the
# usual case is a record for an ancestor when the only change since is under
# factory/runs/; a record naming the head itself still matches, with no diff.
attesting_record() {
  local head=$1 path sha res
  record_blocks "$head" > "$BLOCKS"

  while IFS=$'\t' read -r path sha chk res; do
    [ -n "${path:-}" ] || continue
    [ "${res:-}" = "PASS" ] || continue
    # A green record for some other command is not an attestation of the
    # declared check. The record has to name it (or the exact command this
    # gate runs, which is the same check spelled out).
    case "${chk:-}" in
      "npm test"|"npm test --silent") ;;
      *) continue ;;
    esac
    case "${sha:-}" in ''|*[!0-9a-f]*) continue ;; esac
    [ ${#sha} -eq 40 ] || continue
    git -C "$ROOT" cat-file -e "$sha^{commit}" 2>/dev/null || continue
    git -C "$ROOT" merge-base --is-ancestor "$sha" "$head" 2>/dev/null || continue
    changed=$(git -C "$ROOT" diff --name-only "$sha" "$head" 2>/dev/null)
    if [ -z "$changed" ] || ! printf '%s\n' "$changed" | grep -qv '^factory/runs/'; then
      printf '%s\t%s\n' "$path" "$sha"; return 0
    fi
  done < "$BLOCKS"

  return 1
}

if [ "$SERVER_AUTHORITY" = "1" ]; then
  # The hosted run at the exact head sha *is* the attestation here: it is the
  # evidence a merge decision needs, produced by the system that will enforce
  # it. A factory/runs record is this working copy's substitute for that, kept
  # where no server can attest the check; requiring one as well would make the
  # published layout unlandable (the export strips live records, and the public
  # check refuses to let a PR add one).
  ATTESTED="(hosted check run at $HEAD_SHA on $NWO)"$'\t'"$HEAD_SHA"
  echo "land: attestation is the hosted check run at $HEAD_SHA, not a factory/runs record"
elif ! ATTESTED=$(attesting_record "$HEAD_SHA"); then
  # Print each attesting block's check name, not just PASS: a record that was
  # skipped because it named another check has to be visible as such.
  seen=$(awk -F'\t' '{print $2 " (" $4 ", check: " ($3 == "" ? "none" : $3) ")"}' "$BLOCKS" 2>/dev/null | sort -u | tr '\n' ' ')
  refuse "no green run record for $HEAD_SHA in factory/runs/ (records in this tree attest: ${seen:-nothing})"
fi
RECORD_PATH=${ATTESTED%%$'\t'*}
RECORD_SHA=${ATTESTED#*$'\t'}
echo "land: run record $RECORD_PATH attests $RECORD_SHA green"

# --- 5. merge, or say what would be merged --------------------------------

MERGE_CMD=("$GH_BIN" pr merge "$PR" --match-head-commit "$HEAD_SHA" --merge)

if [ "$DRY_RUN" = 1 ]; then
  echo "land: every condition holds for #$PR at $HEAD_SHA"
  echo "land: would run: ${MERGE_CMD[*]}"
  exit 0
fi

"${MERGE_CMD[@]}" || refuse "gh pr merge failed for #$PR at $HEAD_SHA (nothing merged by this script)"

# Record this gate's own run. Not committed here: the branch this gate stands in
# is not necessarily the merged branch, and pushing is the operator's call.
mkdir -p "$RUNS"
{
  echo "# Run — land #$PR ($HEAD_SHA)"
  echo
  echo "- **task:** approve"
  echo "- **trigger:** \`factory/bin/land.sh $PR\` (merge-time gate, not a §3 row)"
  echo "- **started / finished:** $(date -u +%Y-%m-%dT%H:%M:%SZ)"
  echo "- **branch / PR:** \`$HEAD_REF\` -> \`$BASE_BRANCH\`, PR #$PR"
  if [ "$SERVER_AUTHORITY" = "1" ]; then
    echo "- **checks:** the hosted check \`$CHECK_CONTEXT\` at $HEAD_SHA on $NWO"
    echo "  (the required check on $BASE_BRANCH that runs \`$DECLARED_CHECK\`). This"
    echo "  gate read its conclusion and did not run the check. Run detail:"
  elif [ -n "${FALLBACK_REASON:-}" ]; then
    echo "- **checks:** \`$DECLARED_CHECK\` at $HEAD_SHA, run by this script in a"
    echo "  worktree detached at that sha, because the hosted check could not attest"
    echo "  it ($FALLBACK_REASON). The merge rests on the local run, not on the"
    echo "  hosted one. Tail, pasted:"
  else
    echo "- **checks:** \`$DECLARED_CHECK\` at $HEAD_SHA, run by this script in a"
    echo "  worktree detached at that sha. Tail, pasted:"
  fi
  echo
  echo '```'
  printf '%s\n' "$CHECK_TAIL"
  echo '```'
  echo
  echo "- **findings:** attestation \`$RECORD_PATH\` (green for \`$RECORD_SHA\`);"
  echo "  head contains \`origin/$BASE_BRANCH\` ($BASE_SHA); merge state CLEAN"
  echo "- **next trigger:** human commits this record; the PR is merged"
  echo "- **notes:** merged as \`${MERGE_CMD[*]}\`"
  echo
  echo "$RUN_RECORD_OPEN"
  echo "head: $HEAD_SHA"
  echo "check: npm test"
  echo "result: PASS"
  echo '```'
} > "$OWN_RECORD"

echo "land: merged #$PR at $HEAD_SHA"
echo "land: wrote $OWN_RECORD — commit it: git add factory/runs && git commit -m 'run: land #$PR'"
