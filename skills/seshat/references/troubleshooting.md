# When something fails

Start with `pnpm harness doctor`, from the root of the checkout: it checks what a run needs and says what to do.

| Symptom | Likely cause | What to do |
|---|---|---|
| "Not signed" | nobody approved the statement; expected without a terminal | show the statement to the user; after their yes, run it with `--yes` |
| `pnpm` is missing | it is not installed | `corepack enable`, or `npm install -g pnpm` at the version in `package.json` |
| Node is refused | too old | the version required is in `package.json`, under `engines` |
| No model credentials, though the key is in `.env` | a wrong variable name, or a command run from elsewhere | compare with `.env.example`; the user corrects the file |
| The Lean server does not answer | it is not running | `scripts/kimina.sh --watch` in a process of its own |
| The Lean server answers 401 | two different keys | `LEAN_SERVER_API_KEY` must be the same for both; the user corrects `.env` |
| Lean checks time out, "No available REPLs" | memory is full | restart the server; lower `LEAN_SERVER_MAX_REPLS` |
| Every proof stays a candidate | no sandbox | the user installs bubblewrap; then `pnpm harness doctor` |
| Building the Lean environment stops | often the network, during Mathlib's cache | run the same command again |
| A tool is "unavailable" | not installed, or a busy machine | `pnpm harness health TOOL`; a run goes on without it |
| The statement is refused before the run | a forbidden command such as `#eval`, or nothing to prove | the message names the cause; ask the user before changing the statement |
| A resume is refused | Seshat was updated since, or another process holds the run | read the message; check that no other process is working on it |
| The process was killed | | `pnpm harness report RUN_DIR`, then propose a resume |
| Unknown flag or command | this skill is older or newer than the installed version | `pnpm harness COMMAND --help` |

## If it is not in the table

The project's repository is the reference: <https://github.com/Kdevos12/seshat>.

1. `documentation/install.md` in the checkout, under "When something goes wrong".
2. The same page, up to date: <https://github.com/Kdevos12/seshat/blob/main/documentation/install.md>.
3. The known problems: <https://github.com/Kdevos12/seshat/issues>.
4. If the checkout is old, propose an update ([install.md](install.md)).
5. Still blocked: write a bug report with the command, the full error and the output of `pnpm harness doctor`. Remove keys,
   personal paths and unpublished statements, show it to the user, and post it only with their agreement.

Never work around a failure by weakening a check: do not turn off the certifier's sandbox, edit a run's journal, or add an
axiom. A result obtained that way is worth nothing.
