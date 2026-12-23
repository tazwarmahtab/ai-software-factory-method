# Factory state

Project state for the line in `factory.md`. Memory lives here, in git, and on
the tracker — never on a runner, which is disposable.

| Path | Holds | Written by |
|---|---|---|
| `tickets/` | one file per ticket under work: the ledger | explore, plus the human who triages |
| `specs/` | work orders, one per ticket, from `kit/skills/to-spec` | explore |
| `runs/` | one record per run: trigger, checks, output tail, next trigger | the task that ran |
| `kaizen.md` | fixes to the line itself — every recurring defect becomes a check, hook, or rule | whoever fixes it |

`bin/` holds the stations that run (`explore.sh` today) and `prompts/` the
instructions each one is fed.

`tickets/TEMPLATE.md` and `runs/TEMPLATE.md` are the shapes to copy; the live
files beside them, and `kaizen.md`, exist only in the private working copy. A run
record stays even when the run failed: the failed runs are the evidence that a
trigger needs a brake.
