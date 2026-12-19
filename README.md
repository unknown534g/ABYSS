# ABYSS

ABYSS is a multiplayer underwater exploration and creature-collection game for Roblox.

Players dive into distinct underwater regions, explore, use skills to discover and capture creatures, collect rewards, improve their diving equipment, and unlock deeper areas. The goal is to make exploration and player decisions feel active and rewarding, rather than turning the game into a passive simulator.

## Creative direction

- **Visual style:** polished stylized cartoon low-poly. The world should feel colorful, readable, playful, and handcrafted, never photorealistic.
- **Quality bar:** aim for the visual polish and clarity players expect from leading Roblox experiences, while keeping ABYSS's own identity. Do not copy another game's maps, assets, names, or UI.
- **World:** each zone needs its own silhouette, landmarks, palette, environmental storytelling, and gameplay identity.
- **Performance:** optimize meshes, effects, scripts, and streaming for Roblox, including mobile devices.

## Project documents

Read these before making a change:

1. [AGENTS.md](AGENTS.md) - rules for any AI or human contributor.
2. [GAME_DESIGN.md](GAME_DESIGN.md) - intended game design and creative direction.
3. [PROJECT_STATE.md](PROJECT_STATE.md) - what is currently known to exist in Roblox Studio.
4. [TASKS.md](TASKS.md) - implementation priorities and current handoff.
5. [AI_WORKFLOW.md](AI_WORKFLOW.md) - collaboration and context-sharing process.

## Current status

ABYSS is in the prototype stage. There is an existing Shallows environment prototype and a small set of custom coral-rock meshes, but the complete lobby, creature gameplay loop, UI, progression, and supporting systems are not finished. See [PROJECT_STATE.md](PROJECT_STATE.md) for the latest recorded details.

**Important:** these documents are a shared source of project context. They do not automatically synchronize Roblox Studio, a local VS Code folder, or different AI assistants. A contributor must only report changes that were actually made and tested.

## Development principles

- Build a small, polished, playable slice before expanding every system.
- Prefer reusable systems and data-driven content over duplicated scripts.
- Keep authoritative gameplay and economy decisions on the server.
- Preserve backups. Never delete or overwrite existing work without checking it first.
- Do not publish the Roblox experience, spend Robux, create paid products, or upload new assets without the owner's explicit approval.
- Never put passwords, access tokens, private keys, or other credentials in this repository.
