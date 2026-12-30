# Installing Seshat

The reference is `documentation/install.md` in the checkout, which matches the installed version. This page is the order
to follow and what to ask the user.

## Two levels

| Level | Gives | Takes |
|---|---|---|
| Node only | the command line, the local interface, the tests | about two minutes |
| Full | certified proofs | about an hour the first time, about 15 GB of disk, a model key |

Ask which one the user wants. Without the full level, no statement can be proved.

On Windows, everything happens inside WSL2 with Ubuntu.

## Steps

**1. Get the code.** Ask where to put it if the user has a preference.

```sh
git clone https://github.com/Kdevos12/seshat.git && cd seshat
```

**2. Install.** Tell the user the time and the disk space first.

```sh
scripts/setup.sh --no-lean     # Node only
scripts/setup.sh               # full; can be run again, finished steps are skipped
```

The full setup is longer than most command time limits: run it in the background and write its output to a file. A network
error while Mathlib's cache downloads is fixed by running the script again.

**3. The sandbox.** The certifier needs bubblewrap or Docker. Without one, results stay candidates and nothing becomes
proved. The script prints the command: give it to the user, since it needs `sudo`.

```sh
sudo apt install bubblewrap    # Debian, Ubuntu; Fedora: sudo dnf install bubblewrap
```

**4. The model key.** Ask the user to open `.env` in the checkout and add their provider's key there. `.env.example`
gives the names of the variables; `documentation/models-setup.md` explains the choice of a model. Do not open `.env`
yourself.

**5. The Lean server.** It must stay open during runs, in a process of its own:

```sh
scripts/kimina.sh --watch
```

**6. Check.**

```sh
pnpm harness doctor
```

Repeat until every line a run needs is ok.

**7. First run.** This one is proved by classical tools without calling a model, and tests Lean, the server and the
certifier together. The statement is fixed, so the user can approve it at once.

```sh
pnpm harness solve "(n : ℕ) : n + 0 = n" --max-usd 0.10 --yes --as "USER NAME"
```

`RESULT.md` must say proved and certified. If it says candidate, the sandbox is missing.

If a step fails, read [troubleshooting.md](troubleshooting.md).

## Optional tools

A run uses them when they are there and goes on without them. Propose one only when the problem calls for it, since each
is one more installation.

| Tool | Useful for | Page of the checkout |
|---|---|---|
| SageMath, or Python on Pyodide | computations, counterexample search | `documentation/compute.md` |
| z3, E, Vampire | goals that automated provers can close | `documentation/classical.md` |
| lean-lsp-mcp | goals, hovers and Mathlib search for the provers | `documentation/lean-lsp.md` |
| Pantograph | proof states step by step | `documentation/lean-meta.md` |

`pnpm harness health` says which ones answer, and `documentation/install.md` how to install each.

## Updating

```sh
git pull && pnpm install && pnpm harness doctor
```

Read `CHANGELOG.md` after an update. A run started before an update may refuse to resume after it: finish it first.

If something here does not match what you see, the project's repository is the reference: <https://github.com/Kdevos12/seshat>.
