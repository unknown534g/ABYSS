# ABYSS — Complete World, Lobby & Stage Rebuild Specification

**Owner directive:** The current Lobby and Prototype_Shallows have been explicitly rejected. They are NOT the final map and must NOT be reused as the game's visual or layout foundation. Build an entirely new ABYSS world.

This is not a request for a small polish pass. It is a full redesign and rebuild of the playable environment: hub/lobby, world layout, all six stages, paths, landmarks, portals, habitats, and environmental set dressing.

## 1. What is rejected

The following existing content is legacy/reference only:
- `Workspace.Lobby`
- `Workspace.Prototype_Shallows`
- The existing old map layout, composition, geometry, and primitive visual language
- The 32-piece BLOCKOUT_Kelp setup and similar placeholder scatter

Do not copy their layout, geometry, proportions, prop placement, portal arrangement, or overall look. Do not extend them into the final environment. Do not spend time trying to make the rejected design acceptable with small edits.

They may be inspected only to understand the existing place hierarchy, spawn/script compatibility, and what must be preserved. Keep them intact as rollback/reference content until the new environment has been reviewed and accepted. Their existence must not block or delay the rebuild.

## 2. New world structure

Create a clean, separately organized world hierarchy in the same Roblox place:

```
Workspace
└── ABYSS_V2_World
    ├── Hub
    │   ├── SpawnAndPlaza
    │   ├── WorldGates
    │   ├── ShopsAndServices
    │   ├── HoverboardArea
    │   ├── CreatureGallery
    │   ├── QuestAndTutorialArea
    │   ├── PathsAndLandmarks
    │   └── Environment
    ├── Zones
    │   ├── 01_TheShallows
    │   ├── 02_CoralGardens
    │   ├── 03_KelpForest
    │   ├── 04_SunkenRuins
    │   ├── 05_TheDeep
    │   └── 06_AbyssalTrench
    └── SharedEnvironment
        ├── LightingAndAtmosphere
        ├── Navigation
        └── ReusableSetDressing
```

Adapt this hierarchy only when there is a concrete technical reason, and document the alternative. Keep all v2 map content isolated from the old hierarchy.

Use one place unless there is a verified reason to create separate places. Prefer a coherent single-place layout with portal/gate travel between zone regions, streaming-aware organization, and safe player spawn/return behavior. Do not invent destination place IDs.

## 3. The new Hub / Lobby

Design and build a brand-new central hub from scratch. It must be the visual benchmark for the rest of the game.

Required composition:
- A clear, welcoming central spawn plaza with strong composition.
- A memorable ABYSS landmark visible from the spawn point: for example, an enormous luminous pearl/reef tree/tide crystal sculpture with an original silhouette.
- Six distinct world gates arranged so the next destination and unlock state are obvious.
- A coherent ring or branching layout of services: Shop, Skills/Upgrade area, Quests/Tutorial, Creature Gallery, and social/trading space.
- A dedicated hoverboard station and an attractive safe test/riding loop.
- Distinct paths between every service; no arbitrary station pile.
- Layered elevation, bridges/terraces/ramps, framed views, custom architecture, sculpted rockwork, coral gardens, banners/signage, and deliberate lighting.
- Comfortable player scale and enough clear space for multiplayer gathering.
- Strong visual entry shot from the default camera and easy-to-understand navigation.

The hub must feel like a finished game destination, not a flat platform with booths or a recolor of the old Lobby.

## 4. Six fully designed stages / zones

Build every stage as a distinct playable environment. Each stage must have an entry/arrival space, a readable main route, at least one optional side route or discovery pocket, a focal landmark, creature habitats/spawn areas, a quest or gameplay point of interest, a return route/exit, and safe hoverboard-friendly paths.

### Stage 1 — The Shallows
- Bright starter reef, warm sand, vivid turquoise water/sky treatment.
- Sculpted reef shelves, colorful coral clusters, sandy paths, rock arches, coves, small islands, and tide pools.
- Signature landmark: an original giant shell beacon or reef arch visible from the entrance.
- Wide easy-to-follow beginner route, one or more branching discovery pockets, simple capture tutorial habitat.
- Friendly visual tone and clear player sightlines.

### Stage 2 — Coral Gardens
- Dense sculptural coral towers, layered terraces, bridges, coral arches, and garden-like paths.
- Strong coral pink/orange/yellow/purple/cyan accents balanced with turquoise and teal.
- Distinct large landmark such as a crown-shaped coral cathedral or spiral reef tower.
- Branching paths and hidden creature pockets without confusing navigation.

### Stage 3 — Kelp Forest
- Tall stylized kelp columns and oversized leaf silhouettes framing winding paths.
- Raised roots, forest clearings, bridges, and filtered green/turquoise lighting.
- Readable routes through dense scenery; do not obscure the player or make a maze of repeated ribbons.
- Hidden discovery pockets and sonar-focused points of interest.

### Stage 4 — Sunken Ruins
- Ancient, stylized architecture: broken plazas, arches, stairways, statues, columns, and treasure chambers.
- Deliberate architectural language, not generic rectangular buildings.
- Distinct landmark visible across the stage, such as a giant cracked shell-temple or pearl observatory.
- Environmental puzzles, quest locations, and secret side rooms.

### Stage 5 — The Deep
- Dramatic dark-blue/teal environment that remains colorful, readable, and inviting rather than gloomy.
- Large sculpted rocks, luminous coral/fungi-like flora, glowing pathways, suspended bridges, and strong scale contrast.
- Controlled bioluminescence with readable navigation and safe walkable ground.
- More challenging capture habitats and exploration routes.

