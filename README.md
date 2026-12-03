# game-dev-workflow

A reusable, agent-agnostic workflow for building games from idea to release, packaged as an [Agent Skill](https://agentskills.io). It guides a coding agent through phase-gated game development and has it write learning notes, so you learn game development while the game gets built.

It is designed for experienced software developers who are new to game development.

> **Status:** in development. History in [CHANGELOG.md](CHANGELOG.md).

## What it does

- **Phases with exit criteria:** concept → prototype → technical foundation → vertical slice → production → polish and release. Each game tracks its phase in `docs/status.md`.
- **Hard rules with reasons:** fun before architecture, throwaway prototypes, always-playable builds, an explicit cut list, and more.
- **Standard documents from templates:** pitch, GDD, decision records, devlog, playtest notes, credits, manual, retrospective.
- **Learning notes:** after each significant system, the agent explains what it built, why, and how, using the game's real code.
- **Feedback loop:** lessons from each game become proposed edits to the skill and notes in a cross-project knowledge base.

## Repository layout

```
game-dev-workflow/
├── skills/game-dev-workflow/   # the skill that gets installed into your agent
├── knowledge/                  # cross-project concept notes, grown from retrospectives
├── adapters/                   # per-agent extras (install path, pointer files, commands)
├── tests/                      # trigger scenarios and portability check
├── profile.md                  # your profile (created by the install script)
└── install.ps1 / install.sh    # install the skill into your agent(s)
```

## Supported agents

| Agent | Status |
|---|---|
| Claude Code | Supported (adapter in `adapters/claude-code/`) |
| Others | Supported by design: any agent that reads `AGENTS.md` can follow the workflow. See [adapters/README.md](adapters/README.md) to add one. |

## Install

1. Clone this repository somewhere stable; it stays the source of the installed skill.
2. Run the install script:

   ```powershell
   ./install.ps1                    # Windows (PowerShell)
   ```
   ```bash
   ./install.sh                     # macOS, Linux, Git Bash
   ```

   It asks which agents to install for, links the skill into each agent's skills
   directory (so `git pull` updates it everywhere), sets `GAME_DEV_WORKFLOW_HOME`, and
   creates `profile.md` from a template. Options: `--agents` / `-Agents`,
   `--with-extras` / `-WithExtras` (optional commands), `--dry-run` / `-DryRun`.
3. Open a new terminal, review `profile.md`, and you are ready.

If links cannot be created, the script copies the skill instead and says so; re-run it
after each update in that case.

On Windows, PowerShell may refuse to run scripts ("running scripts is disabled on this
system"). Either allow local scripts for your user once:

```powershell
Set-ExecutionPolicy -Scope CurrentUser RemoteSigned
```

or use `install.sh` from Git Bash instead.

## Checks

`tests/check-portability.sh` (or `.ps1`) verifies that the skill names no agent
products, tools, absolute paths or personal details, and that `SKILL.md` follows the
Agent Skills basics. Run it after every change to the skill. Add your own terms to
check (name, user names, project names) to `tests/personal-terms.txt`, which is not
committed.

## Use

In your agent, say: *"Start a new game using the game-dev-workflow skill."* The agent interviews you, writes the pitch, and sets up the project. In later sessions it picks up from the project's `AGENTS.md` and `docs/status.md`.
