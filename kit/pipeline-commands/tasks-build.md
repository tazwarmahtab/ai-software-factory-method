---
description: "Spec to ticketed build: turn a spec into tracer-bullet tasks, then implement each with tests green"
---

# /tasks-build $ARGUMENTS

Input: a spec file (default `SPEC.md`) or a spec issue reference. If neither
exists, run `/spec` first (gstack-spec) and stop — do not build from chat memory.

1. **Slice.** Break the spec into tracer-bullet tickets: each ticket is one
   vertical slice that ends in a runnable, tested behaviour. Mark blockers
   between tickets. Cap: one ticket = one agent session of work.
2. **Record.** Write the ticket list to the spec's task section (or issues
   labelled `ready-for-agent`). Every ticket states: goal, files in scope,
   acceptance criteria (pass/fail, no subjective language), and its
   `protects / fails_when / no_claim` test profile.
3. **Build loop per ticket** (use `kit/commands/implement_plan.md`):
   read the ticket → smallest change that satisfies it → tests/typecheck/lint
   → commit `type(scope): description`. Never widen scope silently; a new
   need becomes a new ticket.
4. **Prove it.** Attach command output (or screenshot/video for UI) to the
   ticket. Unproven = not done (see `/verification-before-completion`).
5. **Report.** Per ticket: done / blocked / skipped + the exact command and
   its observed result. Commands you did not run are reported as NOT RUN.

Out of scope: review and shipping (that is `/review-and-ship`).
