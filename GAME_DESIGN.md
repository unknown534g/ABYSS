# ABYSS - Game Design

**Status:** working design target, not a statement that these features are implemented.

## 1. Core fantasy

The player is an explorer descending into a mysterious underwater world. Each dive should offer discovery, movement, decisions, and opportunities to use skills. Players return to the hub with creatures and rewards, improve their equipment, and gain access to more dangerous and unusual regions.

The experience should support solo play and multiplayer sessions, with social moments such as showing collections, trading, and exploring together.

## 2. Core gameplay loop

1. Prepare in the central lobby.
2. Choose an unlocked diving region.
3. Explore the environment and find creatures, points of interest, and resources.
4. Use the appropriate skill or capture tool to interact with creatures.
5. Manage the dive, including equipment limits and oxygen or other zone hazards where appropriate.
6. Return to the lobby with collected rewards.
7. Add discoveries to the collection, earn currency, and upgrade skills or equipment.
8. Unlock the next region and repeat with new mechanics and discoveries.

The first playable milestone should make this loop fun in the Shallows before the team builds all six zones.

## 3. World and zones

The six planned zones should have clearly different geometry, atmosphere, colors, landmarks, creatures, and gameplay.

| Zone | Identity | Intended gameplay |
|---|---|---|
| The Shallows | Bright starter reef, warm sand, friendly coral | Learn movement, exploration, and basic capture |
| Coral Gardens | Dense, colorful coral formations | Navigate routes and find creatures among cover |
| Kelp Forest | Tall kelp columns, winding paths, filtered light | Search through hidden routes and use sonar |
| Sunken Ruins | Ancient submerged structures and treasure | Explore landmarks and solve simple environmental puzzles |
| The Deep | Darker blue environment and unusual life | Stronger equipment requirements and more challenging encounters |
| Abyssal Trench | Vast, mysterious endgame depths | Advanced challenges and the rarest discoveries |

Do not build the zones as six recolors of the same flat map. Each region needs a recognizable layout and at least one memorable landmark or traversal feature.

## 4. Creatures and collection

**Initial content target:** 24 creatures, approximately four per zone, with room to expand.

Creatures should have distinctive silhouettes, readable behavior, and appealing stylized designs. Rarity should communicate discovery value without making ordinary creatures feel useless.

The collection system should support:
- Creature discovery and collection records.
- Rarity and useful creature attributes.
- Size or variant differences where they add meaningful variety.
- Optional mutations or special appearances.
- A collection book or gallery.
- Clear inventory capacity and duplicate handling.

Creature data should be configuration-driven. The server must validate capture success and award the creature.

## 5. Skills and tools

Planned skill/tool set:

- **Harpoon:** starter tool and basic capture interaction.
- **Capture Net:** an alternate capture method.
- **Abyss Trap:** placeable tool for a timed or conditional capture opportunity.
- **Sonar:** reveals nearby points of interest or helps locate creatures.
- **Shockwave:** an area interaction skill with balanced limits.
- **Abyssal Core:** a late-game or optional premium-themed skill concept.

Skills should unlock through meaningful play. Optional paid access may shorten progression or offer convenience, but core regions and a satisfying free progression path must remain achievable without paying.

Each skill needs a clear purpose, readable feedback, cooldown or resource rules, and server-side validation.

## 6. Equipment and progression

Equipment upgrades should support deeper exploration and give players visible goals. Planned categories include diving gear, oxygen capacity, movement or propulsion, capture capacity, and tool improvements.

Exact stats and prices should be balanced through playtesting rather than guessed once and treated as final. Deeper zones can introduce new requirements, but avoid progress walls that exist only to force purchases.

## 7. Lobby and social hub

The planned central hub includes:

- Central Plaza and spawn.
- Diving Gates leading to unlocked zones.
- Trading Hub.
- Creature Gallery.
- Skill Shop.
- Equipment Upgrade Shop.
- Social area for meeting other players.

The lobby should be a memorable, attractive environment with a strong focal point, clear navigation, and distinct shop identities. It must use the same polished stylized-cartoon visual language as the zones.

## 8. Interface

The UI should be clean, readable, and consistent with the world. Planned screens and panels:

- Main HUD, currency, oxygen or dive status, and interaction prompts.
- Inventory.
- Creature collection book.
- Skills.
- Equipment and upgrades.
- Zone selection and unlock requirements.
- Quests and daily rewards.
- Shop.
- Trading.
- Settings and accessibility.

Design for mouse/keyboard, touch, and controller where practical. Do not let large panels obscure essential gameplay on mobile.

## 9. Economy and monetization

Use a simple, understandable in-game economy. Rewards should come from exploration, captures, quests, and progression.

Possible future monetization includes cosmetics, optional convenience, and clearly described game passes or developer products. No real product IDs or Robux prices should be invented. Do not configure or publish paid products without the owner's explicit approval.

Avoid deceptive countdowns, manipulative pressure, or paywalls that make the free game feel broken. Paid options must be transparent and must not compromise fair multiplayer play.

## 10. Quests and social systems

Planned systems include:
- Beginner tutorial.
- Daily quests and rewards.
- Zone discovery objectives.
- Creature collection milestones.
- Trading with server-side ownership and validation.
- Social spaces and ways to show off discoveries.

Trading must protect players from duplication, spoofed ownership, and interrupted transactions. A trade should only complete after both sides confirm the exact final offer.

## 11. Technical requirements

- Server-authoritative currency, inventory, captures, unlocks, trades, and purchases.
- DataStore persistence with safe loading, saving, retry handling, and session-conflict protection.
- Rate limits and validation for remote events.
- Data-driven configuration for creatures, zones, skills, equipment, and rewards.
- Mobile-aware controls and UI.
- Streaming and asset optimization for larger environments.
- Clear error handling and useful debug output.
- Test multiplayer behavior, reconnects, and data failure cases before release.

## 12. Audio and atmosphere

Use properly licensed or original underwater ambience, zone-specific music, and concise interaction sounds. Audio IDs must be verified and approved for use. Add bubbles, particles, light rays, and underwater effects only where they improve readability and atmosphere.

## 13. Quality bar

ABYSS should feel deliberately art-directed:
- Consistent stylized materials and silhouettes.
- A focused palette for each region.
- Terrain and meshes that create interesting exploration routes.
- Distinct landmarks and memorable creature designs.
- Responsive feedback for every important player action.
- Smooth performance on common mobile devices.

A feature is not complete until it has been implemented, tested in Roblox, and its status recorded in `PROJECT_STATE.md`.
