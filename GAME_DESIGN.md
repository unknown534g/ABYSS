# ABYSS - Full Game Design

**Status:** approved working target. This document describes what the game should become, not what is already implemented.

## 1. Product vision

ABYSS is a multiplayer, cartoon underwater-themed exploration and creature-collection simulator/adventure. Players walk and run normally on walkable seabed paths and fantasy underwater islands; they do NOT swim or use underwater-swimming movement. They explore colorful regions, discover creatures, use capture tools, collect rewards, ride hoverboards for faster traversal, buy/unlock upgrades and gamepasses, and open new zones from a cheerful central hub.

The game must feel like the player is actively exploring and making decisions. It must not become a passive simulator or a menu-only collection game.

## 2. Core gameplay loop

1. Spawn in the colorful central hub.
2. Check missions, equipment, skills, hoverboard, and available worlds.
3. Choose an unlocked zone through a portal/gate and travel there.
4. Explore connected paths, landmarks, hidden pockets, and points of interest.
5. Find creatures using observation and skills such as Sonar.
6. Use a capture tool at the right moment. Different creatures may need different approaches.
7. Navigate walkable routes, jumps, paths, optional traversal challenges, tool cooldowns, and carrying capacity. No oxygen or swimming system.
8. Return to the hub.
9. Add discoveries to the collection, receive currency/rewards, complete quests, and upgrade.
10. Unlock new worlds and discover new creatures, mechanics, and secrets.

The first vertical slice should make this loop feel satisfying in the Shallows before content is expanded across every zone.

## 3. Visual identity and art direction

### Global style

- Stylized cartoon low-poly, not realistic.
- Strong readable silhouettes, deliberate shape language, rounded/beveled forms, controlled exaggeration, and handcrafted composition.
- Bright, inviting underwater colors with depth separation. Use turquoise/cyan water, warm sand, saturated coral accents, deep blues, and carefully placed glowing details.
- Soft stylized lighting, readable shadows, subtle underwater haze, controlled rays/caustics, bubbles, and particles. Effects must support readability rather than obscure the scene.
- Surfaces should feel authored: coherent materials, color variation, edge treatment, and deliberate prop placement.
- Build important visible props and creatures as Blender meshes or well-made modular kits. Do not present primitive blockouts as finished art.
- Avoid the generic AI-generated look: repeated asset clusters, random clutter, excessive glow, noisy colors, floating decoration without purpose, and generic symmetrical layouts.

### Quality references

Study polished Roblox worlds and interfaces for quality standards: clear navigation, strong landmarks, interesting negative space, well-composed vistas, readable interactions, responsive UI, and consistent art direction. Use references for design analysis only. Do not copy their maps, models, branding, names, or UI layouts.

### Build order for art

1. Establish an ABYSS visual bible: palette, materials, shape language, lighting, creature proportions, icon style, typography, and UI components.
2. Create a polished new hub prototype as the visual benchmark.
3. Create a polished Shallows prototype that matches the hub's art direction.
4. Create a UI prototype that visually belongs to the world.
5. Review screenshots and in-game camera views at normal play distance and mobile aspect ratios.
6. Only after the replacements are accepted, migrate/replace old environment art. Preserve backups.

### Environment rules

- Every zone must have a distinct macro silhouette, route structure, focal landmark, palette, flora, rock formations, and points of interest.
- Avoid flat empty floors and repeated decorations.
- Use layered foreground, midground, and distant silhouettes to create depth.
- Guide players with color, lighting, environmental framing, signage, and landmarks rather than cluttering the screen with arrows.
- Provide safe navigation and readable routes, while leaving optional hidden areas for discovery.
- Keep performance budgets in mind from the first asset.

### UI rules

The current basic coin/toast HUD is a prototype, not the finished UI.

Create a consistent cartoon UI system with:
- A compact main HUD for currency, active tool/skill, hoverboard boost/state, zone progress, and interaction hints.
- Inventory and collection book with clear creature cards, rarity treatment, discovery status, and useful sorting/filtering.
- Skills and equipment panels with stats, unlock requirements, and upgrade feedback.
- Zone selection with unlock requirements and clear zone identity.
- Quests/daily rewards, shop, trading, settings, and accessibility panels.
- Toasts, progress feedback, confirmations, errors, cooldown states, and tutorial prompts.
- Responsive layout for mouse/keyboard, touch, and controller where practical. Do not obscure important gameplay on mobile.
- Consistent typography, spacing, borders, icon style, button states, and color semantics.

