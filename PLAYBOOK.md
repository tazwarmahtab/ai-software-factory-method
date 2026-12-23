# AI Software Factory — Playbook (SOP)

The complete end-to-end workflow: from first agent session to an autonomous
factory that turns labelled tickets into verified, merged PRs. This file is
the index. The course text is `coding.md` (S1–S10); every ready file it
embeds is extracted under `kit/`; the pipeline commands are in
`kit/pipeline-commands/`. Live site: https://ai-software-factory.fullist.dev

**Order of trust** (invest in this order, per S1): ① the code itself —
API design, architecture ② deterministic checks — lint, types, tests
③ verification — runtime/formal ④ prose last — rules, skills, AGENTS.md.
Prose never substitutes for a check that can fail.

## 1. The pipeline, end to end

| Stage | Course | Command / skill (real name) | Input → Output | Evidence gate (must exist to proceed) |
|---|---|---|---|---|
| 0. Bootstrap | S1–S2 | `setup.sh` (site) or copy `kit/`; superpowers `using-superpowers` | Empty folder → agent configured | Agent answers, settings deny-lists secrets (S2) |
| 1. Context | S3 | `kit/commands/research_codebase.md` (`/research_codebase`) | Repo → research doc in `thoughts/shared/research/` | Doc cites files/lines, not impressions |
| 2. Spec | S4 | `/spec` (gstack-spec) or `kit/skills/to-spec/SKILL.md` (`/to-spec`) | Conversation → spec issue labelled `ready-for-agent` | Quantified acceptance criteria, file table, out-of-scope |
| 3. Plan + tasks | S4 | `kit/commands/create_plan.md` (`/create_plan`) | Spec → implementation plan | Plan reviewed before code (hard gate) |
| 4. Build | S5, S9 | `/tasks-build` (`kit/pipeline-commands/tasks-build.md`) + `kit/commands/implement_plan.md` (`/implement_plan`); parallel: `claude -w`, `/batch`, worktrees | Ticket → smallest verified change, committed | Tests/typecheck output attached per ticket |
| 5. Feedback loop | S6 | `/goal`, `/verify` (gstack-verify), `kit/skills/principle-prove-it-works/SKILL.md`, Playwright MCP (`kit/mcp-playwright.json`) | Change → proof | Command output / screenshot / video on the PR |
| 6. CI loop | S6, S8 | `/loop-on-ci` (`kit/pipeline-commands/loop-on-ci.md`) | Red checks → green | Full declared check set green at this tree; fixes in code, never in tests |
| 7. Review + ship | S8, S10 | `/review-and-ship` (`kit/pipeline-commands/review-and-ship.md`) → gstack `review` + `ship`; `/code-review`; GH workflows `kit/workflows/*.yml` | Diff → merged PR | Independent review findings addressed; verification-before-completion evidence attached; rollback named |
| 8. Harden | S7–S8 | Skills/hooks/MCP (S7): `kit/hooks/protect-files.sh`, `kit/skills/release/SKILL.md`; safety (S8): deny rules, `/rewind`, surgical changes | Repeated mistake → lint rule / test / hook | Mistake cannot recur silently (deterministic, not prose) |
| 9. Factory | S10 | `claude -p` in worktrees (`factory.md` §1); Sandcastle (`kit/sandcastle/main.mts`) optional and unproven; BMAD alternative; `/retro`, `/improve-codebase-architecture` | Labelled tickets → auto-merged low-risk PRs | `feature_list.json` agents may only flip `passes`; WIP capped when review backs up |

**Alias map** (names you may type → what actually runs):
`/using-superpowers` = superpowers plugin skill · `/spec` = gstack-spec ·
`/tasks-build` = `kit/pipeline-commands/tasks-build.md` (authored 2026-12-09,
installed to `~/.config/opencode/command/`) · `/loop-on-ci` = same dir ·
`/review-and-ship` = same dir, wrapping gstack review+ship ·
`/verification-before-completion` = superpowers plugin skill (final gate, §3).

## 2. Kit map — every ready file, extracted verbatim from `coding.md`

Install rule (from `setup.sh`): never overwrite; if a name is taken, the new
file lands beside it as `*.course.*` for manual merge. `kit/` here has 33 files.

