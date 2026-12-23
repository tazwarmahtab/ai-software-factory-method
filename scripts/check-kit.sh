#!/usr/bin/env bash
# Declared checks for this repo: every extracted kit payload must still parse.
set -eu
cd "$(dirname "$0")/.."
fail=0
for f in kit/*.sh kit/hooks/*.sh scripts/*.sh .githooks/*; do
  bash -n "$f" || { echo "FAIL shell: $f"; fail=1; }
done
# Hook behavior (fail-closed): protected paths denied, ordinary allowed,
# malformed input denied. Needs jq; without it every case fails closed
# (exit 2), so the allow-case below would fail loudly rather than pass.
for pair in ".env:2" "src/index.js:0" "package-lock.json:2"; do
  fp="${pair%:*}"; want="${pair##*:}"; got=0
  printf '{"tool_input":{"file_path":"%s"}}' "$fp" | bash kit/hooks/protect-files.sh >/dev/null 2>&1 || got=$?
  [ "$got" -eq "$want" ] || { echo "FAIL hook: $fp exit=$got want=$want"; fail=1; }
done
got=0
printf 'not-json' | bash kit/hooks/protect-files.sh >/dev/null 2>&1 || got=$?
[ "$got" -eq 2 ] || { echo "FAIL hook: malformed input exit=$got want=2"; fail=1; }

# Builder gate (Stop hook): a builder may not finish until the repo's declared
# check passes, and a repo with no declared check is blocked, not allowed.
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/pass" "$tmp/fail" "$tmp/none"
printf '{"scripts":{"test":"exit 0"}}' > "$tmp/pass/package.json"
printf 'check:\n\t@false\n' > "$tmp/fail/Makefile"
printf '{"stop_hook_active":true}' > "$tmp/stop-active.json"
for c in "pass:0" "fail:2" "none:2"; do
  dir="${c%:*}"; want="${c##*:}"; got=0
  printf '{}' | bash kit/hooks/builder-gate.sh "$tmp/$dir" >/dev/null 2>&1 || got=$?
  [ "$got" -eq "$want" ] || { echo "FAIL gate: $dir exit=$got want=$want"; fail=1; }
done
got=0
bash kit/hooks/builder-gate.sh "$tmp/fail" < "$tmp/stop-active.json" >/dev/null 2>&1 || got=$?
[ "$got" -eq 0 ] || { echo "FAIL gate: stop_hook_active exit=$got want=0"; fail=1; }

# The gate's deadline is never optional, and both implementations are covered:
# GNU timeout (what ubuntu-latest has) and the portable watchdog (what macOS
# runs). BUILDER_GATE_FORCE_FALLBACK=1 pins the watchdog so CI cannot pass on
# the GNU branch alone.
mkdir -p "$tmp/hang" "$tmp/fanout"
printf 'check:\n\t@sleep 5\n' > "$tmp/hang/Makefile"
# The leader dies but does not forward the signal to its background children,
# so leader-only kills leave these behind. The sleep is unique per run so a
# process left by an interrupted earlier run can never be mistaken for this one.
FANOUT_MARK=$((600000 + RANDOM))
printf 'check:\n\t@sh -c "sleep %s & sleep %s"\n' "$FANOUT_MARK" "$FANOUT_MARK" \
  > "$tmp/fanout/Makefile"
for forced in 0 1; do
  [ "$forced" = 1 ] && impl=watchdog || impl=gnu
  got=0
  BUILDER_GATE_FORCE_FALLBACK="$forced" BUILDER_GATE_TIMEOUT=1 \
    bash kit/hooks/builder-gate.sh "$tmp/hang" </dev/null >/dev/null 2>&1 || got=$?
  [ "$got" -eq 2 ] || { echo "FAIL gate[$impl]: hanging check exit=$got want=2"; fail=1; }

  # The deadline stops the check's descendants, not just its leader.
  BUILDER_GATE_FORCE_FALLBACK="$forced" BUILDER_GATE_TIMEOUT=1 \
    bash kit/hooks/builder-gate.sh "$tmp/fanout" </dev/null >/dev/null 2>&1 || true
  sleep 1
  if pgrep -f "sleep $FANOUT_MARK" >/dev/null 2>&1; then
    echo "FAIL gate[$impl]: descendant survived the deadline"
    fail=1
    pkill -f "sleep $FANOUT_MARK" 2>/dev/null || true
  fi
done

# A bad deadline blocks instead of removing the bound.
got=0
BUILDER_GATE_TIMEOUT=10m bash kit/hooks/builder-gate.sh "$tmp/pass" </dev/null >/dev/null 2>&1 || got=$?
[ "$got" -eq 2 ] || { echo "FAIL gate: non-integer deadline exit=$got want=2"; fail=1; }

# ...and the wedge it could cause still clears on the retry.
got=0
BUILDER_GATE_TIMEOUT=10m bash kit/hooks/builder-gate.sh "$tmp/pass" < "$tmp/stop-active.json" >/dev/null 2>&1 || got=$?
[ "$got" -eq 0 ] || { echo "FAIL gate: non-integer deadline wedges the retry exit=$got want=0"; fail=1; }

# The explore station: a ticket without the template's sections is refused, the
# reply is judged before anything is written (every section filled, numbered
# criteria, agent exit 0, no Blocker), and the canonical spec path never points
# at an artifact the run did not write.
mkdir -p "$tmp/fx/factory/bin" "$tmp/fx/factory/prompts" "$tmp/fx/factory/specs" \
         "$tmp/fx/factory/runs" "$tmp/fx/factory/tickets"
cp factory/bin/explore.sh "$tmp/fx/factory/bin/"
cp factory/prompts/explore.md "$tmp/fx/factory/prompts/"
printf '# t\n\n## What hurts\n\nx\n' > "$tmp/fx/factory/tickets/bad.md"
printf '# t\n\n## What hurts\n\nx\n\n## Done when\n\none thing\n\n## Out of scope\n\nz\n' \
  > "$tmp/fx/factory/tickets/good.md"

cat > "$tmp/fx/complete.sh" <<'GT'
#!/bin/sh
cat <<'SPEC'
## Context
src/app.ts:12 drops the header on retry.
## Acceptance criteria
1. `npm test` passes and the header is present on retry.
2. A failed retry leaves the header untouched.
## Files to touch
src/app.ts — the retry path.
## Out of scope
The HTTP client.
## Risks
Retry loops; rollback is the revert of one commit.
SPEC
GT
cat > "$tmp/fx/headings-only.sh" <<'GT'
#!/bin/sh
printf '## Context\n## Acceptance criteria\n## Files to touch\n## Out of scope\n## Risks\n'
GT
cat > "$tmp/fx/empty-ac.sh" <<'GT'
#!/bin/sh
printf '## Context\nx\n## Acceptance criteria\n## Files to touch\ny\n## Out of scope\nz\n## Risks\nr\n'
GT
cat > "$tmp/fx/unnumbered.sh" <<'GT'
#!/bin/sh
printf '## Context\nx\n## Acceptance criteria\nit works\n## Files to touch\ny\n## Out of scope\nz\n## Risks\nr\n'
GT
cat > "$tmp/fx/numbered-elsewhere.sh" <<'GT'
#!/bin/sh
printf '## Context\nx\n## Acceptance criteria\nit works\n## Files to touch\ny\n## Out of scope\nz\n## Risks\n1. a retry loop\n'
GT
cat > "$tmp/fx/suffixed-heading.sh" <<'GT'
#!/bin/sh
printf '## Context\nx\n## Acceptance criteriaX\n1. it works\n## Files to touch\ny\n## Out of scope\nz\n## Risks\nr\n'
GT
cat > "$tmp/fx/blocked.sh" <<'GT'
#!/bin/sh
cat <<'SPEC'
## Context
x
## Acceptance criteria
1. x
## Files to touch
y
## Out of scope
z
## Risks
r
## Blocker
the repository has no such subsystem
SPEC
GT
cat > "$tmp/fx/crash.sh" <<'GT'
#!/bin/sh
cat <<'SPEC'
## Context
x
## Acceptance criteria
1. x
## Files to touch
y
## Out of scope
z
## Risks
r
SPEC
exit 3
GT
cat > "$tmp/fx/idle.sh" <<'GT'
#!/bin/sh
exit 0
GT
chmod +x "$tmp/fx"/*.sh

got=0
bash "$tmp/fx/factory/bin/explore.sh" "$tmp/fx/factory/tickets/bad.md" --dry-run >/dev/null 2>&1 || got=$?
[ "$got" -eq 1 ] || { echo "FAIL explore: shapeless ticket exit=$got want=1"; fail=1; }
got=0
out=$(bash "$tmp/fx/factory/bin/explore.sh" "$tmp/fx/factory/tickets/good.md" --dry-run) || got=$?
printf '%s\n' "$out" | grep -q '## Done when' \
  || { echo "FAIL explore: dry run does not carry the ticket"; fail=1; }

# Every rejection reason must leave the run at needs-human and keep the reply.
for c in "headings-only:no content" "empty-ac:Acceptance criteria" "unnumbered:numbered" \
         "numbered-elsewhere:numbered" "suffixed-heading:missing" "crash:agent exited" \
         "idle:missing"; do
  agent="${c%:*}"; want="${c##*:}"; got=0
  AGENT_CMD="bash $tmp/fx/$agent.sh" \
    bash "$tmp/fx/factory/bin/explore.sh" "$tmp/fx/factory/tickets/good.md" >/dev/null 2>&1 || got=$?
  [ "$got" -eq 1 ] || { echo "FAIL explore[$agent]: exit=$got want=1"; fail=1; }
  last=$(ls "$tmp/fx/factory/runs"/*.md | tail -1)
  grep -q "$want" "$last" || { echo "FAIL explore[$agent]: run record lacks '$want'"; fail=1; }
  grep -q 'spec:\*\* (none' "$last" \
    || { echo "FAIL explore[$agent]: rejected run names a spec it did not write"; fail=1; }
done

# A reply that names a Blocker is recorded as blocked, never as a handoff.
got=0
AGENT_CMD="bash $tmp/fx/blocked.sh" \
  bash "$tmp/fx/factory/bin/explore.sh" "$tmp/fx/factory/tickets/good.md" >/dev/null 2>&1 || got=$?
[ "$got" -eq 1 ] || { echo "FAIL explore: blocker exit=$got want=1"; fail=1; }
last=$(ls "$tmp/fx/factory/runs"/*.md | tail -1)
grep -q 'status:\*\* blocked' "$last" \
  || { echo "FAIL explore: blocker not recorded as blocked"; fail=1; }

# A complete reply is the only thing that becomes the canonical spec.
got=0
AGENT_CMD="bash $tmp/fx/complete.sh" \
  bash "$tmp/fx/factory/bin/explore.sh" "$tmp/fx/factory/tickets/good.md" >/dev/null 2>&1 || got=$?
[ "$got" -eq 0 ] || { echo "FAIL explore: complete reply exit=$got want=0"; fail=1; }
# -F, not a regex: a backtick is not a portable BRE escape (GNU grep documents
# "stray \" behaviour as unspecified), and this fixture must mean the same thing
# on ubuntu-latest as it does here.
grep -qF '1. `npm test`' "$tmp/fx/factory/specs/good.md" \
  || { echo "FAIL explore: spec content missing"; fail=1; }
last=$(ls "$tmp/fx/factory/runs"/*.md | tail -1)
grep -q 'spec:\*\* factory/specs/good.md' "$last" \
  || { echo "FAIL explore: spec-ready run does not name the spec it wrote"; fail=1; }

# A rejected run must not leave the canonical path pointing at the old spec.
got=0
AGENT_CMD="bash $tmp/fx/idle.sh" \
  bash "$tmp/fx/factory/bin/explore.sh" "$tmp/fx/factory/tickets/good.md" >/dev/null 2>&1 || got=$?
[ "$got" -eq 1 ] || { echo "FAIL explore: idle after spec exit=$got want=1"; fail=1; }
[ -f "$tmp/fx/factory/specs/good.md" ] \
  && { echo "FAIL explore: rejected run left the canonical spec in place"; fail=1; }
[ -f "$tmp/fx/factory/specs/good.md.previous" ] \
  || { echo "FAIL explore: previous spec not preserved"; fail=1; }

# Pre-push hook: the free CI stand-in must still be wired and runnable. It is
# exercised in dry-run only — running it here would recurse into `npm test`.
PRE_PUSH_DRY_RUN=1 bash .githooks/pre-push | grep -q 'would run the declared check' \
  || { echo "FAIL hooks: pre-push dry run"; fail=1; }
got=0
PRE_PUSH_DIR="$tmp/pass" bash .githooks/pre-push >/dev/null 2>&1 || got=$?
[ "$got" -eq 0 ] || { echo "FAIL hooks: pre-push passing check exit=$got want=0"; fail=1; }
got=0
PRE_PUSH_DIR="$tmp/none" bash .githooks/pre-push >/dev/null 2>&1 || got=$?
[ "$got" -eq 1 ] || { echo "FAIL hooks: pre-push no declared check exit=$got want=1"; fail=1; }
[ -x .githooks/pre-push ] || { echo "FAIL hooks: .githooks/pre-push is not executable (run scripts/install-hooks.sh)"; fail=1; }

# Throttle (factory.md §3): the unattended loop is capped and cannot be unbounded.
out=$(LOOP_DRY_RUN=1 bash kit/loop.sh 2>&1) || { echo "FAIL throttle: default run errored"; fail=1; }
printf '%s\n' "$out" | grep -q 'Max:    3 iterations' || { echo "FAIL throttle: default cap is not 3"; fail=1; }
LOOP_DRY_RUN=1 bash kit/loop.sh plan >/dev/null 2>&1 || { echo "FAIL throttle: plan mode errored"; fail=1; }
got=0
LOOP_DRY_RUN=1 bash kit/loop.sh 0 >/dev/null 2>&1 || got=$?
[ "$got" -eq 1 ] || { echo "FAIL throttle: unbounded run exit=$got want=1"; fail=1; }

# Detached HEAD: the loop pushes its branch each iteration, so it must refuse
# before running an agent rather than failing at the first push.
REPO_ROOT="$PWD"
# A hook exports GIT_DIR for the repo being pushed; without unsetting it this
# fixture would init and detach the outer repo instead of a throwaway one.
isolated_git() {
  env -u GIT_DIR -u GIT_WORK_TREE -u GIT_INDEX_FILE -u GIT_PREFIX -u GIT_COMMON_DIR \
      GIT_CEILING_DIRECTORIES="$tmp" "$@"
}
mkdir -p "$tmp/detached"
( cd "$tmp/detached" && isolated_git git init -q \
  && isolated_git git -c user.email=a@b -c user.name=t commit -q --allow-empty -m x \
  && isolated_git git checkout -q --detach )
got=0
( cd "$tmp/detached" && isolated_git bash "$REPO_ROOT/kit/loop.sh" >/dev/null 2>&1 ) || got=$?
[ "$got" -eq 1 ] || { echo "FAIL loop: detached HEAD exit=$got want=1"; fail=1; }
# --- Merge-time gate: factory/bin/land.sh -----------------------------------
# The only check that runs on the merge side: .githooks/pre-push:8 admits
# --no-verify, and a merge made in the GitHub UI runs no client hook at all.
# Each fixture drives a real git repo (bare origin + clone + refs/pull/7/head)
# with only `gh` stubbed, so a refusal has to come from the gate's own
# reasoning rather than from a faked API.
LAND="$REPO_ROOT/factory/bin/land.sh"
GATE="$tmp/land"
mkdir -p "$GATE"
land_git() { env -u GIT_DIR -u GIT_WORK_TREE -u GIT_INDEX_FILE -u GIT_PREFIX -u GIT_COMMON_DIR \
  GIT_CEILING_DIRECTORIES="$tmp" git -C "$GATE/pr" "$@"; }
land_commit() { land_git -c user.email=a@b -c user.name=t commit -q -m "$1"; }

cat > "$GATE/gh" <<'STUB'
#!/usr/bin/env bash
if [ "$1" = "pr" ] && [ "$2" = "view" ]; then
  printf '{"number":7,"state":"%s","isDraft":false,"headRefOid":"%s","headRefName":"feat","baseRefName":"master","mergeable":"MERGEABLE","mergeStateStatus":"%s","url":"https://example.invalid/7"}\n' \
    "${STUB_STATE:-OPEN}" "${STUB_SHA:?}" "${STUB_STATUS:-CLEAN}"
  exit 0
fi
if [ "$1" = "pr" ] && [ "$2" = "merge" ]; then
  printf '%s\n' "$*" >> "${STUB_MERGE_LOG:?}"
  exit 0
fi
if [ "$1" = "repo" ] && [ "$2" = "view" ]; then
  printf '%s\n' "${STUB_NWO:?}"
  exit 0
fi
# Branch protection: absent unless a fixture supplies it, which is the state of a
# private repo on this plan and the path the local run exists for.
if [ "$1" = "api" ]; then
  case "$2" in
    */branches/*/protection)
      [ -n "${STUB_PROTECTION:-}" ] || { echo "gh: HTTP 404: Branch not protected (not found)" >&2; exit 1; }
      printf '%s\n' "$STUB_PROTECTION"; exit 0 ;;
    */commits/*/check-runs*)
      if [ -n "${STUB_CHECKS:-}" ]; then printf '%s\n' "$STUB_CHECKS"
      else printf '{"total_count":0,"check_runs":[]}\n'; fi
      exit 0 ;;
    */actions/runs/*/jobs*)
      if [ -n "${STUB_JOBS_UNREADABLE:-}" ]; then echo "gh: HTTP 500" >&2; exit 1; fi
      if [ -n "${STUB_JOBS:-}" ]; then printf '%s\n' "$STUB_JOBS"
      else printf '{"total_count":1,"jobs":[{"name":"check-kit","conclusion":"failure","steps":[{"number":1}]}]}\n'; fi
      exit 0 ;;
  esac
fi
echo "stub gh: unsupported: $*" >&2
exit 1
STUB
chmod +x "$GATE/gh"

land() {
  ( cd "$GATE/pr" && STUB_SHA="$(land_git rev-parse HEAD)" \
      STUB_STATE="${LAND_STUB_STATE:-OPEN}" STUB_MERGE_LOG="$GATE/merge.log" \
      STUB_NWO="${STUB_NWO:-tazwarmahtab/fixture}" \
      STUB_PROTECTION="${STUB_PROTECTION:-}" STUB_CHECKS="${STUB_CHECKS:-}" \
      STUB_JOBS="${STUB_JOBS:-}" STUB_JOBS_UNREADABLE="${STUB_JOBS_UNREADABLE:-}" \
      LAND_GH="$GATE/gh" bash "$LAND" "$@" )
}

# A protected base branch declares required status checks and GitHub itself
# refuses a merge without them, so that run is the authority and the gate must
# read it instead of spending a local run. The canary in the fixture's check
# records which one happened.
PROTECTED='{"required_status_checks":{"contexts":["check-kit"],"strict":true},"enforce_admins":{"enabled":true}}'
# The live check-runs object carries no `steps` array; the steps live behind the
# details_url in the Actions jobs API. These fixtures emit exactly that shape, so
# a guard that reads the wrong endpoint fails here instead of passing.
server_checks() {  # <conclusion> [name] [sha]
  printf '{"total_count":1,"check_runs":[{"name":"%s","status":"completed","conclusion":"%s","head_sha":"%s","details_url":"https://github.com/tazwarmahtab/fixture/actions/runs/4242/job/7"}]}' \
    "${2:-check-kit}" "$1" "${3:-$(land_git rev-parse HEAD)}"
}
server_jobs_ran() {  # 1 = the job executed steps, 0 = it never ran one
  if [ "${1:-1}" = "0" ]; then
    printf '{"total_count":1,"jobs":[{"name":"check-kit","conclusion":"failure","steps":[]}]}'
  else
    printf '{"total_count":1,"jobs":[{"name":"check-kit","conclusion":"failure","steps":[{"number":1,"name":"Run declared checks","status":"completed","conclusion":"failure"}]}]}'
  fi
}

land_refuses() {  # <fixture> <reason fragment> [land args...]
  local name=$1 want=$2 out
  shift 2
  out=$(land "$@" 2>&1) && { echo "FAIL land[$name]: exited 0, a refusal was expected"; fail=1; return; }
  case "$out" in
    *"REFUSED:"*"$want"*)
      if [ "${CHECK_KIT_VERBOSE:-0}" = 1 ]; then
        printf 'land[%s] -> %s\n' "$name" "$(printf '%s' "$out" | grep REFUSED | tail -n 1)"
      fi ;;
    *) echo "FAIL land[$name]: refusal did not name '$want': $(printf '%s' "$out" | tail -n 1)"; fail=1 ;;
  esac
}

land_record() {  # the record block land.sh reads for a green attestation
  printf 'run\n\n```run-record\nhead: %s\ncheck: %s\nresult: PASS\n```\n' "$1" "${2:-npm test}" \
    > "$GATE/pr/factory/runs/implement.md"
}

isolated_git git init -q --bare "$GATE/origin.git"
isolated_git git clone -q "$GATE/origin.git" "$GATE/pr" 2>/dev/null
# The declared check reads files at the head sha, so a fixture can make it red or
# make it move the base *without* touching the check definition. A fixture that
# rewrote package.json would be refused by the definition guard before reaching
# the behaviour it exists to test.
# The canary proves which authority ran the check: a local run creates it, and a
# run that read a hosted conclusion must leave it absent.
LAND_PKG=$(printf '{"name":"land-fixture","scripts":{"test":"sh -c %s"}}' \
  "'touch $GATE/local-ran; test ! -f RED || exit 1; if [ -f MOVE ]; then git -c user.email=a@b -c user.name=t -C $GATE/pr commit -q --allow-empty -m move && git -C $GATE/pr push -q origin HEAD:refs/heads/master; fi; exit 0'")
printf '%s\n' "$LAND_PKG" > "$GATE/pr/package.json"
mkdir -p "$GATE/pr/factory/runs" "$GATE/pr/.github/workflows"
printf 'jobs:\n  check-kit:\n    runs-on: ubuntu-latest\n    steps:\n      - run: npm test\n' \
  > "$GATE/pr/.github/workflows/check-kit.yml"
: > "$GATE/pr/factory/runs/.gitkeep"
land_git add -A && land_commit base
land_git push -q origin HEAD:refs/heads/master
land_git checkout -q -b feat
printf 'module.exports = 1\n' > "$GATE/pr/src.js"
land_git add -A && land_commit code
land_git push -q origin HEAD:refs/pull/7/head

# No run record at all: the check can be green and the gate still refuses.
land_refuses missing-record "no green run record" 7 --dry-run

# The same tree, with the check hosted and required by the base branch: the run
# at the head sha is the attestation, so no factory/runs record is needed. The
# published layout keeps no live records and its check refuses to let a PR add
# one, so demanding both would make that tree unlandable.
rm -f "$GATE/local-ran"
out=$(STUB_PROTECTION="$PROTECTED" STUB_CHECKS="$(server_checks success)" land 7 --dry-run 2>&1) \
  || { echo "FAIL land[server-no-record]: a hosted green check with no record was refused: $(printf '%s' "$out" | tail -n 1)"; fail=1; }
[ ! -f "$GATE/local-ran" ] \
  || { echo "FAIL land[server-no-record]: re-ran the check locally under a hosted authority"; fail=1; }

# A record for an older tree, with code changed since: not an attestation for
# this head, and the diff outside factory/runs/ is what disqualifies it.
land_record "$(land_git rev-parse HEAD)"
printf 'module.exports = 2\n' > "$GATE/pr/src.js"
land_git add -A && land_commit "record for the older tree, plus a code change"
land_git push -q origin HEAD:refs/pull/7/head
land_refuses stale-record "no green run record" 7 --dry-run

# A green record for a different command is not an attestation of the declared
# check, even when the tree has not changed since.
land_record "$(land_git rev-parse HEAD)" "npm run lint"
land_git add -A && land_commit "record attesting a different check"
land_git push -q origin HEAD:refs/pull/7/head
land_refuses wrong-check "no green run record" 7 --dry-run

# A record for the parent, head differing only under factory/runs/: the form an
# implement run actually produces, because a record cannot name the sha that
# contains it. This is the landable state.
land_record "$(land_git rev-parse HEAD)"
land_git add -A && land_commit "green record for the code commit"
land_git push -q origin HEAD:refs/pull/7/head
CLEAN_HEAD=$(land_git rev-parse HEAD)

out=$(land 7 --dry-run 2>&1) || { echo "FAIL land[dry-run-merge]: dry run refused a green record"; fail=1; }
printf '%s\n' "$out" | grep -q -- "--match-head-commit $CLEAN_HEAD --merge" \
  || { echo "FAIL land[dry-run-merge]: dry run did not print the pinned merge command"; fail=1; }
[ ! -s "$GATE/merge.log" ] || { echo "FAIL land[dry-run-merge]: dry run executed gh pr merge"; fail=1; }

# --- Who ran the check: the hosted run, when the base requires one ----------

# No protection is the private repo's state: the local run must still happen.
rm -f "$GATE/local-ran"
land 7 --dry-run >/dev/null 2>&1 \
  || { echo "FAIL land[no-protection]: an unprotected landable PR was refused"; fail=1; }
[ -f "$GATE/local-ran" ] \
  || { echo "FAIL land[no-protection]: no protection and no local run either"; fail=1; }

rm -f "$GATE/local-ran"
out=$(STUB_PROTECTION="$PROTECTED" STUB_CHECKS="$(server_checks success)" land 7 --dry-run 2>&1) \
  || { echo "FAIL land[server-green]: refused a green hosted check: $(printf '%s' "$out" | tail -n 1)"; fail=1; }
printf '%s\n' "$out" | grep -q -- "--match-head-commit $CLEAN_HEAD --merge" \
  || { echo "FAIL land[server-green]: no pinned merge command from the hosted check"; fail=1; }
[ ! -f "$GATE/local-ran" ] \
  || { echo "FAIL land[server-green]: re-ran the check locally instead of reading the hosted run"; fail=1; }

# It ran and it failed: refusal, and no local run may stand in for that verdict.
STUB_PROTECTION="$PROTECTED" STUB_CHECKS="$(server_checks failure)" STUB_JOBS="$(server_jobs_ran 1)" \
  land_refuses server-red "after running" 7 --dry-run

# Same conclusion, but the job never executed a step (a billing lock, a run
# cancelled before a runner picked it up): that is silence, not a verdict, so the
# local run attests and says why.
rm -f "$GATE/local-ran"
out=$(STUB_PROTECTION="$PROTECTED" STUB_CHECKS="$(server_checks failure)" STUB_JOBS="$(server_jobs_ran 0)" \
  land 7 --dry-run 2>&1) \
  || { echo "FAIL land[server-never-started]: refused a run that never started: $(printf '%s' "$out" | tail -n 1)"; fail=1; }
[ -f "$GATE/local-ran" ] \
  || { echo "FAIL land[server-never-started]: no local attestation after an unstarted hosted run"; fail=1; }
printf '%s\n' "$out" | grep -q 'never started' \
  || { echo "FAIL land[server-never-started]: the fallback did not name the unstarted job"; fail=1; }

# A failure this gate cannot investigate is not an invitation to run the check
# locally and merge: refuse rather than guess.
STUB_PROTECTION="$PROTECTED" STUB_CHECKS="$(server_checks failure)" STUB_JOBS_UNREADABLE=1 \
  land_refuses server-red-unknown "cannot tell whether it ran" 7 --dry-run

# A run that exists but belongs to another sha is not this sha's run: the gate
# must fall back to the local run rather than read it as green.
ZERO_SHA=0000000000000000000000000000000000000000
rm -f "$GATE/local-ran"
out=$(STUB_PROTECTION="$PROTECTED" STUB_CHECKS="$(server_checks success check-kit "$ZERO_SHA")" \
  land 7 --dry-run 2>&1) \
  || { echo "FAIL land[server-stale-sha]: refused instead of falling back: $(printf '%s' "$out" | tail -n 1)"; fail=1; }
printf '%s\n' "$out" | grep -q 'cannot attest' \
  || { echo "FAIL land[server-stale-sha]: a run for another sha was not named as unavailable"; fail=1; }
[ -f "$GATE/local-ran" ] \
  || { echo "FAIL land[server-stale-sha]: read another sha's run as this one's"; fail=1; }

# No run at all for the required check: unavailable, so the local run attests.
rm -f "$GATE/local-ran"
out=$(STUB_PROTECTION="$PROTECTED" STUB_CHECKS='{"total_count":0,"check_runs":[]}' \
  land 7 --dry-run 2>&1) \
  || { echo "FAIL land[server-no-run]: refused instead of falling back: $(printf '%s' "$out" | tail -n 1)"; fail=1; }
[ -f "$GATE/local-ran" ] \
  || { echo "FAIL land[server-no-run]: no hosted run, and no local run either"; fail=1; }
printf '%s\n' "$out" | grep -q 'no run for' \
  || { echo "FAIL land[server-no-run]: the fallback did not name the missing run"; fail=1; }

# Protection that requires some *other* job: its green run says nothing about
# `npm test`, so the gate must refuse rather than merge behind the declared check.
LINT_ONLY='{"required_status_checks":{"contexts":["lint"],"strict":true},"enforce_admins":{"enabled":true}}'
STUB_PROTECTION="$LINT_ONLY" STUB_CHECKS="$(server_checks success lint)" \
  land_refuses server-wrong-context "not among the required status checks" 7 --dry-run

rm -f "$GATE/local-ran"
land 7 >/dev/null 2>&1 || { echo "FAIL land[merge-command]: a landable PR was refused"; fail=1; }
grep -q -- "pr merge 7 --match-head-commit $CLEAN_HEAD --merge" "$GATE/merge.log" 2>/dev/null \
  || { echo "FAIL land[merge-command]: the merge was not pinned to the checked sha"; fail=1; }
grep -qE -- '--delete-branch|--auto' "$GATE/merge.log" 2>/dev/null \
  && { echo "FAIL land[merge-command]: the merge used --delete-branch or --auto"; fail=1; }
[ -f "$GATE/pr/factory/runs/land-pr7-$(printf '%s' "$CLEAN_HEAD" | cut -c1-8).md" ] \
  || { echo "FAIL land[merge-command]: the gate did not record its own run"; fail=1; }

# Running twice must not merge twice.
LAND_STUB_STATE=MERGED land 7 >/dev/null 2>&1 \
  || { echo "FAIL land[idempotent]: a second run on the merged PR did not exit 0"; fail=1; }
[ "$(grep -c 'pr merge 7' "$GATE/merge.log")" -eq 1 ] \
  || { echo "FAIL land[idempotent]: the second run merged again"; fail=1; }

# Red declared check at an otherwise landable sha.
: > "$GATE/pr/RED"
land_git add -A && land_commit "red declared check, same definition"
land_git push -q origin HEAD:refs/pull/7/head
land_refuses red-check "red at" 7 --dry-run

# A PR that rewrites the check it is judged by: same tree, no-op script. The gate
# must refuse rather than attest a check the change handed it.
printf '{"name":"land-fixture","scripts":{"test":"true"}}\n' > "$GATE/pr/package.json"
land_git add -A && land_commit "check rewritten to a no-op"
land_git push -q origin HEAD:refs/pull/7/head
land_refuses check-changed "check definition changed" 7 --dry-run

# npm runs `pretest` before `test`, so a hook that neuters the check is the same
# attack one layer down: the `test` value here is byte-identical to the base's
# and only the hook is new.
printf '%s\n' "$LAND_PKG" | python3 -c 'import json,sys; d=json.load(sys.stdin); d["scripts"]["pretest"]="printf \"exit 0\\n\" > scripts/check-kit.sh"; print(json.dumps(d))' \
  > "$GATE/pr/package.json"
land_git add -A && land_commit "pretest hook that rewrites the check"
land_git push -q origin HEAD:refs/pull/7/head
land_refuses pretest-changed "check definition changed" 7 --dry-run

# Back to the base definition first, so the next fixture proves the shadowing
# vector on its own rather than the pretest change above it.
rm -f "$GATE/pr/RED"
printf '%s\n' "$LAND_PKG" > "$GATE/pr/package.json"
land_git add -A && land_commit "definition restored, before the shadow fixture"

# The hosted workflow is what a hosted run executes, so replacing its steps
# while leaving package.json alone is the same attack one layer out: the gate
# would read a green conclusion produced by a job the PR had just neutered.
printf 'jobs:\n  check-kit:\n    runs-on: ubuntu-latest\n    steps:\n      - run: "true"\n' \
  > "$GATE/pr/.github/workflows/check-kit.yml"
land_git add -A && land_commit "workflow replaced with a no-op"
land_git push -q origin HEAD:refs/pull/7/head
land_refuses workflow-changed "check definition changed" 7 --dry-run
printf 'jobs:\n  check-kit:\n    runs-on: ubuntu-latest\n    steps:\n      - run: npm test\n' \
  > "$GATE/pr/.github/workflows/check-kit.yml"
land_git add -A && land_commit "workflow restored"

# npm puts node_modules/.bin on the PATH of every script it runs, so a committed
# binary there shadows the command the check calls -- nothing in package.json
# changes. node_modules/ is part of the fingerprint for that reason.
mkdir -p "$GATE/pr/node_modules/.bin"
printf '#!/bin/sh\nexit 0\n' > "$GATE/pr/node_modules/.bin/sh"
chmod +x "$GATE/pr/node_modules/.bin/sh"
# -f: a global gitignore on this machine commonly excludes node_modules, and the
# fixture needs it tracked, which is exactly what the attack does.
land_git add -f node_modules/.bin/sh && land_commit "a shadowing binary on npm's PATH"
land_git push -q origin HEAD:refs/pull/7/head
land_refuses shadowed-bin "check definition changed" 7 --dry-run
rm -rf "$GATE/pr/node_modules"
land_git add -A && land_commit "shadow removed"

land_git push -q origin HEAD:refs/pull/7/head

# The base can move while the check runs. This fixture's declared check pushes a
# new master commit, so the ancestry check before the check passes and the
# revalidation after it has to catch the move.
: > "$GATE/pr/MOVE"
land_git add -A && land_commit "a check that moves its own base"
land_git push -q origin HEAD:refs/pull/7/head
land_refuses base-moved "advanced from" 7 --dry-run

# Head that does not contain the base tip: merging would combine checked code
# with base commits the check never saw.
land_git push -q origin HEAD:refs/pull/7/head
land_git fetch -q origin
land_git checkout -q -B master origin/master
printf 'base moved\n' > "$GATE/pr/base.txt"
land_git add -A && land_commit "base moves on"
land_git push -q origin HEAD:refs/heads/master
land_git checkout -q feat
land_refuses behind-base "does not contain origin/master" 7 --dry-run

# --- The published tree vs the working copy ---------------------------------
# One check, two layouts. The working copy carries the export script, so the
# export is exercised here: it must stage a clean tree, and it must refuse one
# that carries a private name. The published tree carries the result, so what is
# asserted there is its shape -- no live record beside the templates. The scan
# for private names runs in the export, because the list of those names is
# itself private and must not be shipped to the tree it protects.
if [ -f scripts/export-public.sh ]; then
  mkdir -p "$tmp/exp"
  # A copy of this tree without .git, so the export reads a working copy rather
  # than the checkout the check is running in.
  stage_copy() {
    mkdir -p "$1"
    tar -cf - --exclude=./.git . 2>/dev/null | ( cd "$1" && tar -xf - )
  }

  stage_copy "$tmp/exp/clean"
  got=0
  EXPORT_SKIP_TEST=1 bash "$tmp/exp/clean/scripts/export-public.sh" --out "$tmp/exp/out" \
    > "$tmp/exp/clean.log" 2>&1 || got=$?
  [ "$got" -eq 0 ] \
    || { echo "FAIL export[clean]: a clean working copy was refused:"; tail -n 6 "$tmp/exp/clean.log"; fail=1; }
  for want in README.md LICENSE LICENSE-CONTENT PLAYBOOK.md kit/CLAUDE.md factory/bin/land.sh \
              factory/prompts/explore.md scripts/check-kit.sh .github/workflows/check-kit.yml; do
    [ -e "$tmp/exp/out/$want" ] || { echo "FAIL export[clean]: $want is missing from the staged tree"; fail=1; }
  done
  live=$(ls "$tmp/exp/out"/factory/tickets/*.md "$tmp/exp/out"/factory/specs/*.md \
            "$tmp/exp/out"/factory/runs/*.md 2>/dev/null | grep -vE '/(TEMPLATE|README)\.md$' || true)
  [ -z "$live" ] || { echo "FAIL export[clean]: live records were staged: $(printf '%s' "$live" | tr '\n' ' ')"; fail=1; }

  # --out is a recursive write, so the checkout it exports from is not an
  # acceptable target: the guard has to refuse before anything is emptied.
  got=0
  EXPORT_SKIP_TEST=1 bash scripts/export-public.sh --out "$PWD" \
    > "$tmp/exp/out-guard.log" 2>&1 || got=$?
  [ "$got" -ne 0 ] || { echo "FAIL export[out-guard]: --out accepted the checkout itself"; fail=1; }
  { [ -f package.json ] && [ -f scripts/export-public.sh ]; } \
    || { echo "FAIL export[out-guard]: the working copy was emptied"; fail=1; }

  # The published tree must pass its own check *inside a git checkout*, which is
  # what a clone and the CI workspace are. Without this, a rule that rejects
  # .git is invisible here: the staged tree is checked before it is a repo.
  # Under the pre-push hook git exports GIT_DIR for the repo being pushed, and a
  # bare `git init` then retargets *this* checkout instead of the fixture (the
  # 2026-12-23 incident: it set core.bare=true on the real repo). The unsets are
  # the rule; the assertion after is how the next regression of this shape is
  # caught rather than lived with.
  ( cd "$tmp/exp/out" && env -u GIT_DIR -u GIT_WORK_TREE -u GIT_INDEX_FILE \
      -u GIT_PREFIX -u GIT_COMMON_DIR git init -q ) 2>/dev/null || true
  git rev-parse --is-inside-work-tree >/dev/null 2>&1 \
    || { echo "FAIL fixture: this checkout is no longer a git work tree"; fail=1; }
  got=0
  ( cd "$tmp/exp/out" && bash scripts/check-kit.sh ) > "$tmp/exp/published.log" 2>&1 || got=$?
  [ "$got" -eq 0 ] \
    || { echo "FAIL export[published-check]: the published layout fails its own check in a checkout:"; grep '^FAIL' "$tmp/exp/published.log" | head -n 3; fail=1; }
  rm -rf "$tmp/exp/out/.git"

  # A private name anywhere in the tree stops the export before it stages. The
  # probe is assembled from parts because this file is published too: the test
  # data must not be the token the export refuses.
  stage_copy "$tmp/exp/leak"
  probe=$(printf '%s%s' 'net' 'so')
  printf 'client: %s review\n' "$probe" >> "$tmp/exp/leak/PLAYBOOK.md"
  got=0
  EXPORT_SKIP_TEST=1 bash "$tmp/exp/leak/scripts/export-public.sh" --out "$tmp/exp/leak-out" \
    > "$tmp/exp/leak.log" 2>&1 || got=$?
  [ "$got" -ne 0 ] || { echo "FAIL export[leak]: a tree carrying a private name was published"; fail=1; }
  grep -q 'LEAK' "$tmp/exp/leak.log" || { echo "FAIL export[leak]: the refusal did not name the leak"; fail=1; }
else
  # A published tree has a fixed shape, so its guard is an allowlist: anything
  # outside the method is a leak by definition, whatever it happens to contain.
  allowed_root=" .githooks .github LICENSE LICENSE-CONTENT PLAYBOOK.md README.md coding.md factory factory.md kit package.json scripts "
  # .git is not a leak: every clone and every actions/checkout workspace has one,
  # and failing a tree for containing its own repository would make this check
  # permanently red exactly where it is supposed to protect.
  for entry in $(ls -A | grep -vx '.git'); do
    case "$allowed_root" in *" $entry "*) ;; *) echo "FAIL public: $entry is not part of the published method"; fail=1 ;; esac
  done
  allowed_factory=" README.md bin prompts runs specs tickets "
  for entry in factory/*; do
    case "$allowed_factory" in *" ${entry#factory/} "*) ;; *) echo "FAIL public: $entry is not part of the published method"; fail=1 ;; esac
  done
  for dir in factory/tickets factory/specs factory/runs; do
    extra=$(ls "$dir" 2>/dev/null | grep -vE '^(TEMPLATE\.md|\.gitkeep)$' || true)
    [ -z "$extra" ] || { echo "FAIL public: $dir carries more than its template: $extra"; fail=1; }
  done
  [ -f README.md ] || { echo "FAIL public: no README.md in the published tree"; fail=1; }
  # The export's content scanner is not in this tree, so the credential half of
  # the boundary is asserted here too. These patterns do not match themselves.
  if grep -rInE 'gh[pousr]_[A-Za-z0-9]{10,}|github_pat_[A-Za-z0-9]{10,}|sk-[A-Za-z0-9]{20,}|AKIA[0-9A-Z]{16}|-----BEGIN [A-Z ]*PRIVATE KEY' \
       --exclude-dir=.git . >/dev/null 2>&1; then
    echo "FAIL public: a credential-looking string is in the published tree:"; \
      grep -rInE 'gh[pousr]_[A-Za-z0-9]{10,}|github_pat_[A-Za-z0-9]{10,}|sk-[A-Za-z0-9]{20,}|AKIA[0-9A-Z]{16}|-----BEGIN [A-Z ]*PRIVATE KEY' \
        --exclude-dir=.git . | head -n 3
    fail=1
  fi
fi

python3 - <<'PY' || fail=1
import json, glob, sys
try:
    import yaml
except ImportError:
    yaml = None
bad = 0
for f in sorted(glob.glob("kit/**/*.json", recursive=True)):
    try: json.load(open(f))
    except Exception as e: print(f"FAIL json: {f}: {e}"); bad = 1
if yaml:
    for f in sorted(glob.glob("kit/**/*.yml", recursive=True)):
        try: yaml.safe_load(open(f))
        except Exception as e: print(f"FAIL yaml: {f}: {e}"); bad = 1
else:
    print("WARN yaml module missing, yaml files unchecked")
sys.exit(bad)
PY
[ "$fail" -eq 0 ] && echo "check-kit: PASS (shell + hook behavior + json + yaml parse)" || { echo "check-kit: FAIL"; exit 1; }
