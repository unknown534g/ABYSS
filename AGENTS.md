# QuipClub — Contributor Rules

These rules apply to Claude, ChatGPT, other coding agents, and human contributors on the `game/quipclub-ui-party` branch.

## Source of truth
Read `CLAUDE_TASK.md` first, then the QuipClub documents it lists. The old ABYSS documents and `implementation/v2` source are legacy and are not active product requirements. Never follow old underwater, simulator, creature, hoverboard, Blender, or map instructions.

## Product constraints
- QuipClub is a UI-only multiplayer social party game.
- 2–8 players per server session.
- No character movement, playable 3D world, map, terrain, or Blender pipeline.
- The full experience is presented through an original, responsive 2D ScreenGui.
- Build one excellent vertical slice: lobby + Guess My Answer + synchronized reveal + scoring + replay.

## Implementation standards
- Use Luau with clear client/server/shared separation.
- Keep authoritative game state, answer validation, phase timing, scoring, player eligibility, and host permissions on the server.
- Treat all client requests as untrusted. Validate player membership, session phase, answer IDs, request frequency, and host authority.
- Use data-driven question packs and mode definitions.
- Use typed Luau annotations where practical, small single-purpose modules, and meaningful error handling.
- Avoid giant scripts. Avoid duplicate RemoteEvents and unnecessary remotes.
- Keep the client as presentation and input only. Never let a client award points or reveal private answers.
- Use a single state-machine/session service for the first mode, rather than inventing a broad framework.
- No production DataStores in the first vertical slice. Add persistence only after explicit design and testing.

## UI quality
- Do not ship default Roblox buttons, unstyled Frames, text-only menus, or placeholder panels.
- Follow `UI_DESIGN_SYSTEM.md` for colors, typography, spacing, hierarchy, motion, and component states.
- Design for desktop, tablet, and phone. Use constraints and layout objects; do not rely on fixed pixel positioning alone.
- Ensure all text is readable, contrast is sufficient, buttons have visible hover/pressed/disabled/focus states, and navigation works with mouse, touch, and gamepad.
- Motion should communicate transitions, never block input, and respect a reduced-motion option.
- Do not use color as the only status indicator.

## Safety and privacy
- Follow `CONTENT_SAFETY.md`.
- Start with curated, age-appropriate prompts. No user-authored text or free-text chat in the MVP.
- Do not ask for real names, contact details, school names, locations, passwords, or other personal information.
- No humiliating, bullying, sexual, discriminatory, dangerous, or sensitive-trait prompts.
- Provide skip/report affordances for unsuitable prompts if content packs expand.

## Studio and asset safety
- Verify the active place ID before Studio changes.
- Back up the entire ABYSS place locally before clearing it.
- Clear only the active ABYSS place's game content. Do not delete local source files, source art, FBX files, backups, or unrelated Roblox account assets.
- Never publish to the old ABYSS place/universe. It is a legacy container only.
- Save a separate local QuipClub place file. A new Roblox experience must be selected before any publish, and publishing requires owner approval.
- Never spend Robux or use paid assets/services without explicit owner approval.

## Collaboration
- Only one agent may write to the live Studio session at a time.
- Parallel reviews may read docs or review code, but they must not concurrently edit Studio or the same source files.
- Keep Git changes on the current QuipClub branch. Do not commit unrelated ABYSS work.
- At each milestone, report exact files and instances changed, tests run, screenshots/evidence captured, known issues, and next milestone.
- Do not claim completion from code generation alone.
