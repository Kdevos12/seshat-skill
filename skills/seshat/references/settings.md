# Model, privacy, options, tools

## The model

| Way | How |
|---|---|
| For one run | `--model PROVIDER/ID` |
| For every run | `SESHAT_MODEL=PROVIDER/ID` in `.env`, written by the user |
| Neither | Seshat takes the cheapest suitable model among the providers whose key is set |

`pnpm harness models` lists the providers and whether their key is set; `pnpm harness models PROVIDER` lists the models
with their prices. A model without a known price is a danger, since no limit in dollars can stop it: do not use one.

Do not recommend a model from memory: names and prices change. Read the list, and `documentation/models-setup.md`.

## What leaves the machine

| Destination | What | When |
|---|---|---|
| The model's provider | the statement and the work on it | always |
| Literature services | words of the statement | only with `--lit`, or a yes in the terminal |
| Lean search services | a name or a goal | the same agreement; otherwise a local index |
| Sites such as OEIS, LMFDB, FindStat | a sequence, a query | only if their tool is asked for |

`--private` closes everything except the model's provider. For unpublished work, propose it, and say plainly that the
provider still sees the statement. The full rule is in `documentation/trust.md`, under "Third parties".

## Options without a flag

`--settings FILE` reads a JSON object. A flag wins over the file, and an unknown key is refused before anything is spent.

```json
{ "triage": true, "editTool": true }
```

The keys and their meaning are in `documentation/parameters.md`. The defaults of `solve` suit a first attempt: change
one thing at a time, for a reason you can give to the user.

## Tools for the provers

`--tool TOOL` adds one, for example `--tool compute.sage` for computer algebra. By default, `solve` adds the computation
tool by itself when the statement calls for it. `pnpm harness health` says what is available on this machine, and
[install.md](install.md) what can be added.

If an option is refused or missing, the project's repository is the reference: <https://github.com/Kdevos12/seshat>.
