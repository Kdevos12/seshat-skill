# Extending Seshat

| The user wants to add | Where | Page of the checkout |
|---|---|---|
| An external tool, in their own copy | `capabilities/ID/` with a manifest and a contract, then the host profile | `documentation/capabilities.md`, "Adding a tool" |
| Tools or skills to share | a pack: a folder with a `pack.json` | `documentation/packs.md` |
| A method of reasoning | a heuristic card, one question of 160 characters at most | `documentation/heuristics.md` |
| A search mechanism | a line | `documentation/lines.md` |
| Code, tests or documentation | a pull request | `CONTRIBUTING.md`, `documentation/development.md` |

Read `CLAUDE.md` at the root of the checkout before changing its code: it is written for agents.

## Packs

```sh
pnpm harness add PATH_OR_GIT_URL
pnpm harness packs
pnpm harness remove NAME
```

Installing a pack checks it and runs nothing. `--allow-programs` lets its tools start programs: read the pack and ask
the user first. A pack can never decide that a claim is proved.

## The rules of the project

- Only the certifier's replay through Lean's kernel makes a claim proved or refuted.
- Every external tool goes through the registry of capabilities.
- The tests need no Lean, no model and no network: `pnpm check` runs them all.
- Code, tests and documentation change in the same commit, in English.
- For a large change, open an issue first.

## Reporting a run

Real runs are among the most useful contributions, failures included. The repository has a "Run report" form:
<https://github.com/Kdevos12/seshat/issues/new/choose>. Prepare the text from `RESULT.md` (what was run, the cost, the
outcome), show it to the user, and post it only with their agreement.

The project's repository is the reference for all of this: <https://github.com/Kdevos12/seshat>.
