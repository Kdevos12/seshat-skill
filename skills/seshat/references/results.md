# Reading a result

Every run leaves `RESULT.md` in its directory, whatever stopped it. Code builds it from the run's journal, without a
model. If it is missing because the process was killed, `pnpm harness report RUN_DIR` rebuilds it.

## What each status allows you to say

| In the report | Meaning | Say |
|---|---|---|
| `proved`, certified | the kernel replayed a proof of the statement | "Seshat proved it, and Lean certified the proof." |
| `refuted`, certified | the kernel replayed a proof of the negation | "The statement is false, and Lean certified the refutation." |
| `computed`, candidate | the fast check passed, the certifier has not confirmed | "There is a candidate proof, not certified yet." Then find out why: usually a missing sandbox |
| `open` | nothing is established | "Not solved." |
| Counter-examples, evidence, leads | a program or a model found something | "A lead, not a result." |
| "Not checked by Lean" | an informal argument | "An informal argument that may be wrong." |
| Partial sketches | files that still contain `sorry` | "Unfinished work, not a proof." |

If the report says that the journal's hash chain does not verify, tell the user first: the record was changed or damaged.

## Before you call it solved

1. The certified theorem in the report is the statement the user approved, word for word.
2. The claim is under the certified proofs, not under the candidates.
3. You can name the file that holds the proof.

Certification says that the proof matches the formal statement. Whether that statement says what the user meant is their
judgment: remind them if the translation was delicate.

## Next steps when it is not solved

Read why the run stopped and what was tried, then propose, without starting anything:

- **The turn ended but the limit is not spent**: `solve` stops at half of it by default, so that the user can look.
  `pnpm harness resume RUN_DIR` spends the rest.
- **The whole limit is spent**: a resume cannot raise it. A larger limit is a new run, with a new agreement. The partial
  sketches of the first run can become its plan ([sketches.md](sketches.md)).
- **No progress**: a plan. Write a Lean file whose lemmas are left to `sorry` and whose theorem follows from them, have
  the user approve it, and run it with `--sketch` ([sketches.md](sketches.md)).
- **The statement looks false**: say so, and look for a counterexample on small cases.
- **The Lean statement is the obstacle**: propose an equivalent form. It needs a new approval.
- **A machine problem** (server unreachable, no sandbox, no credentials): [troubleshooting.md](troubleshooting.md).

`pnpm harness audit RUN_DIR` writes `audit.md`, one page for each problem that was not certified: spend, sessions, last Lean
errors, last plan. It calls no model and costs nothing. Read it before you propose what to do next.

If something here does not match what you see, the project's repository is the reference: <https://github.com/Kdevos12/seshat>.
