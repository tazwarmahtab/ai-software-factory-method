---
description: "Loop on CI until green: run the repo's declared checks, fix code (never tests), rerun"
---

# /loop-on-ci $ARGUMENTS

Goal: every check the repo declares is green, or the exact blocker is named.

1. **Detect.** Read what will run from repo files only (`package.json`
   scripts, CI workflows, `.gstack/pregate.json` if present). Never invent
   a check command the repo does not declare. If no checks are declared,
   say so and stop.
2. **Run.** Execute the checks once before any edit. Record the baseline:
   a failure that was already red before your first edit is pre-existing;
   everything else is yours.
3. **Fix the code under test.** Never weaken, skip, delete, or edit a test,
   checker config, or threshold to get green. A test change is reported on
   its own line, with justification, before any other result.
4. **ENV/TIMEOUT ≠ code bug.** Missing tool, service, secret, or network:
   report it verbatim with the log line. Do not stub or work around it.
5. **Rerun** the single failing check while fixing, then the full set.
   Stop after 5 runs, or when the same failure returns twice after a fix —
   then reproduce in one focused test, find the root cause, and report.
6. **Exit state.** Print the final status line per check (`PASS`/`FAIL` +
   seconds). Only a full green run may be called green; partial results
   are named partial. Hand off to `/review-and-ship`.