## 4. World and zones

Six planned zones. They must be distinct environments rather than palette swaps.

| Zone | Visual identity | Gameplay identity |
|---|---|---|
| The Shallows | Bright starter reef, warm sand, colorful coral shelves, shallow caverns | Learn walking, hoverboard traversal, exploration, basic capture, and safe navigation |
| Coral Gardens | Dense sculpted coral towers, arches, gardens, and vivid schools of fish | Navigate branching coral routes and find creatures in cover |
| Kelp Forest | Tall stylized kelp columns, winding channels, filtered green light | Hidden paths, navigation challenges, sonar discovery |
| Sunken Ruins | Ancient submerged structures, broken plazas, statues, and treasure rooms | Environmental puzzles, exploration, and secrets |
| The Deep | Large dark-blue rock formations, glowing life, unusual silhouettes | More demanding gear and encounters |
| Abyssal Trench | Massive vertical scale, dramatic depth, rare bioluminescent forms | Endgame exploration, advanced challenges, rare discoveries |

Each zone needs: a recognizable entrance, central landmark, several exploration routes, a safe return/navigation method, unique creature set, distinct color identity, and at least one special gameplay feature.

## 5. Creatures and collection

Initial target: at least 24 distinctive creatures, roughly four per zone. This is a launch content target, not a limit.

Creature requirements:
- Unique silhouettes and readable animation/behavior.
- Clear habitat/zone and discovery method.
- Rarity and useful attributes.
- Size variants and optional mutations only where they add meaningful variety.
- Distinct capture difficulty or preferred tools for selected creatures.
- Collection book/gallery with discovery state, rarity, habitat, size/variants, and useful sorting.
- Duplicate handling, inventory capacity, and clear rewards.

Suggested rarity ladder: Common, Uncommon, Rare, Epic, Legendary, Mythic. Balance actual probabilities through testing. Ordinary discoveries should remain useful.

## 6. Skills and capture tools

Planned tool set:
- **Harpoon:** starter active capture tool. Easy to understand and responsive.
- **Capture Net:** alternate capture method suited to certain movement patterns or groups.
- **Abyss Trap:** placeable device for a timed or conditional capture opportunity.
- **Sonar:** reveals nearby creatures, points of interest, or hidden routes.
- **Shockwave:** area interaction/defense tool with clear cooldown and balanced limits.
- **Abyssal Core:** late-game special ability concept; define its role and balance before implementation.

Skills should unlock through meaningful play. Optional paid access may offer earlier access or convenience, but the complete core adventure must remain achievable without paying. All skill effects, cooldowns, captures, and rewards must be validated server-side.

## 7. Equipment and progression

Equipment categories:
- Walk/run movement upgrades and hoverboard tiers, handling, and boost.
- Movement speed, hoverboard handling/boost, storage capacity, and capture-tool effectiveness.
- Hoverboard styles, trails, acceleration, steering, braking, and boost.
- Capture tool capacity/effectiveness.
- Storage/carry capacity.
- Utility upgrades related to sonar or exploration.

Progression should have visible goals, understandable costs, and meaningful choices. Tune stats and prices through playtests, not arbitrary permanent assumptions. Later zones may require earned progression or suitable equipment, but avoid artificial paywalls.

## 8. Hub and social spaces

The hub should become a memorable, polished environment with a strong focal point and clear navigation. Planned areas:
- Central Plaza and spawn.
- Zone Gates / World Portals for the six regions.
- Trading Hub.
- Creature Gallery / display area.
- Skill Shop.
- Equipment Upgrade Shop.
- Social and party area.
- Quest board and tutorial area.

Each area needs its own visual identity and readable signage. Use custom meshes, landmarks, lighting, and deliberate composition. The hub should not look like a collection of generic Parts.

## 9. Interface and onboarding

