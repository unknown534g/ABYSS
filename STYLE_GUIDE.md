# ABYSS - Visual Style Guide and Acceptance Standard

This document is the visual source of truth for every AI contributor, artist, and developer. It defines the desired direction and the checks required before a visual milestone is accepted.

## 1. The target in one sentence

**A bright, playful, colorful, polished cartoon underwater adventure with handcrafted low-poly worlds, expressive creatures, and friendly game UI.**

It must feel like a finished, inviting Roblox adventure. It must not look realistic, gloomy, generic, empty, unfinished, or like a pile of primitive Parts.

## 2. World and environment style

### Shape language
- Use readable, expressive silhouettes and deliberately exaggerated proportions.
- Favor rounded, sculpted, chunky forms with tasteful low-poly facets.
- Create layered compositions with foreground, midground, and distant landmarks.
- Use custom Blender meshes for visible hero props, coral, kelp, rocks, architecture, portals, and other repeated art assets.
- Keep meshes efficient, but never destroy the silhouette just to hit an arbitrary triangle number.
- Avoid identical repeated props, perfect symmetry, uniform spacing, and obvious procedural repetition.

### Color and lighting
- The world should be colorful and bright, with turquoise/cyan underwater atmosphere, clear depth separation, saturated coral accents, and readable environments.
- Use coordinated coral colors such as coral pink, orange, yellow, purple, and cyan; greens for kelp; teal and warm sand tones for rock/architecture where appropriate.
- Use soft, appealing lighting and subtle atmospheric effects. Glow, bloom, particles, and rays should be controlled and never wash out the scene.
- Keep paths, interactables, creatures, and landmarks easy to see.
- Each zone needs its own recognizable palette variation while retaining the shared ABYSS identity.

### Environmental composition
- Every play space needs a strong focal landmark, interesting routes, visual rhythm, and useful points of interest.
- Avoid large empty floors, repetitive decoration scatter, random clutter, and flat terrain with only recolored props.
- Use arches, caves, coral shelves, kelp corridors, ruins, depth changes, and framed vistas to make exploration interesting.
- Make the route understandable without turning the screen into arrows and markers.
- Important navigation cues should be visible at normal player camera distance.

## 3. Creature style

- Creatures must be expressive, cute or intriguing, and immediately recognizable by silhouette.
- Use stylized proportions, clear eyes/features where appropriate, appealing color blocking, and simple readable animation.
- Each creature needs a distinct identity. Do not recolor the same base mesh twenty-four times and call them unique.
- Creature animation may include swimming, hovering, idle behavior, alertness, escape, and capture feedback. Player locomotion is walking/running on solid paths, with optional hoverboard riding, never underwater swimming.
- Match creature scale and colors to its habitat.

## 4. UI style

The existing CoinLabel and ToastLabel are placeholders, not the final UI direction.

The finished UI should be:
- Colorful, friendly, polished, consistent, and easy to understand.
- Built from a reusable design system: typography, spacing, rounded corners, borders, shadows, icons, color roles, button states, panel behavior, and transitions.
- Clear at a glance, without covering too much of the world.
- Responsive for desktop and mobile, with touch-friendly hit targets.
- Consistent with the world art, not a generic grey admin dashboard.
- Equipped with clear feedback for success, failure, cooldowns, locked content, rewards, and progression.

Required screen designs include the main HUD, inventory, collection book, skills, equipment/upgrades, zone selection, quests/daily rewards, shop, trading, settings, and tutorial/onboarding.

## 5. Playability is part of the visual style

A beautiful static map is not enough. Each environment and UI milestone must support actual player behavior.

- The player should understand where to go and what can be interacted with.
- Important objects need readable affordances and responsive feedback.
- Exploration should reward curiosity with routes, hidden pockets, creatures, and discoveries.
- Movement and capture should feel responsive, with appropriate animations, sound/visual feedback, and cooldown communication.
- The world must work at normal gameplay camera distances, not only in a close-up Blender render.

## 6. Visual acceptance gates

Do not call a visual milestone complete until the owner can inspect evidence.

### Blender asset-kit gate
Provide:
- Blender scene screenshot.
- Individual close-up previews from multiple angles.
- Full-kit presentation render.
- Actual triangle counts and material/palette hex codes.
- Exact .blend and export paths.
- Confirmation that the original kit and recovered assets remain intact.

### Roblox environment gate
Provide:
- In-game screenshots from the actual player camera at normal gameplay distance.
- A wide overview and several ground-level/route views.
- Evidence of focal landmarks, route readability, prop scale, and creature scale.
- Performance/part/mesh summary and any known limitations.
- Confirmation the new prototype is side-by-side with old content and did not overwrite it.

### UI gate
Provide:
- Screenshots of every important screen.
- Desktop and mobile-sized layouts.
- Examples of open, closed, selected, disabled, locked, success, and error states.
- A short Play-mode demonstration of the key interactions.
- Confirmation that UI scales properly and does not obstruct gameplay.

