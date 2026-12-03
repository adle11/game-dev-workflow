# Coding conventions: <game title>

<!-- Written in Phase 2 (tier S: Build), right after the engine and language ADR is
     accepted, before foundation code. Based on the stack's official guidance; keep it
     to a page or two. Rules: references/code-quality.md. -->

- **Stack:** <engine and version, language and version>; see [ADR-0001](decisions/ADR-0001-engine.md)
- **Based on:** <official style guide(s) and engine documentation used>
- **Last updated:** <YYYY-MM-DD>

## Tooling

| Purpose | Tool | Command |
|---|---|---|
| Format | <tool> | `<command>` |
| Lint | <tool> | `<command>` |
| Test | <tool> | `<command>` |

<If the stack has no standard formatter or linter, say so; the self-review covers it.>

## Naming

| Thing | Convention | Example |
|---|---|---|
| Files | | |
| Types / classes | | |
| Functions / methods | | |
| Variables | | |
| Constants | | |
| Signals / events | | |
| Scenes / prefabs / assets | | |

## Project structure

<Where scenes, scripts, data files, assets and tests live; engine idioms followed.>

## Code

- **Functions:** <size and purpose guidance for this stack>
- **Comments:** why, not what; one line at the spot; longer explanations in `docs/learn/`.
- **Errors:** <how errors are handled and logged in the game loop>
- **Tuning values:** in `<data folder>`, format `<format>`; no literals for balance values.
- **Communication between objects:** <engine idiom: signals, events, direct references; when to use which>
- **Reuse:** extract on the third real case, not before.

## Engine-specific rules

- <rule>: <reason>

## Deviations from the official guide

| Rule in the guide | Our rule | Reason |
|---|---|---|
| | | |
