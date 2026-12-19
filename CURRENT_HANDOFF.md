# ABYSS - Current Handoff

**Last updated:** 2026-12-20  
**Repository:** https://github.com/unknown534g/ABYSS  
**Roblox place:** 133167205383260  
**Primary implementer:** Claude (Roblox Studio + Blender MCP)  
**ChatGPT role:** maintain this repository's shared project state, planning, and review.

## Immediate status

Claude's user interface reported: **over 90% of the five-hour usage allowance used; resets at 5:20 AM**. The owner shared this message on 2026-12-20. Treat this as a temporary Claude usage limit, not a software error. The exact remaining allowance is unknown.

Do not waste remaining allowance on lengthy planning or unrelated systems. First preserve a safe checkpoint. Use the remaining capacity for a small amount of high-impact refinement only if it can be saved cleanly. After the limit resets, resume from this document and continue the art refinement. Do not promise background work; continue when the user starts/resumes the next session.

## Owner's current goal

Build the **complete ABYSS game** at polished Roblox quality, with stylized cartoon low-poly art, custom Blender meshes, a beautiful hub, six distinct underwater zones, high-quality responsive UI, capture/collection/progression systems, saving, multiplayer, quests, trading, audio, and mobile support.

The owner has explicitly rejected the current lobby, Shallows map, and basic HUD as poor quality. Existing map/world/UI are prototypes, not final approved art. Preserve the existing place and backups. New v2 environment prototypes must be built alongside the old content and reviewed before any replacement.

## Current tool state

- Blender 5.3 is open.
- Add-on "MCP Server Addons for LLM Interaction" is enabled.
- Blender MCP server is running and Claude confirmed connection to `localhost:9876`.
- Roblox Studio MCP was previously connected to place `133167205383260`.
- Only one agent should modify Roblox Studio at a time.

## Blender source recovery and first kit

The old Blender scene was not saved as a .blend. The current session initially showed the default Cube, Camera, and Light. Earlier CoralRock objects were missing from that open scene.

Claude checked `C:\Users\selim\ABYSS_Assets\` and reported both FBX files exist. The split export was imported into a new collection:
- Collection: `Recovered_CoralAssets`
- Contents: 8 objects
- Total: 360 triangles
- Original FBX files were left untouched.
- No old .blend file was found.

The first new kit was generated locally:
- Main folder: `C:\Users\selim\ABYSS_Assets\ArtKit_v1\`
- Blender source: `ArtKit_v1.blend`, saved as a copy.
- Ten individual FBX files named `ART_*.fbx`.
- Three contact sheets under `renders\`: front, three-quarter, top.
- No Roblox upload.
- Existing Cube, Camera, Light, recovered coral assets, and original FBX files were reportedly preserved.

### First-pass mesh statistics

| Mesh | Triangles | Material |
|---|---:|---|
| ART_Coral_Branching_01 | 288 | Coral_Orange #FF9650 |
| ART_Coral_Plate_01 | 320 | Coral_Yellow #FFD75A |
| ART_Coral_Brain_01 | 320 | Coral_Purple #A06EE6 |
| ART_Coral_Tube_01 | 192 | Coral_Pink #FF78A0 |
| ART_Rock_Arch_Heavy_01 | 260 | Rock_Teal #2D5F69 |
| ART_Rock_Arch_Slender_01 | 260 | Rock_Sand #C9B48A |
| ART_Cave_Entrance_01 | 342 | Cave_Shadow #1E3A46 |
| ART_Kelp_Curve_01 | 120 | Kelp_Green #3FA66A |
| ART_Kelp_Curve_02 | 120 | Kelp_Green #3FA66A |
| ART_Kelp_Curve_03 | 120 | Kelp_Light #7ED67A |

Total reported: 2,342 triangles. Coral_Cyan #5AE1E6 is defined but unused. Plate, brain, cave are slightly above the approximate 300-triangle target.

### Honest quality assessment

Claude said the first pass has distinct colors and silhouettes but is still too procedural/basic in several places:
- Brain coral is a noisy sphere without recognizable ridged folds.
- Branching/tube coral are cylinder-based and need more organic variation.
- Plate coral needs more irregular layered edges.
- Rock arches are smooth loops and need more sculpted asymmetry.
- Kelp are bent tapered ribbons and need distinct multi-blade shapes.
- Cave entrance is an arch plus flat disc and lacks convincing thickness/interior depth.
- The contact sheets were framed too far away to judge details.
- No new Shallows layout has been created.

Treat ArtKit_v1 as a first pass, not approved final art.

## Exact next actions

### Before Claude's usage limit resets

1. Save a clean checkpoint in a **new version**; do not overwrite `ArtKit_v1.blend` or its FBX files.
2. If usage allows, refine the highest-impact items first: brain coral ridges, cave thickness/interior, and more organic rock-arch silhouettes.
3. Save a checkpoint note with exact file paths and which meshes were actually changed.
4. Do not upload assets, modify Roblox Studio, delete anything, or begin a huge Shallows build.

### After Claude's limit resets

1. Reopen the latest checkpointed .blend file. Confirm `Recovered_CoralAssets` remains present.
2. Complete one bounded refinement pass for all ten meshes:
   - Brain coral: recognizable ridges and deep grooves.
   - Branching coral: varied branch thickness and irregular natural branching.
   - Plate coral: layered uneven plates with organic edges.
   - Rock arches: asymmetrical sculpted forms with visible low-poly facets.
   - Cave: thickness and visible interior depth, not a flat disk.
   - Kelp: multiple curved blades with varied shapes, not simple ribbons.
3. Save as a new version, e.g. `ArtKit_v1_Refined.blend`, with exports and renders in separate `Refined` subfolders. Preserve all first-pass files.
4. Render each mesh individually from front, side, and three-quarter angles with close framing. Also create one attractive contact sheet showing the whole kit.
5. Report final triangle counts for every mesh, exact palette hex values, filenames, and the Blender source path.
6. Show the actual renders and a Blender screenshot to the owner.
7. Stop for owner visual review before any Roblox upload.
8. After visual review and asset approval, build a side-by-side `Prototype_Shallows_v2` and later `Prototype_Lobby_v2`, leaving the current place content untouched until accepted.

## Hard boundaries

- Never overwrite the first ArtKit_v1 source or exports.
- Never delete the default Cube, Camera, Light, recovered assets, old coral exports, Roblox map, or backups without explicit approval.
- Do not upload any Roblox assets before the owner explicitly approves the actual previews.
- Do not publish, spend Robux, or configure paid products without explicit approval.
- Do not claim assets are in Roblox if they only exist locally in Blender.
- Distinguish files created, exports written, screenshots rendered, assets imported, and in-game tested.
- Claude may continue ordinary implementation steps without asking for approval at every small action, but must stop before any approval-gated operation above.

## What ChatGPT should do next

When the owner returns with Claude's next report or screenshots:
1. Read this file plus the latest `TASKS.md` and `PROJECT_STATE.md`.
2. Review the actual visual results and compare them against the quality bar in `GAME_DESIGN.md`.
3. Update GitHub to reflect only evidence-backed progress.
4. Help prepare the next Claude task. Do not claim to control Claude's usage quota or local Blender/Studio tools.