### Owner review
- The owner reviews the actual images/video and gameplay, not just a description.
- If the visual result does not clearly meet this guide, revise it before expanding content.
- Never interpret silence as approval to upload assets or replace the old map.
- Approval of a Blender render is not automatically approval to upload the asset to Roblox; obtain explicit upload approval.

## 7. Red flags that require revision

- Realistic/photorealistic art direction.
- Plain cube clusters or default Parts used as final visible assets.
- Generic, overly procedural or repeated shapes.
- Dull, muddy, or overly dark colors without a clear zone purpose.
- Excessive bloom/glow or particles that obscure the scene.
- Flat, empty environments with no memorable landmark or routes.
- Creatures that are simple recolors with no distinctive silhouette.
- UI that resembles an unstyled admin panel or obscures the game.
- Assets that look good only in a close render but are unreadable at player scale.
- Claims that an asset is in Roblox when it only exists in a local Blender file.

## 8. Required workflow

1. Build a small number of high-quality representative assets.
2. Review their silhouettes and materials at close and gameplay scale.
3. Build one playable environment slice and a cohesive UI sample.
4. Review the actual Roblox Play-mode result.
5. Refine the art direction before scaling to six zones and 24+ creatures.
6. Reuse the accepted style system consistently across the complete game.

The quality bar applies to the complete game, not just the first zone.


## 9. Player movement and simulator UI direction

### Player locomotion
- Players walk and run normally on solid, walkable seabed paths and fantasy underwater terrain.
- Do not implement underwater swimming movement, swim animations for the player, oxygen meters, or realistic underwater physics as core mechanics.
- Creatures may swim/float as NPCs.
- Hoverboards are a signature traversal feature. They ride above walkable ground and need polished acceleration, steering, boost, braking, idle, mount, and dismount animations/effects.

### Left-side simulator navigation
- Use a colorful, polished vertical navigation rail on the left side of the screen.
- Include clear icon buttons for Shop, Gamepasses, Hoverboards, Inventory, Collection, Skills, Zones/Worlds, Quests, and Settings.
- Panels should open cleanly without obscuring too much of the world.
- On mobile, collapse the rail into a thumb-friendly expandable menu.
- Keep gameplay controls and key world interactions unobstructed.

### Gamepass panel
- A dedicated Gamepasses button belongs in the left navigation.
- Gamepass cards must show the exact benefit and a clear Roblox purchase prompt.
- Example concepts: VIP cosmetic/title, coin boost, extra storage/equip slots, exclusive hoverboard appearance.
- Do not hard-code fake pass IDs or prices; verify ownership on the server and keep a meaningful free progression path.
- Never use deceptive timers, confusing purchase buttons, or manipulative pressure.

### Required style review
Review screenshots of the player walking, riding a hoverboard, opening the left menu, and viewing the Gamepasses panel. Judge at actual gameplay scale on desktop and a mobile layout.


## 9. Mandatory full-world rebuild and legacy-map rejection

The owner has explicitly rejected the current Lobby and Shallows map. They are NOT the final environment. This is a complete redesign requirement.

- Never treat `Workspace.Lobby` or `Workspace.Prototype_Shallows` as the target environment.
- Do not copy their layout, geometry, composition, portal placement, proportions, terrain design, or prop arrangement.
- Do not make a new map by merely renaming, recoloring, decorating, or expanding the old map.
- Preserve the old environment unchanged as legacy rollback/reference material. Its preservation is not permission to use it as final content.
- Build a completely new central Hub/Lobby and all six stages in `WORLD_REBUILD_SPEC.md`.
- The new Hub must have a recognizable visual centerpiece, a composed spawn vista, readable six-gate navigation, distinct services, a hoverboard area, layered architecture, and carefully designed paths.
- Each of the six stages must have its own macro silhouette, path network, elevation rhythm, environment art families, signature landmark, creature habitats, points of interest, and return route.
- Use custom Blender meshes for visible hero assets, architecture, portals, coral, rock, kelp, and signature props. Simple Parts may be used for invisible collision/support, but not as the visible final design for major art.
- Avoid filler decoration. Every repeated asset family must have controlled variation in scale, rotation, silhouette, and placement. Compose the world intentionally from foreground, midground, and distant focal points.
- Capture actual Roblox Play-mode screenshots at normal player scale. A screenshot from Blender alone, a Studio hierarchy listing, or a distant aerial-only view is not sufficient proof of quality.
- The loading screen must lead into the new Hub. It must not reveal or spawn players into the rejected legacy Lobby.
- Do not stop all development to wait for aesthetic approval of every asset. Build the new world autonomously, run visual and gameplay checks, and present representative evidence at meaningful milestones. Only destructive cleanup of the legacy map, publishing, or irreversible external actions require explicit approval.


## Owner override — Hub design (2026-12-20)

For the current Hub, follow `MODERN_SIMULATOR_VISUAL_SPEC.md`. The owner rejects portal pads, portal arches, six-portal rings, and generic 2019 simulator lobbies. Use a connected modern simulator town with custom buildings and physical zone routes. This overrides earlier references in this guide to portal architecture for the Hub. Pet Simulator 99 is a broad quality benchmark only; do not copy its map, assets, branding, or UI.