### Stage 6 — Abyssal Trench
- Memorable endgame environment with dramatic vertical composition and massive scale.
- Trench edges, layered platforms, safe bridges, luminous arches, ancient structures, and striking silhouettes.
- Deep violet/indigo/cyan glow balanced by warm accents so the environment remains legible.
- Rare creature habitats, endgame objectives, and an unmistakable final-stage landmark.

These are not six palette swaps. Each stage must have different macro silhouette, path topology, elevation rhythm, landmarks, prop families, flora, and lighting treatment while preserving the shared ABYSS cartoon identity.

## 5. Stage progression and navigation

- The hub is the central home for the entire game.
- Each of the six stages has a clear gate/portal, name, icon, identity, and unlock requirement.
- Build the intended progression in the order above. Early regions introduce mechanics; later stages add complexity and rewards.
- A stage should not be a single hallway or a small decorated square. It needs enough playable space and points of interest to support exploration.
- Each stage needs at minimum: entry, main route, landmark encounter area, side discovery route, creature habitats, quest/objective point, reward/return route.
- Build navigation using architecture, color blocking, landmarks, path lighting, and subtle signage rather than cluttering the screen with arrows.
- The player always walks/runs on solid ground. No swimming locomotion, oxygen meters, realistic underwater physics, or dive timers.
- Hoverboards must be able to traverse the intended paths without snagging on excessive clutter, tiny gaps, sharp collision traps, or low ceilings.

## 6. Visual quality bar

All work must follow `STYLE_GUIDE.md`. More specific acceptance checks:
- Use handcrafted Blender meshes for signature landmarks, portals, coral, rock arches, ruins, kelp, and hero props.
- Avoid primitive Part builds as visible final art. Simple invisible collision/support parts are acceptable; decorative hero forms must be modeled.
- Build coherent material families and a consistent palette. Each zone may vary the accent colors but should remain recognizably ABYSS.
- Use deliberate foreground/midground/background composition.
- Include visual depth and scale changes; do not fill empty spaces with repeated clutter.
- Use thoughtful route widths and spacing for one player and multiplayer groups.
- Ensure all major landmarks are recognizable from normal Roblox camera distance.
- Keep effects restrained and preserve visibility/readability.
- Optimize geometry, collisions, lights, particles, and streaming from the start.
- Do not use purchased/copied game art or recreate Pet Simulator 99's exact map/UI. Use it only as a broad quality benchmark if relevant.

## 7. Build and delivery workflow

1. Preserve the old environment. Create `ABYSS_V2_World` separately.
2. Finish/verify the existing ArtKit_v2 assets. Do not rebuild valid v2 files and do not call the first kit final if the renders expose weak shapes.
3. Build the new hub and Shallows to a genuinely high visual standard before mass-producing later stages.
4. Use this hub/Shallows pair to lock scale, palette, materials, lighting, path language, and asset density.
5. Once that visual standard is established, build the remaining four stages to the same quality. Do not leave them as blockouts.
6. Implement stage gates, spawn/return behavior, and progression links.
7. Test walking and hoverboard movement through every main route.
8. Test first join, spawn, loading-screen fade into the new hub, all six gates, and return to hub.
9. Capture actual Roblox Studio screenshots for the hub wide view, spawn approach, each zone entrance, representative stage interiors, and player-scale paths.
10. Update `TASKS.md`, `PROJECT_STATE.md`, `CURRENT_HANDOFF.md`, and `implementation/v2/STATUS.md` with verified progress and evidence.

## 8. Acceptance criteria

The new world is not accepted as complete until:
- The old Lobby and old Shallows are clearly separate and not used as final content.
- The new Hub is built and is the default spawn destination.
- All six distinct stages exist in the new world hierarchy and are navigable.
- Each stage has its own visual identity, landmark, routes, creature habitats, quest/objective location, and exit/return route.
- Important visible assets are custom, polished cartoon low-poly meshes, not primitive placeholders.
- Walkable surfaces, collision, boundaries, spawn points, gates, and hoverboard routes work.
- The loading screen transitions into the new hub, not the rejected old Lobby.
- Actual Studio screenshots and Play-test results are recorded.
- Old map and backups remain recoverable until explicit owner approval to remove them.

Never describe the legacy Lobby/Prototype_Shallows as the planned final map. Never mark a zone complete from a Studio hierarchy listing alone; inspect the rendered game at player scale and test navigation.


## OWNER OVERRIDE — MODERN SIMULATOR HUB (2026-12-20)

The owner has explicitly rejected the portal-plaza / 2019 simulator lobby direction. The current authoritative Hub design is in `MODERN_SIMULATOR_VISUAL_SPEC.md`, and the immediate executable sequence is in `CLAUDE_TASK.md`.

**No portal pads, portal arches, six-portal rings, empty service pads, or primitive blockout architecture.** Build a connected, polished simulator town with custom buildings, a strong landmark, integrated shop, hoverboard showroom and ride loop, creature gallery, upgrades, quests, environmental habitats, and six physical zone routes/transport transitions. Pet Simulator 99 is a broad quality benchmark only; do not copy its distinctive content or layout.

This owner override supersedes conflicting older wording in this document and in `WORLD_REBUILD_SPEC.md`, `STYLE_GUIDE.md`, `GAME_DESIGN.md`, `TASKS.md`, and previous handoffs. Read `CLAUDE_TASK.md` first on resume.
