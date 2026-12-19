# ABYSS

ABYSS is a multiplayer, colorful cartoon underwater-themed exploration and creature-collection simulator/adventure for Roblox. Players walk on the seabed, ride hoverboards, explore walkable zones, discover and capture creatures, and progress through simulator-style menus and upgrades.

The target is a **complete, polished Roblox game**, not a technical demo. Players prepare in a memorable hub, walk through distinct underwater-themed regions, ride hoverboards, discover and capture creatures, collect rewards, upgrade tools and boards, unlock zones, and play socially. Players do not swim underwater.

## Non-negotiable creative direction

- **Visual style:** polished stylized cartoon low-poly. Colorful, expressive, handcrafted, readable, and clearly non-photorealistic.
- **Quality bar:** professional Roblox experience quality. Study strong Roblox environment and UI design for layout, readability, pacing, and polish, but create an original ABYSS identity. Never copy another game's assets, maps, names, or UI.
- **No primitive final art:** plain cubes, default Parts, repeated cylinders, and obvious placeholder geometry are not final assets. Use Blender for important custom meshes and deliberate modular kits. Simple Parts are acceptable for invisible gameplay triggers and temporary blockouts only.
- **Distinct world design:** the six zones need different silhouettes, route structures, landmarks, creature ecosystems, and gameplay hooks, not six recolors of one terrain patch.
- **UI art direction:** coherent, attractive, readable cartoon UI with hierarchy, icons, responsive panels, clear feedback, and mobile-aware layout. The current basic HUD is only a placeholder.
- **Performance:** optimize meshes, textures, scripts, particles, streaming, and memory for desktop and mobile.

## Full-game target

- Six distinct regions: The Shallows, Coral Gardens, Kelp Forest, Sunken Ruins, The Deep, and Abyssal Trench.
- At least 24 distinctive creatures as an initial content target, with approximately four per region.
- Active capture gameplay with several tools/skills: Harpoon, Capture Net, Abyss Trap, Sonar, Shockwave, and a late-game Abyssal Core concept.
- Inventory, collection book/gallery, currencies, gear, upgrades, zone unlocks, quests, daily rewards, trading, multiplayer, onboarding, audio, settings, and mobile support.
- Server-authoritative capture, economy, inventory, progression, trading, and persistence.
- Optional monetization only after the free progression loop is enjoyable and complete. Never invent product IDs or publish/configure paid products without explicit owner approval.

## Current direction

The owner has said the current map, overall design, and UI quality are not acceptable. Treat existing world art and the basic HUD as prototypes, not as the final visual foundation. Preserve the existing work and backups. Build new visual prototypes alongside the existing map first, then replace old content only after the owner has reviewed and approved the replacement.

The capture code is early groundwork only. Its end-to-end success path has not yet been confirmed by the owner.

## Project documents

Read these before making a change:
1. `AGENTS.md` - contributor rules and quality bar.
2. `GAME_DESIGN.md` - full product and art direction.
3. `STYLE_GUIDE.md` - visual identity and asset acceptance.
4. `HOVERBOARD_SPEC.md` - hoverboard movement and progression contract.
5. `SIMULATOR_UI_SPEC.md` - simulator rail, Gamepasses, and UI panels.
6. `PROJECT_STATE.md` - recorded Roblox Studio state and evidence.
7. `TASKS.md` - full-game roadmap and current priorities.
8. `AI_WORKFLOW.md` - collaboration and handoff process.
9. `CURRENT_HANDOFF.md` - latest resume point.

## Development principles

- Build the game in coherent, testable milestones. Do not try to dump the whole game into one enormous untested script.
- Prioritize a high-quality visual vertical slice: hub + Shallows + one complete capture/progression loop + polished UI.
- Use Blender for hero environment props, coral/kelp kits, creatures, portals, and other visible assets where appropriate.
- Use reusable systems and data-driven content rather than duplicated scripts.
- Keep authoritative game state and rewards on the server.
- Preserve backups and current prototypes until replacements are accepted.
- The owner does not need to approve every ordinary implementation step. Continue through the planned milestones and report progress, but stop for explicit approval before publishing, spending Robux, configuring paid products, deleting backups, changing access, or uploading Roblox assets.
- Never put credentials or access tokens in this repository.

## Important integration boundary

The private GitHub repository is the shared written record. It does not automatically sync another AI's private fetch tool, a local VS Code folder, or the live Roblox Studio place. Claude may need the relevant brief pasted into its chat if its fetch integration cannot read this private repository. Do not claim synchronization unless it has actually been configured and tested.

## Resume point

The latest checkpoint is [CURRENT_HANDOFF.md](CURRENT_HANDOFF.md). Read it first when resuming work after an interrupted session or an AI usage-limit reset.


## Visual style contract

See [STYLE_GUIDE.md](STYLE_GUIDE.md) for the non-negotiable colorful cartoon art direction and visual acceptance gates. All assets, environments, creatures, and UI must be judged using actual renders and in-game screenshots, not descriptions alone.


## Core movement and UI clarification

Players walk/run on solid walkable terrain; there is no underwater swimming or oxygen/dive-timer gameplay. Hoverboards are a major traversal and progression feature. The UI uses a polished left-side simulator navigation rail with Shop, Gamepasses, Hoverboards, Inventory, Collection, Skills, Zones, Quests, and Settings. See GAME_DESIGN.md and STYLE_GUIDE.md for full requirements.


## New implementation specifications

- [HOVERBOARD_SPEC.md](HOVERBOARD_SPEC.md) - board movement, progression, UI, validation, and tests.
- [SIMULATOR_UI_SPEC.md](SIMULATOR_UI_SPEC.md) - left-side navigation rail, Gamepasses, Hoverboards, and all simulator panels.
