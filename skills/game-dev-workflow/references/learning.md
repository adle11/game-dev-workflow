# Learning notes

The user should understand every non-trivial system in their game well enough to change
it without the agent. Learning notes, written right after the code they explain, are
how that happens.

## Contents

1. When to write a note
2. Learning modes
3. Writing a note, step by step
4. Linking code
5. How to write well
6. Predict first (full mode)
7. "Let me do it"
8. Tracking understanding
9. Keeping notes current

---

## 1. When to write a note

Write one if **any** of these apply:

- A game-dev concept appears for the first time in this project (game loop, fixed
  timestep, collision response, state machine, pathfinding, object pooling, save
  system, ...).
- A technique was chosen over clear alternatives and the trade-off matters (e.g.
  tilemap collision vs physics bodies).
- The code does something a developer with the user's background would find surprising
  or would naturally do differently.
- The user asks "why/how does this work?" and the answer is worth keeping.

Do **not** write one for trivial changes, routine content, bug fixes without a new
concept, or a concept that already has a note in this game. Link the existing note
instead, and update it if the new code adds something.

## 2. Learning modes

The mode is set in the game's `AGENTS.md`; if not, the profile's default applies.

| Mode | Notes | Extra behaviour |
|---|---|---|
| `full` | Full form for every significant system. | Predict first (section 6); offer the "try it" exercise after writing the note. |
| `light` | Only for concepts new to this project **and** not covered in the knowledge base. Full form for foundation pieces (game loop, timestep, simulation/rendering split, save system); short form otherwise. | Short "why" comments in code at the relevant spot. |
| `off` | None. | Short "why" comments in code only. |

In `light` mode, when a concept is already in the knowledge base, a short game-specific
note that links the general one is enough.

## 3. Writing a note, step by step

1. **Check the knowledge base** (`$GAME_DEV_WORKFLOW_HOME/knowledge/README.md`). If the
   concept is there, do not repeat the general explanation: write only what is specific
   to this game and link the general note.
2. **Check `docs/learn/README.md`** for an existing note on the concept. Update it
   rather than writing a second one.
3. **Choose the form:** `assets/templates/learning-note.md` (full) or
   `assets/templates/learning-note-short.md` (short), per the mode.
4. **Number it:** next free `NNNN`, file name `docs/learn/NNNN-<concept>.md` (lowercase,
   hyphens: `0003-fixed-timestep.md`).
5. **Write it** from the real code just implemented (section 5).
6. **Add it to `docs/learn/README.md`** in suggested reading order (foundational
   concepts first, not necessarily by number), with understanding `unread`.
7. **Add a pointer in the code** at the key spot: a one-line comment with the reason
   and the note path (`// fixed step keeps physics stable at any frame rate; see docs/learn/0003-fixed-timestep.md`).
8. **List the note in the session's devlog entry.**

## 4. Linking code

Line numbers go stale within days. Link by **file and symbol**, plus the **commit**
the note was written against:

- `src/sim/loop.gd`, `func _physics_process` @ `a1b2c3d`
- `Assets/Scripts/Player/PlayerController.cs`, `PlayerController.HandleJump` @ `a1b2c3d`

If the commit does not exist yet (the note is written before committing), write the
note, commit code and note together, then fill in the hash in a follow-up edit, or leave
`@ (this commit)` and let the devlog entry name it.

Prototype notes keep their links after the prototype is deleted, because the
`prototype-final` tag keeps the commits reachable. Mark them `(prototype)` in the index.

## 5. How to write well

- **Use this game's code**, in small excerpts (5 to 20 lines), in execution order.
  Generic examples only where the concept section needs them.
- **Plain language first**, terms second: explain the idea, then name it.
- **Explain why before how.** The trade-off is what the user needs to change the code
  later.
- **The enterprise lens** follows the user's background from the profile: what this
  resembles, and exactly where the analogy breaks. Skip it if there is no honest
  analogy. `enterprise-to-games.md` has a starting set.
- **Pitfalls as symptoms:** "if the player jitters at high frame rates, check that
  movement runs in the fixed step". Symptoms are what the user will see.
- **"Try it" exercises** are small and safe: change one value, disable one line, observe.
  Say what to expect, so the result confirms or challenges understanding.
- **No invented sources or APIs.** Further reading only when the agent is confident
  the source exists; otherwise leave the section out. State uncertainty plainly.
- **Size:** full form is a 5-minute read (about 40 to 100 lines); short form about 20.
  If a note grows beyond that, it covers two concepts: split it.

## 6. Predict first (full mode)

Before implementing a significant system in `full` mode:

1. Explain the plan in a few sentences: what will be built and the main idea.
2. Ask the user one or two prediction questions, e.g. "what do you expect happens to
   the jump height if the frame rate halves?" or "where do you think this will break
   first?".
3. Implement.
4. Compare the prediction with what the code actually does, in the conversation and,
   if the gap was instructive, in the note's "How it works" or "Pitfalls" section.

Keep it short. If the user declines ("just build it"), skip it for this system.

## 7. "Let me do it"

In any mode, when the user says "let me do it" (or similar):

1. Write a **skeleton**: the structure, signatures, and `TODO` markers with hints that
   point at the concept, not at the answer ("TODO: advance the simulation in fixed
   steps; think about what happens to leftover time").
2. Let the user implement. Answer questions with hints first, answers second.
3. **Review** their attempt like a pair: what works, what will break and when, what the
   engine offers that they might not know.
4. Write the learning note afterwards, from their code.

## 8. Tracking understanding

`docs/learn/README.md` has an understanding column with three values:

| Value | Meaning |
|---|---|
| `unread` | The note exists; the user has not read it. |
| `read` | The user read it and follows the explanation. |
| `can change alone` | The user could modify or debug this system without the agent. |

**Only the user sets this column.** The agent sets new notes to `unread` and never
changes the value afterwards. It uses the column:

- at phase gates, it lists notes for systems touched in the phase that are below
  `can change alone`, and offers their "try it" exercises;
- when the user starts changing a system whose note is below `can change alone`, it
  offers the note, the exercise, or "let me do it".

## 9. Keeping notes current

- When code a note explains changes significantly, update the note and its commit
  reference in the same change. If the approach was replaced, mark the old note
  **superseded** with a link to the new one; do not delete it.
- When an understanding value is `can change alone` and the system changes
  significantly, mention it to the user; they decide whether to downgrade it.
- During the retrospective, notes that are general enough are drafted for the knowledge
  base (`evolution.md`).
