# ABYSS Creature Roster

Status: original content specification. Names, values, and visual notes are provisional until they are implemented, rendered, and play-tested. This is a 24-creature target with four distinct creatures per world.

## Global art rules

- Every creature needs a unique, readable silhouette at normal gameplay camera distance. Do not create 24 recolors of one base mesh.
- Keep the shared ABYSS cartoon low-poly language: clean shapes, friendly readable faces, bold color blocking, expressive idle motion, restrained glow.
- Each creature must have a primary silhouette feature, habitat preference, idle movement, capture difficulty, rarity, and coin reward.
- Creatures are NPCs and may swim, hover, bob, or glide. Players still walk on solid ground.
- Creature models must be performant and mobile-friendly. Use simple rigs/meshes and avoid excessive particle emitters.
- Keep the catalog as the source of truth for ID, display name, zone, rarity, catch chance, reward, and spawn weight.
- Any model template stored in `ServerStorage/ABYSS_V2/Creatures` must be named exactly by its catalog ID.
- These creatures are original ABYSS concepts. Do not copy another game's creatures or recognizable silhouettes.

## Provisional balance baseline

These are starting values, not final economy decisions. Play-test capture rates and progression before balancing the full game.

| Rarity | Suggested catch chance band | Suggested spawn weight |
|---|---:|---:|
| Common | 0.68–0.82 | 100 |
| Uncommon | 0.45–0.62 | 55 |
| Rare | 0.28–0.42 | 25 |
| Epic | 0.16–0.27 | 12 |
| Legendary | 0.09–0.17 | 5 |
| Mythic | 0.05–0.10 | 2 |

Spawn weights are relative weights within a zone pool. Rewards should increase gradually by zone and rarity, but never be tuned to force purchases. Core creatures remain earnable through normal gameplay.

## Zone 1 — The Shallows

A bright starter reef with friendly, readable creatures.

| Creature ID | Display name | Rarity | Distinct silhouette and visual identity | Idle / habitat behavior |
|---|---|---|---|---|
| `sunny_guppy` | Sunny Guppy | Common | Small rounded fish, oversized warm-yellow tail and simple cheerful face. | Short playful loops close to sandy paths and shallow coral. |
| `coral_crab` | Coral Crab | Common | Wide low body, asymmetrical coral-like claws, visible side-step silhouette. | Side-steps between rocks and pauses to inspect shells. |
| `bubble_ray` | Bubble Ray | Uncommon | Compact diamond-shaped ray with rounded wing tips and bubble spots. | Slow flapping glide above open sand shelves. |
| `prism_jelly` | Prism Jelly | Rare | Tall translucent bell with a small number of broad ribbon tentacles and a shifting pastel rim. | Gentle vertical bob in calm reef pockets; glow remains subtle. |

## Zone 2 — Coral Gardens

Sculptural coral towers, terraced paths, and vivid garden colors.

| Creature ID | Display name | Rarity | Distinct silhouette and visual identity | Idle / habitat behavior |
|---|---|---|---|---|
| `bloomback_turtle` | Bloomback Turtle | Common | Rounded turtle with a broad shell shaped like layered flower petals. | Slow relaxed patrol around coral terraces. |
| `ribbon_seahorse` | Ribbon Seahorse | Uncommon | Upright curled body with a long flowing crest and curled tail. | Gentle bobbing near tall coral stems. |
| `crown_coralfish` | Crown Coralfish | Rare | Tall fan-shaped dorsal crest, narrow body, and bright cheek markings. | Briefly fans its crest in open garden clearings. |
| `petal_manta` | Petal Manta | Epic | Broad manta silhouette with petal-like wing edges and a small diamond tail. | Glides in wide arcs over the garden's largest terraces. |

## Zone 3 — Kelp Forest

Tall kelp columns, leafy silhouettes, and winding walkable clearings.

