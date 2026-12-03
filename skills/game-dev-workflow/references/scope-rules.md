# Scope rules

Scope is the most common reason solo games are never finished. These rules keep it
visible and deliberate.

## Scope tiers

| Tier | Rough size | Typical shape |
|---|---|---|
| S | Up to about 2 weeks of work | One mechanic, one screen or a handful of levels, no progression system. Jams, experiments, toys. |
| M | Up to about 6 months | One core loop with a few supporting systems, a modest amount of content, one platform. |
| L | Longer | Several interlocking systems, lots of content, or several platforms. Rarely a good first project. |

The tier sets the track (`phases.md`). Pick it from the work, not from the wish: list
what the game needs, then check the scope multipliers below.

## Scope multipliers

Each of these can turn a small game into a large one. If the pitch contains one,
say so in Phase 0 and ask whether it is essential to the core loop.

- **Online multiplayer:** networking, latency, synchronisation, servers, cheating.
- **Procedural generation:** easy to start, hard to make consistently good.
- **Story and dialogue:** writing, branching, voice, localisation of large text volumes.
- **Many content types:** each new enemy, item or level type needs design, assets,
  balancing and testing.
- **Long progression:** save systems, balancing over hours, unlocks, economy.
- **Physics-driven gameplay:** emergent bugs, hard to tune.
- **Several platforms:** input schemes, performance targets, certification, store rules.
- **User-generated content:** editors, sharing, moderation.
- **Localisation:** text everywhere, layout for longer languages, fonts.

## One in, one out

Every new feature must displace another or go on the cut list (rule 4).

When the user proposes a feature:

1. Ask which pillar it serves. If none, suggest the cut list.
2. Ask what it displaces. If nothing, it goes on the cut list with a "bring back if..."
   condition, unless the user decides otherwise (a recorded rule exception).
3. If it is accepted, update the GDD and the prioritised list.

Not new features: bug fixes, and changes that come directly from playtest findings.
Anything that adds content, a mechanic or a system is.

## The cut list

`docs/cut-list.md` records features deliberately deferred or dropped: the feature, why,
the date, and a **"bring back if..."** condition (e.g. "if playtesters finish the game
in under an hour"). It is not a wishlist; it is a record of decisions.

- Review it at every phase gate. Bring items back only if their condition is met and
  something else is displaced.
- At the end of Phase 4, everything that is not shipping must be on it.

## When to cut

Cut, or move to the cut list, when:

- the current phase is past its timebox and the item is not needed for the exit criteria;
- the item serves no pillar;
- playtests show players do not notice or use it;
- it needs a new system for a small amount of content.

Prefer cutting breadth (fewer levels, enemy types, items) over cutting quality of the
core loop.

## Changing the tier

A tier change is a scope decision: record it in the devlog, update the pitch and
`status.md`, and switch tracks if needed. Moving from S to M usually means the
prototype should not be promoted after all.