| Kit path | Installs to | From |
|---|---|---|
| `coding.md` (project root) | repo root | S1–S10 course |
| `CLAUDE.md` | `CLAUDE.md` | S3 template (350 B, = site `kit/CLAUDE.md`) |
| `AGENTS.md` | `AGENTS.md` | S3 skeleton |
| `claude-fragments/karpathy-claude.md` | merge into `CLAUDE.md`/`AGENTS.md` | S3, 4 rules |
| `claude-fragments/goal-driven-execution.md` | merge | S5 §4 alone |
| `claude-fragments/kent-beck-tdd.md` | merge | S6 TDD rules |
| `claude-fragments/surgical-changes.md` | merge | S8 |
| `rules/api.md` | `.claude/rules/api.md` | S3 |
| `settings.json` | `.claude/settings.json` | S2/S6/S7 merged baseline (site kit, 499 B) |
| `settings-allow-deny.json` | merge into settings | S2 |
| `settings-stop-hook.json` | merge into settings | S6 prove-it hook (calls `hooks/builder-gate.sh`) |
| `settings-format-on-edit.json` | merge into settings | S6 |
| `settings-protect-files.json` | merge into settings | S7 |
| `hooks/protect-files.sh` | `.claude/hooks/` (+x, needs `jq`) | S7 (MD5 = site) |
| `hooks/builder-gate.sh` | `.claude/hooks/` (+x, needs `jq`) | authored 2026-12-23: Stop-hook gate that runs the repo's declared check (S6) |
| `commands/research_codebase.md` | `.claude/commands/` | S3 |
| `commands/create_plan.md` | `.claude/commands/` | S4 |
| `commands/implement_plan.md` | `.claude/commands/` | S5 |
| `skills/to-spec/SKILL.md` | `.claude/skills/to-spec/` | S4 |
| `skills/principle-prove-it-works/SKILL.md` | `.claude/skills/` | S6 |
| `skills/release/SKILL.md` | `.claude/skills/release/` | S7 |
| `mcp-playwright.json` | MCP config | S6 |
| `issue-template.md` | issue template | S4 (Copilot) |
| `workflows/claude.yml` | `.github/workflows/` | S10 `@claude` agent (needs secret) |
| `workflows/claude-review.yml` | `.github/workflows/` | S8 |
| `workflows/codex-review.yml` | `.github/workflows/` | S8 |
| `loop.sh` + `PROMPT_build.md` | repo root | S9 Ralph loop (throttle: 3 iterations by default, `0` refused) |
| `.worktreeinclude` | repo root | S9 |
| `feature_list.json` | repo root | S10 anti-gaming task list |
| `sandcastle/main.mts` | `.sandcastle/main.mts` | S10 sandbox factory — optional, unproven (Linux `bwrap` only; not the runner of record) |
| `pipeline-commands/{tasks-build,loop-on-ci,review-and-ship}.md` | `~/.config/opencode/command/` | authored 2026-12-09 (not in `coding.md`) |

Factory state sits outside the kit, at this repo's root: `factory.md` (this
organization's slots, task chain, and throttled triggers) and `factory/`
(`tickets/`, `specs/`, `runs/`, `kaizen.md`). A target repo copies the shape
and fills in its own slots.

## 3. Standing gates (every change, every level)

1. **Plan before code** for anything beyond one file (S4). Multi-file work
   stops for a reviewed plan first.
2. **Prove it works** (S6): run the check; attach output. "Should work" is
   not a result. `/verification-before-completion`: claim + executed
   evidence, or the claim is withdrawn. Un-run = `UNTESTED`, stated plainly.
3. **Surgical changes** (S8): touch only what the ticket names. A changed
   untouched test failing is your bug, not pre-existing.
4. **Independent review** (S8): reviewer ≠ author pass. Evidence
   (screenshots/video/logs) is reviewed, not every line.
5. **Fix the system, not the symptom** (S1/S10): every correction becomes a
   lint rule, type, test, or hook before it becomes prose.

## 4. Skills inventory (already installed — reuse before writing new)

- **superpowers** (15 skills): using-superpowers, brainstorming, writing-plans,
  executing-plans, subagent-driven-development, dispatching-parallel-agents,
  using-git-worktrees, test-driven-development, systematic-debugging,
  requesting/receiving-code-review, finishing-a-development-branch,
  verification-before-completion, writing-skills, diagnosing-superpowers.
  Registered into `~/.agents/skills/` 2026-12-09 (copied from the Claude
  plugin cache, where the skill tool cannot see them) — all 15 now load in
  OpenCode; `verification-before-completion` load-verified.
- **Matt Pocock skills** (`mattpocock-skills@claude-plugins-official` 1.3.1,
  installed 2026-12-09 + registered into `~/.agents/skills/`): 38 skills —
  ask-matt, grill-with-docs, to-spec, to-tickets, implement, implement-spec,
  tdd, code-review, retro, handoff, wayfinder, improve-codebase-architecture,
  chief-of-staff, loop-me, research, triage, domain-modeling, +21 misc.
  This is what makes §1 stages 2/4/9 literally runnable as written in S10.
- **gstack** (`~/.claude/skills/gstack/` + wrappers): spec, plan-*-review,
  autoplan, verify, review, qa, ship, land-and-deploy, retro, learn, health.
