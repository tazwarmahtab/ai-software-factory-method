# AI Software Factory — the method

The reusable half of a working software factory: the playbook, the course it was
extracted from, the ready-made kit, and the stations that turn a labelled ticket
into a spec and a PR into a merged change.

This repository is **published, not authoritative-by-hand**: it is exported from
a private working copy by one script, and every merge here is gated by a hosted
check. Client records, project specs, and live ticket/spec/run history stay in
the private repository and never appear in this tree.

## What is here

| Path | What it is |
|---|---|
| [`PLAYBOOK.md`](PLAYBOOK.md) | The end-to-end SOP: nine stages, the command at each, and the evidence gate that must exist before moving on. Start here. |
| [`coding.md`](coding.md) | The course text the kit is extracted from (S1–S10). |
| [`kit/`](kit) | Ready files: `CLAUDE.md`/`AGENTS.md` templates, rules, settings, hooks, slash commands, skills, CI workflows, the bounded loop, the sandcastle prototype. |
| [`factory.md`](factory.md) | The factory line: slots, tasks, triggers, brakes — written to be copied into a target repo with its own slots filled. |
| [`factory/bin/explore.sh`](factory/bin/explore.sh) | Station 1: a ticket becomes a spec. The agent gets read-only tools; the runner is the only writer, and it judges the reply before writing. |
| [`factory/bin/land.sh`](factory/bin/land.sh) | Station 2: the merge-time gate. Trusts the hosted check when the base branch is protected, otherwise runs the declared check itself at the exact head sha. |
| [`factory/prompts/`](factory/prompts) | The instructions each station is fed. |
| [`scripts/check-kit.sh`](scripts/check-kit.sh) | The declared check (`npm test`): every kit payload parses, every hook behaves as documented, every gate refuses what it says it refuses. |

## Use it

```bash
git clone https://github.com/tazwarmahtab/ai-software-factory-method
cd ai-software-factory-method
npm test                     # the declared check, no dependencies beyond bash/jq/python3/git
bash scripts/install-hooks.sh # runs the check before every push
```

To start a factory in your own repo, copy `kit/` per the install rule in
[`PLAYBOOK.md`](PLAYBOOK.md) §2 (never overwrite; a taken name lands beside it
as `*.course.*`), then copy `factory.md` and fill its slots table.

The kit is extracted verbatim from `coding.md`, with three deliberate
divergences listed in §7 of the playbook — all of them covered by the check, so
a regression fails the gate instead of passing silently.

## The check is the point

`npm test` is not a formality here. It parses every kit JSON/YAML/shell payload,
exercises the protect-files and builder-gate hooks against allow/deny/malformed
input, proves the builder gate's deadline stops a check's descendants and not
just its leader, drives the explore station against a stub agent, and drives the
merge gate against a real git repo (bare origin, clone, `refs/pull/N/head`) with
only `gh` stubbed — so a refusal comes from the gate's reasoning, not from a
faked API.

Fixtures are expected to fail when their guard is reverted. A fixture that still
passes without the behaviour it tests is a bug in the fixture.

## Status

The chain exists and each station has run against a real ticket in the private
working copy; it is not yet autonomous. `factory.md` states "not running" and
keeps that honest until a sustained run says otherwise.

## License

Split, so it is clear what you may do with the course versus the code:

- **Code — MIT** ([`LICENSE`](LICENSE)): `kit/`, `scripts/`, `factory/bin/`, and
  the workflows. Use it, change it, ship it.
- **Course text and docs — CC BY 4.0** ([`LICENSE-CONTENT`](LICENSE-CONTENT)):
  `coding.md`, `PLAYBOOK.md`, `factory.md`, and the prose in `kit/`. Share and
  adapt freely, including commercially, with attribution.

Attribution: "AI Software Factory" by Tazwar Mahtab,
<https://ai-software-factory.fullist.dev>.
