---
description: "Review the diff, then ship: independent review gate, verification evidence, conventional commit, PR"
---

# /review-and-ship $ARGUMENTS

Precondition: `/loop-on-ci` green at this exact tree. If not, stop and run it.

1. **Inspect the diff yourself first.** `git status` + `git diff` — name
   every file changed and why. No blind `git add .`, no unrelated refactors.
2. **Independent review.** Run the review skill (`gstack-review` / `/code-review`)
   on the diff: bugs, risks, missing tests. Author and reviewer are never
   the same pass — a self-review of your own fresh code catches nothing.
   Address or explicitly waive each finding.
3. **Verification gate.** Every acceptance criterion in the spec gets its
   executed evidence attached (test output, fetch status, screenshot).
   Missing evidence = claim withdrawn, not softened. This is
   `/verification-before-completion` — run it as its own step.
4. **Commit.** Conventional Commits: `type(scope): concise description`
   (`feat|fix|refactor|test|chore`). One logical change per commit.
5. **Ship.** Push + PR via `/gstack-ship` (or the repo's flow): PR body
   lists acceptance criteria with evidence, test changes on their own
   lines, and anything NOT verified. Wait on CI with one wait-until-green
   call at PR number `n` — never a poll loop.
6. **Rollback stated.** Every ship note names how to undo it (revert commit
   hash / feature flag / redeploy previous build) before merging.
