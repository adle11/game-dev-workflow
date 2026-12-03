# Changelog

## v1 (2026-12-03)

First version of the game-dev-workflow.

- **Skill** (`skills/game-dev-workflow/`): agent-agnostic Agent Skill that guides a
  game from idea to release.
  - Phases 0 to 5 with numbered exit criteria, gate checks, and a light track for
    small games; moving back a phase is allowed.
  - `docs/status.md` per game: phase, exit criteria, tasks, and a "Resume here" block
    so any session (in any agent) can continue where the last one stopped.
  - 15 hard rules with reasons, including stack-specific coding conventions written
    when the stack is chosen.
  - Learning notes explaining the game's code as it is built, with learning modes and
    tracking of the user's understanding.
  - Templates for every per-game document; scaffolding instructions.
  - Write boundary: game sessions never edit the skill; workflow improvements are
    proposed in the game and applied in this repository.
- **Install** (`install.ps1`, `install.sh`): links the skill into each chosen agent,
  sets `GAME_DEV_WORKFLOW_HOME`, creates `profile.md`.
- **Adapters**: Claude Code (skill path, `CLAUDE.md` pointer, optional `/new-game`
  and `/end-session` commands).
- **Tests**: portability check for the skill; 14 manual trigger scenarios with a
  fixture game.
- **Knowledge base** (`knowledge/`): empty, grows from game retrospectives.
