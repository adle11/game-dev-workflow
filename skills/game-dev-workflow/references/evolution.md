# Evolution: improving the workflow

Lessons from each game improve this skill and the cross-project knowledge base. This
happens in two places, so that a game session never writes outside its own repository.

| Where | What happens |
|---|---|
| **Game session** (in a game's repository) | Proposals and promotion drafts are written into the game's `docs/`. |
| **Framework session** (in the framework repository, `$GAME_DEV_WORKFLOW_HOME`) | Proposals are reviewed with the user and applied to the skill and `knowledge/`. |

---

## In a game session

### Proposals

When something in the workflow did not fit (a rule that got in the way, a missing
checklist item, an exit criterion that was too loose), add an item to
`docs/framework-proposals.md`:

- **date**;
- **type:** rule / exit criterion / checklist / template / learning path / other;
- **proposed change:** specific enough to apply ("add 'input rebinding tested' to the
  Phase 5 exit criteria"), not a complaint ("Phase 5 is weak");
- **reason:** what happened in this game;
- **status:** `open`.

Add proposals when they come up, not only at the retrospective. Do not edit the skill.

### Promotion drafts

During the retrospective, or when the user asks, pick learning notes that are general
enough to help in other games. For each, write a game-agnostic draft in
`docs/retro/promote/<concept>.md` from `assets/templates/knowledge-note.md`:

- remove game-specific names, code paths and commits;
- keep the general idea, variants, enterprise lens and pitfalls;
- under "Examples from games", link this game's note (repository name and note path).

If the knowledge base already has the concept, write the draft as additions to the
existing note instead.

---

## In a framework session

Run this when the user asks to apply proposals, e.g. "apply the proposals from
<game>". The framework repository is the working directory; writing to the skill and
`knowledge/` is allowed here.

### Applying proposals

1. **Collect:** ask the user for the game repositories to read (paths). Read the `open`
   items in each `docs/framework-proposals.md`.
2. **Group:** merge duplicates across games; note conflicting proposals.
3. **Review with the user**, one item at a time: show the proposed change as a concrete
   edit to a specific file, with the reason. The user approves, changes or rejects it.
4. **Apply** approved edits. Keep the skill's own rules:
   - every rule keeps a reason;
   - `SKILL.md` stays under 150 lines; detail goes into `references/`;
   - no agent product names, tool names, absolute paths or personal details
     (run `tests/check-portability`).
5. **Record:** add an entry to `CHANGELOG.md` listing the changes and the games they
   came from.
6. **Close the loop:** tell the user which proposals were applied or rejected, so the
   game's `docs/framework-proposals.md` can be updated. Update those files directly
   only if the user asks.

### Promoting notes

1. Read the drafts in each game's `docs/retro/promote/`.
2. For each, check `knowledge/README.md`:
   - **new concept:** create `knowledge/<concept>.md` from the draft;
   - **existing concept:** merge the new material into the existing note (new
     variants, pitfalls, examples); do not create a second note.
3. Check the result is game-agnostic and makes no claims the agent is unsure of.
4. Update the index in `knowledge/README.md` (concept, note, tags, games it was
   promoted from).
5. Record the promotions in `CHANGELOG.md`.

### After applying

- Run the scenarios in `tests/trigger-scenarios.md` if `SKILL.md`, the phases or the
  rules changed.
- Offer to commit, with a message that names the source games.