Planned:
- Main HUD, currency, active tool/skill, hoverboard boost/state, zone progress, and interaction prompts.
- Inventory.
- Creature Collection Book/Gallery.
- Skills.
- Equipment/upgrades.
- Zone selection and unlock requirements.
- Quest log and daily rewards.
- Shop.
- Trading.
- Settings/accessibility.
- New-player tutorial and contextual prompts.

Onboarding should teach one action at a time: move/explore, locate a creature, capture it, return, view collection, and upgrade.

## 10. Economy and monetization

Use clear soft-currency rewards from exploration, captures, quests, and milestones. Add sinks such as equipment, skill unlocks, storage, and cosmetics.

Potential optional purchases:
- Cosmetic effects, skins, trails, emotes, and display themes.
- Convenience or progression accelerators.
- Optional skill bundles/early unlocks, provided equivalent core gameplay remains earnable by playing.
- Carefully balanced passes or products after the core game is fun.

Never invent product IDs or prices. Do not spend Robux, create/configure paid products, or publish monetization without explicit owner approval. Avoid deceptive urgency or paywalls that make free progression feel broken. Paid advantages must not destroy fair multiplayer interactions.

## 11. Quests, social, and multiplayer

- Beginner tutorial and milestone rewards.
- Daily quests and rewards.
- Zone discovery objectives.
- Creature collection milestones.
- Party/co-op exploration where useful.
- Trading with atomic server-side ownership validation and final confirmation by both players.
- Social hub and creature display options.

Prevent duplication, spoofed ownership, interrupted trades, and client-side reward manipulation.

## 12. Technical architecture

- Server-authoritative capture, currency, inventory, upgrades, unlocks, trades, and purchases.
- DataStore persistence with safe load/save, retry handling, autosave, and session-conflict protection.
- Strict validation and rate limits on client-to-server remotes.
- Data-driven configuration for creatures, zones, rarities, skills, equipment, and rewards.
- Clear separation between client presentation and server authority.
- Mobile-aware controls/UI, streaming, and optimized assets.
- Useful logging, error handling, and test harnesses that do not accidentally load separate module state and misrepresent live server state.
- Multiplayer tests, reconnects, save failures, and exploit-resistance checks before release.

## 13. Audio and atmosphere

Use original or properly licensed underwater ambience, distinct zone music, creature sounds, and short interaction feedback. Verify permissions and asset IDs. Sound should add atmosphere without masking important UI/audio cues.

## 14. Definition of done

A feature is not done because code was written. It is done only when:
1. It is implemented in the intended Roblox location.
2. It works in a Play test.
3. Server/client responsibilities and edge cases are checked.
4. Desktop and mobile implications are reviewed.
5. The tested result, limitations, and changed objects are recorded in PROJECT_STATE.md and TASKS.md.


## 15. Non-negotiable visual target

The visual source of truth is [STYLE_GUIDE.md](STYLE_GUIDE.md). ABYSS must remain a bright, playful, colorful, stylized cartoon underwater adventure with handcrafted low-poly worlds, expressive creatures, and friendly polished UI. Photorealism, generic primitive Part builds, dull placeholder maps, and unstyled UI are not acceptable final quality. Each visual milestone must be shown at real Roblox player scale and reviewed before expansion.


## 16. Owner's clarified core movement and simulator-style UX (overrides older swimming/dive wording)

The owner clarified that the game must **not use underwater swimming for player movement**. ABYSS keeps its underwater cartoon theme, but the world is built from walkable seabed paths, platforms, terraces, caves, ruins, fantasy islands, and other solid routes. The player uses normal Roblox-style walking and running. There is no swimming locomotion, no realistic underwater physics, and no oxygen/dive-timer system as a core mechanic. Creatures may swim/float as environmental NPCs; that does not mean players swim.

### Walking and exploration
- The default movement mode is walking/running on solid walkable ground.
- Zone gates/portals transport players between regions; avoid presenting this as a diving simulation.
- Design routes, ramps, bridges, platforms, caves, plazas, and landmarks for foot traversal.
- Keep jumps and traversal readable and fair. Do not create large empty flat floors.
- The underwater aesthetic comes from the scenery, palette, creatures, bubbles, light, coral, kelp, water/glass set dressing, and stylized atmosphere, not from making the avatar swim.

