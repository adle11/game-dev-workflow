# Scaffold

What to create for a new game, and which files appear later in which phase. Templates
are in `assets/templates/`; copy and fill them, never edit them in place. Do not create
documents that are not listed here unless the user asks.

## 1. Before creating anything

1. Ask for (or confirm) the working title and the folder name (lowercase, hyphens:
   `star-garden`) and where to create it. Do not create the folder inside the
   framework repository or inside another game.
2. Check that version control is available, and whether large-file handling (e.g. Git
   LFS) is installed. If it is not, tell the user and how to install it; continue
   without it only if they agree, and record that in the first devlog entry. If it is
   installed but not set up for this user (for Git LFS: `git config --get
   filter.lfs.clean` prints nothing), run its one-time setup (`git lfs install`) after
   telling the user; otherwise `.gitattributes` has no effect.

## 2. Created at the start of Phase 0

| File | From | Fill in |
|---|---|---|
| `AGENTS.md` | `AGENTS.md` | Title; learning mode (profile default unless the user says otherwise). Leave engine, commands and folder map as placeholders until Phase 2. |
| Pointer files | adapters (see section 3) | One per agent listed in the profile that needs one. |
| `docs/status.md` | `status.md` | Phase 0, today's date; Phase 0 exit criteria copied from `phases.md` and numbered; tasks for Phase 0 (e.g. interview, pitch draft, pitch review); Resume here. Tier and timebox after the interview. |
| `docs/devlog.md` | `devlog.md` | First entry with today's date. |
| `docs/cut-list.md` | `cut-list.md` | Empty table. |
| `docs/credits.md` | `credits.md` | Empty table. |
| `docs/framework-proposals.md` | `framework-proposals.md` | Empty table. |
| `.gitattributes` | section 4 | Large-file patterns. |
| `.gitignore` | section 4 | Minimal; the engine's ignore file is added in Phase 1 or 2. |

Then initialise the repository and make the first commit. After the Phase 0 interview,
create `docs/00-pitch.md` from `pitch-one-pager.md`, and fill in the tier and timebox in
`status.md`.

## 3. Pointer files

The profile (`$GAME_DEV_WORKFLOW_HOME/profile.md`) lists agents by adapter folder name.
For each, read `$GAME_DEV_WORKFLOW_HOME/adapters/<agent>/adapter.conf` (`KEY=VALUE`
lines). If it defines `POINTER_FILE`, create that file in the game's root with
`POINTER_CONTENT` as its content. Agents that read `AGENTS.md` natively need none.

If the profile lists no agents, or an adapter is missing, create no pointer files and
tell the user.

## 4. Repository files

**`.gitattributes`** (only if large-file handling is available):

```
# Images
*.png filter=lfs diff=lfs merge=lfs -text
*.jpg filter=lfs diff=lfs merge=lfs -text
*.psd filter=lfs diff=lfs merge=lfs -text
*.aseprite filter=lfs diff=lfs merge=lfs -text
*.kra filter=lfs diff=lfs merge=lfs -text
# Audio
*.wav filter=lfs diff=lfs merge=lfs -text
*.ogg filter=lfs diff=lfs merge=lfs -text
*.mp3 filter=lfs diff=lfs merge=lfs -text
# Models and video
*.fbx filter=lfs diff=lfs merge=lfs -text
*.glb filter=lfs diff=lfs merge=lfs -text
*.blend filter=lfs diff=lfs merge=lfs -text
*.mp4 filter=lfs diff=lfs merge=lfs -text
# Fonts
*.ttf filter=lfs diff=lfs merge=lfs -text
*.otf filter=lfs diff=lfs merge=lfs -text
```

Add the engine's own binary formats when the engine is chosen.

**`.gitignore`** at the start:

```
# OS and editors
.DS_Store
Thumbs.db
.vscode/
.idea/

# Build output
build/
export/
```

When the prototype tool or engine is chosen, add its recommended ignore rules.

## 5. Created later

| When | File | From |
|---|---|---|
| Each playtest | `docs/playtests/YYYY-MM-DD-<label>.md` | `playtest-notes.md` |
| First learning note | `docs/learn/README.md` | `learn-index.md` |
| Each learning note | `docs/learn/NNNN-<concept>.md` | `learning-note.md` or `learning-note-short.md` |
| Phase 1 starts | `prototype/` folder, `prototype` branch or separate repository; record which in `AGENTS.md` | none |
| Phase 1 verdict "go" | `docs/gdd.md` | `gdd.md` |
| Phase 2 (tier S: Build), or any hard-to-reverse decision | `docs/decisions/ADR-NNNN-<name>.md` | `decision-record.md` |
| Right after the engine and language ADR is accepted | `docs/conventions.md`, plus formatter and linter configuration | `conventions.md` (`code-quality.md`) |
| Phase 2 (tier S: Build) | `README.md` | `dev-readme.md` |
| Phase 2 (tier S: Build) | `AGENTS.md` completed: engine, commands, folder map, conventions | none |
| Phase 3 (tier S: Build) | `docs/manual.md` | `game-manual.md` |
| Phase 5 | `docs/release-checklist.md` | `references/release-checklist.md` |
| Retrospective | `docs/retro/retrospective.md` | `retrospective.md` |
| Retrospective, or when asked | `docs/retro/promote/<concept>.md` | `knowledge-note.md` |
| When the GDD needs a deep dive | `docs/design/<topic>.md`, linked from the GDD | none |

## 6. Check

After scaffolding, list the created files to the user and state the next step (the
Phase 0 interview). `AGENTS.md` must stay under about 80 lines.
