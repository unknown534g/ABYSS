# Claude Cowork — QuipClub Build Handoff

You are beginning the implementation phase of **QuipClub**, a new UI-only multiplayer social party game for Roblox.

**Repository:** https://github.com/unknown534g/ABYSS  
**Required branch:** `game/quipclub-ui-party`  
**Working title:** QuipClub  
**Tagline:** Your crew. Your answers. Your chaos.

First confirm you are on the exact branch `game/quipclub-ui-party`. Do not edit `main` or `feature/v2-vertical-slice`. The latter remains the untouched ABYSS rollback branch.

## READ THESE FILES FIRST

1. `CLAUDE_TASK.md`
2. `AGENTS.md`
3. `README.md`
4. `SOCIAL_GAME_DESIGN.md`
5. `UI_DESIGN_SYSTEM.md`
6. `TECHNICAL_ARCHITECTURE.md`
7. `CONTENT_SAFETY.md`
8. `GAME_PSYCHOLOGY_RESEARCH.md`
9. `MONETIZATION_SPEC.md`
10. `IMPLEMENTATION_ROADMAP.md`
11. `MEMORY_AND_STUDIO_RESET.md`
12. `PROJECT_STATE.md`

These documents are the complete source of truth. Do not follow old ABYSS underwater, simulator, creature, hoverboard, map, or Blender instructions. The old ABYSS documents are historical/retired on this branch.

## PRODUCT VISION

Build a polished, social, replayable party game for 2–8 players. The entire game is played through an original full-screen 2D interface. No character movement, map, 3D lobby, terrain, or Blender content.

The central loop is:
- Create or join a party.
- Pick a mode and curated prompt pack.
- Answer privately or predict another player's answer.
- Reveal the group's choices together.
- Get immediate, understandable feedback and session points.
- Play another quick round with a new Spotlight player.

The first complete mode is **Guess My Answer**. One Spotlight player privately answers a multiple-choice prompt. Other players predict the answer. Reveal simultaneously, award points on the server, rotate the Spotlight, and continue. Make the game understandable without a wall of instructions.

## ART DIRECTION

The UI is the entire world. It must look like a carefully art-directed, premium social party app inside Roblox, not a default Roblox menu, admin dashboard, or generic template.

Use the current UI design system:
- Deep inky backgrounds with controlled violet, blue, coral, mint and warm-yellow accents.
- Strong typography hierarchy.
- Beautifully composed question and answer cards.
- Distinct player/avatar cards and clear lobby roster.
- Smooth but brief selection, lock-in, reveal and score transitions.
- Deliberate spacing, layering, rounded geometry, icons and visual rhythm.
- Responsive desktop, tablet and phone layouts.
- Clear hover, pressed, selected, disabled, focus and loading states.
- Reduced-motion option and readable contrast.

Do not copy any existing game's exact UI, branding, assets, prompts or layouts. Use references only for broad quality standards.

## GAME PSYCHOLOGY

Use `GAME_PSYCHOLOGY_RESEARCH.md` in practical ways:
- Autonomy: let groups choose modes, prompt categories and round length; allow harmless prompt skips.
- Competence: explain rules and scoring clearly; give immediate result feedback.
- Relatedness: create shared reveals and positive group recaps.
- Flow: clear short goals, purposeful timers and low-friction transitions.
- Social comfort: no humiliating votes, forced disclosure or real friendship/compatibility diagnosis.

Do not convert psychology into manipulation, pressure, compulsion, or payment traps.

## MONETIZATION

Read `MONETIZATION_SPEC.md`.

**Do not implement monetization in the MVP.** Build a genuinely enjoyable free game first.

Never create:
- Artificial waits to reveal completed results.
- Robux "skip result" timers.
- Pay-to-win advantages, paid answer hints or extra votes.
- Paid random reward boxes.
- Fake discounts, fake scarcity, or repeated pressure popups.

Possible future ideas, only after the MVP and only with separate owner approval:
- Fixed, previewable UI theme packs.
- Profile frames, titles, badges and stickers.
- Optional reveal effects.
- Optional licensed sound themes.
- Fixed-content question packs with clear previews, while keeping a generous free core selection.

Do not configure products, prices, Game Passes, Developer Products, or purchase prompts. Do not spend Robux.

## SAFETY AND PRIVACY

Use curated, age-appropriate questions only. No user-authored free-text prompts or custom chat in the MVP. Do not ask for real names, school names, locations, contact information, passwords, health details, sensitive identity traits, secrets, or intimate experiences. Include a prompt skip path. Keep Most Likely To prompts positive and neutral if that mode is added later.

## SAFE STUDIO RESET

Follow `MEMORY_AND_STUDIO_RESET.md` exactly:
1. Verify the connected Studio place.
2. Save and validate a full local backup of the old ABYSS place.
3. Create and open a separate local `QuipClub.rbxlx` working copy.
4. Verify the active Studio document is the local copy, not the ABYSS cloud place.
5. Remove ABYSS-specific maps, terrain, scripts, remotes, models, and GUIs from the local QuipClub copy only.
6. Do not delete the user's original local assets, Blender files, FBX files, backups, or uploaded Roblox account assets.
7. Do not save or publish anything to the old ABYSS place/universe. Do not publish QuipClub.
8. Remove only ABYSS-specific Claude memories if the available memory controls support it. Do not claim memory deletion unless verified. Do not erase unrelated user preferences.

## IMPLEMENTATION ORDER

1. Complete the safe backup and local-only reset.
2. Establish the clean Rojo/Luau project hierarchy.
3. Build the home screen and party lobby to a high visual standard.
4. Implement one complete end-to-end Guess My Answer session with 2–8 players.
5. Add at least 25 reviewed, curated prompts across varied categories.
6. Test with 2+ Studio clients. Validate privacy of answers, server-authoritative scoring, phase transitions, joins/leaves, timeouts, host handoff and replay.
7. Capture actual desktop and narrow-mobile Studio screenshots. Fix layout problems before expanding scope.
8. Only after the first mode is reliable, add Majority Rules, This or That, and then positive/neutral Most Likely To.

## WORKING RULES

- Do actual implementation. Do not spend the session repeatedly reading documents, writing plans, or inspecting the same objects.
- Use small, readable Luau modules and a clear server-authoritative state machine.
- Do not trust client-sent score, phase, Spotlight identity, timer or player identity.
- Do not build fake buttons or pretend invite functionality works.
- No paid APIs, paid assets, asset uploads with fees, or third-party services that require billing.
- Save checkpoints frequently.
- Only one agent/session may modify the active Studio place at a time.
- Report exactly what was changed, what was tested, real evidence, blockers and next steps.
- Never claim something is implemented or tested unless it is actually present and verified.

## FIRST VISIBLE DELIVERABLE

After the safe local reset, build the QuipClub home screen and party lobby with a complete visual design system. Then implement the complete Guess My Answer round loop. Prioritize a small, excellent, playable vertical slice over a large collection of unfinished modes.

Start by checking out the correct branch and reading the source-of-truth documents, then execute.