- **~/.agents/skills/** (372 dirs counted 2026-12-10; grows as skills are
  added): domain skills (design, ads, debugging,
  security, architecture…). Search it before building a new skill (`skill-finder`).
- **Global rules:** `~/AGENTS.md` and `~/CLAUDE.md` both symlink to
  `~/.claude/CLAUDE.md` (Tier-1 standards). Fixed 2026-12-09: `~/CLAUDE.md`
  was a 0-byte file breaking the dual-context standard.

## 5. New repo in 10 minutes

```bash
# Option A — site installer (4 core files, never overwrites)
curl -fsSL https://ai-software-factory.fullist.dev/setup.sh | bash
# Option B — full kit (this folder)
cp -R kit/ CLAUDE.md AGENTS.md coding.md <new-repo>/   # then rename per §2 table
git init && git add -A && git commit -m "chore: software factory playbook"
# Then: "Read coding.md and take me through step 1 in this repo."
```

## 6. Factory mode (S10) — decide once, then leave it alone

- Runner: **`claude -p` in git worktrees on this Mac is the runner of record**,
  decided 2026-12-23 for the only reason that counts — it is what has actually
  run. Every station that has executed a station (`explore`, `implement`,
  `review`, `rework`, and the merge gate's own dry runs) did so as an agent
  invoked in a worktree on this laptop; it needs no Linux host, no sandbox
  runtime, and no paid plan. It is also the option the line's own config names
  (`factory.md` §1), so a reader who opens either file gets the same answer.
  This supersedes the 2026-12-09 Sandcastle decision recorded in §7.
- **Sandcastle is optional and unproven** — an MIT-licensed sandbox runner and
  the right tool on a Linux host, not the default here. `kit/sandcastle/main.mts`
  is the upstream **12-line blank template** (one agent, one `bwrap` sandbox, one
  prompt file), not a wired factory; the planner→implementers→reviewer→merger
  stations would still have to be written. `bwrap` is Linux-only, so it cannot
  run on this Mac as configured, and it has never executed against a ticket
  (`PLAYBOOK.md` §7 keeps that gate open). What would prove it: a Linux host with
  `@ai-hero/sandcastle` installed per target repo (`npm i -D @ai-hero/sandcastle`,
  not in this folder) plus provisioned Claude credentials, then one real ticket
  through it with its run record. Demoting it says nothing against the tool —
  only that this repo cannot demonstrate it today. BMAD-METHOD (roles +
  chief-of-staff) is the documented heavy alternative, adopted only by explicit
  per-repo decision. The loop is the same for any runner there:
  `ready-for-agent` → worktree → `/verify` evidence → independent review →
  human review → merge → `/retro`, with auto-merge of low-risk PRs only after
  the brakes earn trust (`factory.md` §3–§4).
- **What has actually run** (2026-12-23, `factory/runs/`): explore and implement
  for ticket #1, five review rounds on its PR, the rework those produced, and the
  merge gate attesting that PR and refusing it for changing the check definition.
  The 2026-12-10 proof run exercised the kit install and the check, not a
  runner; its record lives in the private working copy and is not published.
- `feature_list.json`: every feature starts `"passes": false`; agents may
  edit **only** that field. This is the anti-gaming ledger.
- Cap WIP: when reviews back up, fix issue descriptions/design first (S10.7).
- Cadence: `/retro` end of session; `/improve-codebase-architecture` every
  few days; formal-verification skill for the riskiest invariant (S10.9);
  release fuzzing once basics hold (S10.10).

## 7. Known gaps / decisions still open

- Per-project records (live target, source-of-truth path, phase log,
  decisions, owner actions) live in the private working copy, not here: this
  repo is the published method. Project source and assets stay in their home
  repos — this is not a monorepo.
- `coding.md` upstream fidelity: extractions are verbatim from `coding.md`
  payloads (spot-proven: hook/settings MD5 = site at extraction; all kit
  JSON/YAML/shell parse plus hook behavior — declared check `npm test` →
  `scripts/check-kit.sh`). One deliberate divergence: `kit/hooks/protect-files.sh`
  now fails closed on unparseable input (proof-run Codex P1 finding) and
  differs from the served copy until the site repo adopts the same fix.
  `create_plan.md` and `research_codebase.md` reference HumanLayer
  `thoughts/shared/` paths, and `kit/CLAUDE.md` declares
  `Typecheck: pnpm tsc --noEmit` — adapt both to your repo layout and
  toolchain on install, since they stay verbatim in the kit
  (exercised in the 2026-12-10 proof run, recorded in the private working copy).
- Divergences added 2026-12-23, all covered by the declared check:
  `.githooks/pre-push` runs the declared check before every push (install with
  `bash scripts/install-hooks.sh`), which is what replaced hosted CI;
  `kit/settings-stop-hook.json` now calls `kit/hooks/builder-gate.sh` instead
  of the hardcoded `pnpm tsc --noEmit` (a no-op or false failure in any
  non-TypeScript repo); `builder-gate.sh` is new and fails closed when a repo
  declares no check; `kit/loop.sh` caps at 3 iterations by default and refuses
  `0`. `scripts/check-kit.sh` asserts every one of these behaviors, so a regression
  fails the gate rather than passing silently.
- **The site track is PARKED, not queued** (2026-12-23). `SPEC.md` and the live
  audit are finished work with nowhere to land: the site's source repo does not
  exist in this account, so there is no file to change. Nothing in the track is
  scheduled, and it should not be picked up as unblocked work. It unblocks on one
  owner action and no other: **provide the site repo path or URL**. Until then
  `SPEC.md`'s Task 0 cannot start, and its header says so.
  Why we believe the source is missing — re-searched 2026-12-10 across local
  project trees and GitHub code search for the domain: no
  Next.js site repo found; the only code hit, `hdoria/fabrica-de-software-ia`, is
  an Astro translation fork (`astro.config.mjs`), rejected because the live site
  serves Next.js (`__next_f` markers, re-verified 2026-12-10).
  Why the analysis is kept rather than deleted — it passed three Codex gates
  (38 → 80 → 100/100) and carries measured baselines (2026-12-09): Lighthouse
  Perf 40 / A11y 97 / BP 100 / SEO 100, TBT 20.0 s; 279/279 live buttons
  click-clean. When the repo surfaces, the work resumes from those numbers
  instead of re-auditing. The record for this project is kept in the private
  working copy.
- Closed 2026-12-09: this folder is now a git repo (root commit `7cb7010`);
  superpowers (15) + Matt Pocock (38) skills registered in OpenCode;
  `~/CLAUDE.md` symlink repaired; Sandcastle proposed as default runner —
  **superseded 2026-12-23**: `claude -p` in worktrees is the runner of record
  (§6), because it is the only one that has run a station.
  Remote exists (`origin` → `tazwarmahtab/AI-SOFTWARE-FACTORY`); GitHub
  default branch is `master` (verified via `gh repo view`, 2026-12-10), so
  the earlier `POLICY_SOURCE_UNAVAILABLE` (no `origin/main`) note is stale:
  declared checks live in `package.json` → `scripts/check-kit.sh`.
  GitHub Actions workflow added (`.github/workflows/check-kit.yml`, on
  `master`/`main`) but **not yet green**: every push run so far
  (`48401428692`, `48401870131`, `48402237589`, `48495493598`, plus probe
  `48401972253` on a since-deleted branch) failed at startup
  (`startup_failure`, no jobs created)
  despite locally valid YAML — including a minimal echo-only probe, so
  the cause is repo/account-level, not file content. Ruled out:
  Actions disabled (API: enabled, all actions allowed), invalid
  `actions/checkout@v5` (tag exists), `on:` boolean parsing (quoted in
  `9e94ab0`, still failed). **Confirmed 2026-12-23** as a private-repo
  gate, not file content: a fresh run on PR #1 (`51198424228`) failed at
  startup in 0 s, while the same account's **public** `agentic-harness`
  repo executed five jobs at 23:26 the same day (`51197479583`). The
  billing API still needs `user` scope, so the exact reason string is
  unread; free private-repo minutes are exhausted or blocked.
  **Decision, no payment required:** CI is local. `bash scripts/install-hooks.sh`
  sets `core.hooksPath=.githooks`, and `.githooks/pre-push` runs the declared
  check before any push. Hosted Actions returns for a public repo (or a paid plan) — but a repo that
  holds client records is not published to get it, so the method is exported to
  a public repo of its own instead. Cloud machines likewise require a paid plan, so the
  runner is this Mac and the line only advances while it is awake
  (`factory.md` §1). Until then, local `npm test` is the authoritative
  gate. Proof run 2026-12-10 (scratch target repo, record in
  its record in the private working copy): kit install, hook behavior,
  spec/plan with `thoughts/shared/` adaptation, TDD red/green, local
  CI-loop (break code → red → restore → green), ledger flip-only-`passes`,
  and independent Codex review (found the hook fail-open bug, fixed
  above) all exercised. Still gated: Sandcastle execution (Linux `bwrap`
  + Claude auth), a green Actions run (billing, above), and ship/merge
  in the scratch (no remote). `gstack-checks detect` verified 2026-12-10:
  `CHECKS: none` (no gstack verify declaration in this repo) — creating
  an `origin/main` mirror was considered and rejected, it would change
  nothing; GitHub default branch remains `master` by owner choice.

## 8. Maintenance

When a stage's command, skill, or file changes: update the stage row (§1),
the kit row (§2), and the alias map together — never one alone. Corrections
from real sessions get one line here under §7 or a lint/test/hook in the
target repo (§3.5), then `/retro` folds them in at session end.
