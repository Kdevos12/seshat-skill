# Runs that last: turns, resuming, campaigns

## Turns

`solve` works in turns. A turn ends when it has spent half of the limit (`--turn-usd` changes this), when the search is
stuck, or when a person has something to decide. The run then waits and spends nothing. The account of the turn is in
`RUN_DIR/turns/N/report.md`, and `RESULT.md` gives the exact command to continue.

At each stop, report to the user: what was spent, what was established, what blocks, and what the run asks.

```sh
pnpm harness resume RUN_DIR
```

A resume keeps the run's statement, model and limit. It cannot raise the limit: that takes a new run.

## Guiding a run

Between two turns, a person can answer. These commands cost nothing, and take effect at the next resume.

| Command | Effect |
|---|---|
| `pnpm harness hint RUN_DIR --claim ID "text" --as NAME` | an idea shown to the next sessions |
| `pnpm harness steer RUN_DIR --focus ID` | work on this claim first |
| `pnpm harness steer RUN_DIR --drop ID` | stop working on this problem |
| `pnpm harness steer RUN_DIR --forbid STRATEGY` | rule out an approach |
| `pnpm harness sign RUN_DIR EDGE_ID --as NAME` | record that a person accepts a link between two claims |

The identifiers are in the turn's report. None of these makes a claim proved. They are recorded under a person's name:
pass on what the user said, and never sign or invent a hint in their name. Several people can answer before one of them
resumes.

## Campaigns

A campaign continues by itself, turn after turn, until the statement is settled, the money or the time runs out, or
nothing progresses any more.

```sh
pnpm harness campaign problem.lean --max-usd 20 --usd-per-day 5 --yes --as "USER NAME"
```

| Flag | Meaning |
|---|---|
| `--max-usd X` | the limit for the whole campaign |
| `--usd-per-day X` | the limit for a day; the campaign waits for the next one |
| `--until 2030-01-31T18:00:00Z` | the end, whatever happens |
| `--long` | for proofs of hundreds of lines |
| `--no-off-peak` | do not wait for the hours when the model is cheaper |

Before starting one, tell the user that nobody will be asked anything until the end, and agree on the total, the daily
limit and the end date. Check `documentation/status.md`: long campaigns have been tested less than `solve`.

- **Follow it**: `RUN_DIR/campaign/digest.md` is rewritten after each turn.
- **Keep Lean alive**: `scripts/kimina.sh --watch`, in a process of its own.
- **Restart it after a crash**: `pnpm harness campaign --resume RUN_DIR`, or `--watch RUN_DIR`, which does it alone.
- **Stop it**: Ctrl-C, or an interrupt signal to its process. Nothing is lost.

A campaign that stops without a result says what it established. That is not a proof of the statement.

## More

`documentation/human.md`, `documentation/campaign.md` and `documentation/runs.md` in the checkout. If something differs,
the project's repository is the reference: <https://github.com/Kdevos12/seshat>.
