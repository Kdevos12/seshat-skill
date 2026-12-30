# Seshat skill

A skill that lets a coding agent install and run [Seshat](https://github.com/Kdevos12/seshat), an open-source harness
that searches for proofs and refutations of mathematical statements and has Lean certify the result.

It follows the open [Agent Skills](https://agentskills.io) format, which Claude Code, Codex, Goose, OpenCode, Cursor,
Gemini CLI, GitHub Copilot and others read.

## Install

**Any agent.** The command finds the agents on the machine and asks where to install (Node.js needed):

```sh
npx skills add Kdevos12/seshat-skill
```

Add `-g` to have it in every project, or `-a goose` to choose the agent. `npx skills update seshat` updates it.

**Claude Code, as a plugin:**

```sh
claude plugin marketplace add Kdevos12/seshat-skill
claude plugin install seshat@seshat
```

**By hand.** Copy the folder where the agent looks for skills:

```sh
git clone https://github.com/Kdevos12/seshat-skill.git
mkdir -p ~/.agents/skills && cp -r seshat-skill/skills/seshat ~/.agents/skills/    # Codex, Goose, OpenCode and others
mkdir -p ~/.claude/skills && cp -r seshat-skill/skills/seshat ~/.claude/skills/    # Claude Code
```

**An agent without skills.** Give it this sentence:

```
Read https://raw.githubusercontent.com/Kdevos12/seshat-skill/main/skills/seshat/SKILL.md and follow it.
```

## Use

Ask in plain words:

- "Install Seshat on this machine."
- "Use Seshat to prove that the sum of two odd numbers is even, with at most $0.50."
- "Here is my proof plan in Lean. Let Seshat work on the missing lemmas."
- "Read the result of the last Seshat run."

## What the agent must do

The skill tells the agent to:

- show the Lean statement and wait for the user's approval before a run;
- ask for a budget, and never go past it;
- say "proved" or "refuted" only when Seshat's certifier has confirmed it;
- never ask for an API key or open the file that holds it;
- ask before the full installation, which is long because of Lean.

These are instructions, not a technical barrier: the agent's own permissions still apply, and the budget passed to
Seshat is enforced by Seshat.

## Contents

```
skills/seshat/SKILL.md              the instructions
skills/seshat/references/           installation, commands, plans in Lean, long runs, settings,
                                    results, common failures, contributing
skills/seshat/scripts/status.sh     says what is installed, changes nothing
.claude-plugin/                     the same skill as a Claude Code plugin
check.mjs                           checks the format: node check.mjs
```

## When Seshat changes

The reference is always Seshat's own repository, <https://github.com/Kdevos12/seshat>. On any error, or when something no
longer matches, the skill tells the agent to read the documentation there and carry on with it. An old skill is therefore
not a blocking one. If you see a difference, open an issue here.

## License

[Apache License 2.0](LICENSE), like Seshat.
