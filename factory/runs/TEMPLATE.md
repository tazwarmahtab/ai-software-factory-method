# Run — <ticket> #<n>

- **task:** explore | implement | review | rework
- **trigger:** which row of `factory.md` §3 started this run
- **started / finished:**
- **branch / PR:**
- **checks:** the declared check and its result, pasted, not summarised
- **findings:** for a review, by severity; for a rework, the finding ids addressed
- **next trigger:** what this run hands to, or `needs-human` and why
- **notes:** anything the next run must not rediscover

A record names the sha it attested: the `run-record` block's `head:` must be the
commit the check actually ran against. If a later commit landed before the record
was written — a spec edit, a doc fix — say so on the checks line and name both
shas, rather than labelling the run with one and attesting the other.

A failed run keeps its record. The failures are the evidence that a trigger
needs a brake.
