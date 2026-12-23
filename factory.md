# Factory — this organization's line

The slot list, the task chain, and the triggers, for the factory described in
`PLAYBOOK.md`. Every ticket runs the same line, and no agent grades its own
work. Target repos get their own copy of this file with their own slots filled.

Status as of 2026-12-23: **not running.** The chain exists as commands and
hooks; no station has executed against a real ticket. See "What must be set up".

## 1. Slots — where the factory's parts live

| Slot | Chosen | Why | State |
|---|---|---|---|
| Ticket tracker | GitHub Issues on the target repo | Same host as the code, no second login | ready |
| Ticket source | label `ready-for-agent` | The gate from `kit/skills/to-spec` output to work | ready |
| Git host | GitHub (`tazwarmahtab/*`) | PRs, reviews, and merge all live here | ready |
| Orchestrator | Capy threads on this machine | A thread per ticket, not a daemon | ready (device) |
| Runner | This Mac: `claude -p` in git worktrees (runner of record, `PLAYBOOK.md` §6) | The Free plan runs locally; cloud machines need a paid plan | ready (device) |
| Declared check | `.githooks/pre-push` → `npm test` | The free stand-in for CI; Actions is off for this private repo | ready |
| Review | Capy review on every PR (100 free credits/month) | A different model than the author reads the diff | ready |
| Logs | `factory/runs/` per run record | Survives runner disposal | ready |

**Buy the services, build the tasks.** Nothing here runs its own tracker,
git server, or scheduler. Two services are unavailable in this account without
payment, and both have a local substitute rather than a workaround: GitHub
Actions dies at startup for private repos here (public repos run fine — see
PLAYBOOK §7), so the declared check moved to a pre-push hook; and cloud
machines need a paid plan, so every run happens on this Mac.

**What that costs:** the line only advances while the Mac is awake and paired.
There is no cron and no event that survives a sleeping laptop. That is the
trade for zero cost; a $20 Lite plan removes it.

## 2. Tasks — the chain

Each task is defined once and run many times. A run never waits for a human:
it ends, and a change to the ticket or PR starts the next run.

| Task | Trigger | What one run does | What it triggers next |
|---|---|---|---|
| **explore** | ticket gains `ready-for-agent` | `factory/bin/explore.sh <ticket>`: reads the ticket and the code with read-only tools, and the runner writes the agent's reply to `factory/specs/<ticket>.md` only after it passes the section check; never pushes code | implement, on `spec-ready` |
| **implement** | ticket has a spec and label `spec-ready` | one worktree per agent, implements to the spec, runs the declared check, opens a **draft** PR, writes `factory/runs/<ticket>-<n>.md` | review, on the draft PR |
| **review** | PR opened or updated | reads the diff cold in a fresh checkout, posts findings by severity, never edits code | rework, if any finding is blocking |
| **rework** | review posts a blocking finding | fixes only what review named, re-runs the declared check, updates the same PR | review, on the new push |
| **approve** | review has zero blocking findings **and** a human has approved | merges, or escalates to `needs-human` | done |

Human review is a station, not a stage: nothing merges without it (see §4).

## 3. Triggers — added one at a time, throttled

| Trigger | Throttle | State |
|---|---|---|
| Human adds `ready-for-agent` | none; a human did it | ready |
| `git push` → declared check | none; the check is fast and deterministic | ready, via `.githooks/pre-push` |
| PR opened from a Capy thread → Capy review | automatic on every PR; read-only | ready |
| Review finding → rework | cap 3 rework cycles per PR, then `needs-human` | ready, dispatched by hand |
| Bug report → explore | one in ten, never automatically | off |
| Clock → explore backlog | once a day, only while the Mac is awake | off |

No trigger depends on GitHub Actions. All of them require the Mac to be awake,
because the runner is the laptop (see the slot table).

Cap every loop at 3 tries before a human: `kit/loop.sh` defaults to 3
iterations for this reason and refuses an unbounded run.

## 4. Brakes — wired before the first trigger

1. **Automated checks.** Two layers, both free: `.githooks/pre-push` runs the
   declared check before anything leaves the machine (install once with
   `bash scripts/install-hooks.sh`), and `kit/hooks/builder-gate.sh` (Stop hook)
   blocks an agent from finishing while the check is red. No declared check
   means blocked, not allowed.
2. **Automated review.** Capy review runs on every PR opened from a thread,
   with a different model than the one that wrote the code. `kit/workflows/`
   (Claude and Codex Actions) stay in the kit for public target repos, where
   Actions does run.
3. **Human review.** Every PR. The rule from the setup prompt — *never merge,
   open the throttle only after the brakes earn trust* — is the current
   setting, not a temporary one. Auto-merge of low-risk PRs is the end state
   in PLAYBOOK §6, reachable only after the triggers above run green for a
   sustained period.

## 5. State — where memory lives

Runners are disposable, so nothing that matters lives on one.

| Path | Holds | Written by |
|---|---|---|
| `factory/tickets/` | the ledger of tickets under work, one file per ticket | explore, and the human who triages |
| `factory/specs/` | work orders | explore |
| `factory/runs/` | one record per run: trigger, checks, output tail, next trigger | the task that ran |
| `factory/kaizen.md` | fixes to the line itself | whoever fixes a recurring defect |

The merge queue is deliberately not an LLM: a ticket merges when its checks
and review agree, and the decision is recorded in the run file. Anything that
needs judgement escalates to `needs-human` and stops.

## 6. What must be set up (owner)

- **Nothing, for the free path.** Hooks install with
  `bash scripts/install-hooks.sh`; Capy review is already on for this repo.
- **Optional, if you want hosted CI back:** publish the method (Actions and
  branch protection are free and unlimited for public repos; the same account's
  public `agentic-harness` ran five jobs today, while a private repo fails at
  startup in 0 s). Do not publish a repo that also holds client records —
  export the method to its own repo, as this one does.
- **Optional, cloud runners:** any paid plan starts cloud machines and removes
  the "Mac must be awake" limit. Lite is $20/month; the $1 first-week intro
  exists but still requires a card.
- **A dry run on one real ticket** — the first task from the setup prompt
  (layer 7). The explore station runs today:
  `factory/bin/explore.sh factory/tickets/<slug>.md --dry-run` prints the exact
  prompt without spending tokens, and dropping `--dry-run` writes the spec and
  the run record. A reply missing any of the five sections, or carrying a
  Blocker, is kept as `specs/<slug>.md.rejected` and recorded as
  `needs-human`/`blocked` instead. Nothing above is proven until one real ticket runs it.