### Hoverboards
- Hoverboards are a major traversal and progression feature.
- Players can unlock, equip, customize, and ride hoverboards across walkable zones.
- Design clear handling, acceleration, braking, boost, turning, and dismount behavior. Keep the board slightly above ground and avoid underwater-swimming controls.
- Hoverboards can have different visual styles, trails, effects, and balanced performance tiers.
- Some boards may be earned with in-game currency/progression; optional premium boards can be offered as gamepass rewards only after the economy is balanced.
- Server validates ownership/unlocks. The client handles responsive riding presentation and effects.

### Simulator-style left navigation and shop UI
The interface should use a polished simulator-style vertical navigation rail on the **left side** of the screen, with colorful icon buttons and clear labels/tooltips. It is an original ABYSS design, not a copy of another game's UI.

Suggested left-side entries:
- Shop
- Gamepasses
- Hoverboards
- Inventory
- Collection
- Skills
- Zones/Worlds
- Quests
- Settings

Clicking a button opens a well-designed panel. The main gameplay view remains visible and uncluttered. On mobile, the rail should collapse into a compact, thumb-friendly expandable menu. Do not cover movement controls or the player's view.

### Gamepasses and purchases
- Include a dedicated Gamepasses panel reachable from the left navigation.
- Show each pass with a clear name, illustration/icon, exact benefits, and Roblox purchase prompt.
- Candidate pass concepts may include VIP cosmetics/title, coin multiplier, extra storage/equip slots, or an exclusive hoverboard skin/board. Balance all advantages so free players can still enjoy the full game.
- Do not invent GamePass IDs or prices. Configure real IDs only after owner approval.
- Verify pass ownership server-side before granting benefits. Never trust a client claim of ownership.
- Use platform purchase prompts and handle success/cancel/failure correctly. Do not use deceptive timers or pressure tactics.
- Treat Developer Products for consumables separately from Gamepasses; do not confuse the two.

### Design acceptance
The first visual slice must show a character walking on the seabed, then mounting/riding a hoverboard, entering a zone portal, and using the left-side menu. A screenshot or test of swimming is not an acceptance requirement. The owner must see the actual in-game behavior before the movement system and UI are considered approved.


## 17. Owner-directed world rebuild — overrides older prototype/migration wording

The owner has explicitly rejected the existing `Workspace.Lobby` and `Workspace.Prototype_Shallows`. They are legacy prototypes and are NOT the game's final map. The final environment must be newly designed and newly built, not a reskin or gradual decoration pass.

- Create a clean `Workspace.ABYSS_V2_World` hierarchy (or document a technically necessary equivalent) with a new `Hub` and all six new zone stages.
- Do not copy the existing Lobby or Shallows layout, geometry, composition, proportions, portal arrangement, or asset placement.
- The legacy map may be inspected only for compatibility facts and preserved as rollback/reference. Do not spend development time polishing or extending it.
- The NEW Hub is the intended final central lobby and v2 default spawn destination after its basic spawn/navigation test passes.
- Build every stage in `WORLD_REBUILD_SPEC.md`: The Shallows, Coral Gardens, Kelp Forest, Sunken Ruins, The Deep, and Abyssal Trench.
- Each stage must be a substantial playable area with an entrance, readable main route, optional discovery route, landmark, creature habitats, quest/objective point, safe exit/return route, and hoverboard-friendly paths.
- Each stage must have its own macro silhouette, path topology, elevation, landmark family, flora/architecture, and lighting identity. Six recolors of one map do not satisfy the design.
- Build the entire new world to the shared cartoon low-poly quality bar; don't leave five stages as empty blockouts while calling the world built.
- Keep the legacy world and backups intact until the owner explicitly approves cleanup. The new Hub and stages themselves do not require repeated per-step approval; build them autonomously and present actual in-game screenshots and Play-test evidence at meaningful milestones.
- The new loading screen must transition into the NEW Hub, never the rejected legacy Lobby.

The detailed build brief and acceptance criteria are in [WORLD_REBUILD_SPEC.md](WORLD_REBUILD_SPEC.md). Where an older section suggests waiting for prototype acceptance before even beginning the new stage construction, this owner directive takes precedence. Review is required before destructive cleanup/publication, not before creating the new world.
