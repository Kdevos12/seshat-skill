# Commands

All of them run from the root of the checkout, as `pnpm harness COMMAND`. This page says what exists; the exact flags are
in `pnpm harness COMMAND --help`, and every flag in `pnpm harness help all` and `documentation/parameters.md`.

"Cost" says whether a command can call a paid model. Ask for a budget before any that can.

## Work on a statement

| Command | Does | Cost |
|---|---|---|
| `solve STATEMENT\|FILE` | one statement, in prose or in Lean, until it is settled or a limit stops it | paid |
| `resume RUN_DIR` | continues a run that stopped, within the same limit | paid |
| `campaign STATEMENT\|FILE` | the same as `solve`, but continues alone for hours or days | paid |
| `hint`, `steer`, `sign` | what a person tells a run between two turns | none |

### The flags of `solve` that matter most

| Flag | Meaning |
|---|---|
| `--max-usd X` | the limit for the whole run, translation included. Always pass it |
| `--yes`, `--as NAME` | record the user's approval of the statement, under their name |
| `--lean`, `--prose` | say how to read the statement instead of letting Seshat guess |
| `--model PROVIDER/ID` | the model |
| `--sketch FILE` | a plan or a hint ([sketches.md](sketches.md)) |
| `--private` | nothing goes to a third party |
| `--lit` | the user agrees to a literature search |
| `--turn-usd X` | stop for a look every X dollars; half of the limit by default |
| `--out DIR` | where the run is written; `runs/` by default |
| `--settings FILE` | options that have no flag ([settings.md](settings.md)) |

How a statement is read: a `theorem`, a `lemma`, an `import` line or the form `(n : ℕ) : n + 0 = n` is Lean. Anything
else is prose. A `.lean` file is Lean; `.txt`, `.md` and `.tex` files are prose. In a Lean file, the target is the last
theorem whose proof is `sorry`.

## Look at a run

None of these calls a model.

| Command | Does |
|---|---|
| `report RUN_DIR` | prints the report and rebuilds `RESULT.md`, even after a crash |
| `view RUN_DIR` | writes `view.html`, one static page to open in a browser |
| `audit RUN_DIR` | writes `audit.md`: why each problem was not certified |
| `frontier RUN_DIR` | what the run has established so far |
| `ui` | the local interface, on this machine only |

### What a run directory holds

| File | Content |
|---|---|
| `RESULT.md` | the result, readable by a person |
| the journal | every event, chained by hashes: the only source of truth. Never edit it |
| `turns/N/report.md` | the account of each turn |
| `campaign/digest.md` | the state of a campaign |
| `view.html`, `audit.md` | written by `view` and `audit` |

## Check the machine

None of these calls a model.

| Command | Does |
|---|---|
| `doctor` | what a run needs, what is missing, what to do |
| `health [TOOL]` | which tools answer |
| `models [PROVIDER]` | the providers, whether their keys are set, and their models |
| `capabilities`, `describe TOOL` | the tools Seshat knows, and one of them in detail |
| `lean-env show` | the state of the Lean environments |

## For research on Seshat itself

These can cost a lot. Read their page first, and start with a very small sample.

| Command | Does | Page of the checkout |
|---|---|---|
| `run` | problems of a bench, with every option | `documentation/m0-loop.md` |
| `ablate` | compares configurations on the same problems at the same budget | `documentation/ablate.md` |
| `probe` | measures whether a memory helps | `documentation/ablate.md` |
| `optimize-prompts` | proposes rewritten prompts; a person merges them | `documentation/prompts.md` |
| `consolidate`, `lessons` | what is kept from one run to the next | `documentation/consolidation.md`, `lessons.md` |
| `library` | the lemmas a run proved, as Lean files | `documentation/library.md` |
| `add`, `packs`, `remove` | packs of tools and skills | `documentation/packs.md` |

If a command is missing or behaves differently, the project's repository is the reference:
<https://github.com/Kdevos12/seshat>.