| Creature ID | Display name | Rarity | Distinct silhouette and visual identity | Idle / habitat behavior |
|---|---|---|---|---|
| `leaffin` | Leaffin | Common | Slim fish with two large leaf-shaped fins and a pointed leaf tail. | Hovers vertically between kelp columns. |
| `vineback_eel` | Vineback Eel | Uncommon | Long smooth ribbon body with small leaf-like fins along its back. | Makes broad, slow loops around kelp roots. |
| `mosscap_octopus` | Mosscap Octopus | Rare | Rounded head with a mossy cap silhouette and eight short, readable arms. | Crawls along safe rock ledges and rests under leaves. |
| `lantern_stagfish` | Lantern Stagfish | Epic | Distinct branched crest with several hanging glow pods; compact fish body. | Drifts between clearings, glow pods pulse softly. |

## Zone 4 — Sunken Ruins

Ancient architecture, broken plazas, and secret chamber habitats.

| Creature ID | Display name | Rarity | Distinct silhouette and visual identity | Idle / habitat behavior |
|---|---|---|---|---|
| `relic_hermit` | Relic Hermit | Uncommon | Small crab-like creature carrying an oversized carved ceramic shell. | Peeks out beside ruined columns and stone steps. |
| `marble_nautilus` | Marble Nautilus | Rare | Large spiral shell with stepped bands and a small visible head. | Slow rotation and gentle hovering near temple walls. |
| `clockwork_ray` | Clockwork Ray | Epic | Symmetrical ray with broad segmented fins and a circular center marking. | Smooth, measured glides through open ruin plazas. |
| `oracle_turtle` | Oracle Turtle | Legendary | Tall layered shell with a central luminous pearl and broad sturdy flippers. | Slow ceremonial patrol around the main ruin landmark. |

## Zone 5 — The Deep

Readable dark-blue environments, bioluminescent flora, and suspended paths.

| Creature ID | Display name | Rarity | Distinct silhouette and visual identity | Idle / habitat behavior |
|---|---|---|---|---|
| `glowtail` | Glowtail | Uncommon | Small streamlined fish with one large lantern-shaped tail fin. | Quick but gentle loops around glowing plants. |
| `echo_squid` | Echo Squid | Rare | Round bell body with short, evenly spaced tentacles and a luminous ring. | Slow hover with occasional expanding visual pulses. |
| `glassfin_angler` | Glassfin Angler | Epic | Tall clear sail fin and one round lantern lure; friendly face. | Floats near vertical rock shelves and softly sways. |
| `titan_drifter` | Titan Drifter | Legendary | Very wide, graceful ray with layered fins and a long trailing ribbon tail. | Slow sweeping route through the largest open spaces. |

## Zone 6 — Abyssal Trench

A memorable endgame environment with dramatic scale and luminous landmarks.

| Creature ID | Display name | Rarity | Distinct silhouette and visual identity | Idle / habitat behavior |
|---|---|---|---|---|
| `void_jelly` | Void Jelly | Rare | Star-shaped bell with a clear circular opening and short curved tendrils. | Gentle vertical drift near luminous trench shelves. |
| `starfall_manta` | Starfall Manta | Epic | Huge wing silhouette with star-like dorsal markings and a notched tail. | Long, calm glides between trench platforms. |
| `abyss_crownfish` | Abyss Crownfish | Legendary | Tall crown-shaped dorsal crest, compact body, and bright forehead gem. | Hovers near the final stage landmark. |
| `trench_colossus` | Trench Colossus | Mythic | Friendly giant drifter with a broad shell-like back and several luminous ridge shapes. | Very slow patrol in a spacious, clearly bounded endgame habitat. |

## Implementation acceptance checklist

- [ ] Add all 24 entries to the shared catalog with unique IDs, display names, correct zone, rarity, catch chance, coin reward, and spawn weight.
- [ ] Create 24 individual creature Models. Each model must have a unique silhouette, readable face, correct scale, and mobile-friendly geometry.
- [ ] Render a contact sheet and individual front / side / three-quarter views for owner review before importing the complete roster.
- [ ] Import models into `ServerStorage/ABYSS_V2/Creatures`, named exactly by CreatureId.
- [ ] Add creature-specific idle behavior that does not rely on expensive per-frame scripts.
- [ ] Configure spawn points by zone and verify the weighted selection distribution over a large sample.
- [ ] Verify each creature can be captured, added to the collection once per capture, saved, and displayed correctly.
- [ ] Verify no creature is a pay-only unlock and no paid random creature reward is introduced.
- [ ] Test population limits, respawn, performance, and visual readability on mobile.
