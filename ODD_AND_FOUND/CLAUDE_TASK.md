# CLAUDE TASK — THE CLUE BUREAU

**This is the only active task entry point for The Clue Bureau project on this branch.**

## Read in this order
1. `DECISIONS_AND_FAQ.md`
2. `README.md`
3. `GAME_DESIGN.md`
4. `CORE_GAMEPLAY.md`
5. `COOP_AND_COMPETITION.md`
6. `AGENCY_AND_STAFF.md`
7. `PLAYER_IDENTITY_AND_PROGRESSION.md`
8. `CONTENT_BIBLE.md`
9. `ONBOARDING_AND_PACING.md`
10. `BRAND_AND_ASSET_BRIEF.md`
11. `UI_VISUAL_DESIGN.md`
12. `ECONOMY_AND_MONETIZATION.md`
13. `TECHNICAL_ARCHITECTURE.md`
14. `SAFETY_AND_PRIVACY.md`
15. `ROADMAP_AND_ACCEPTANCE.md`
16. `COMPETITIVE_RESEARCH.md`
17. `PROJECT_STATE.md`
18. `NEXT_SESSION_HANDOFF.md`
19. `EXPANSION_BLUEPRINT.md`
20. `CASE_002_DESIGN.md` (after the persistence gate)
21. `ASSET_PRODUCTION_PIPELINE.md` (when preparing new artwork)
22. `DEVELOPMENT_PROMPTS.md`

## Product decision
Working title: **The Clue Bureau**  
Tagline: **Every clue leads somewhere.**  
Genre: whimsical mystery investigation + detective agency management + personalisation.  
Format: UI-first, stylized 2.5D. No walkable 3D world.  
Players: complete solo experience, optional co-op for 2–4 players.  
Audience: broad Roblox audience; keep all stories age-appropriate and non-graphic.

## What makes it special

**Approved character art rule:** every coworker and human character must be drawn 2D illustration. No Roblox avatars, R6/R15 rigs, blocky 3D people, photorealistic people or anime. This owner-approved direction supersedes older visual-spec wording.
This is not only a sequence of detective puzzles. Players build a recognizable agency of their own: hire and develop a hand-picked team of memorable NPC coworkers, decorate a layered miniature office, develop a detective specialty, collect case mementos, and show visitors their unique agency identity. Cases are curious, funny, and fair-play mysteries, not murder/crime simulations.

## Project separation — absolute
- Work only on The Clue Bureau project.
- Do not open, edit, convert, overwrite, publish, or reuse `D:\QuipClub.rbxl`.
- Do not reuse QuipClub scripts, code, UI, IDs, remotes, assets, prompts, game logic, or place files.
- Do not access any unrelated or retired game, place, asset folder, local backup, or cloud experience.
- Create a new place from a fresh Baseplate and save it as `D:\ClueBureau.rbxl`. Confirm the active Studio document before editing.
- Do not publish, spend Robux, configure live products, or invent Marketplace IDs.
- The active branch is `game/odd-and-found`. Do not switch to `main` or `game/quipclub-ui-party` for implementation.

## Simplicity and first-minute rule
A player should start investigating within 15 seconds and record one real, useful clue within 60 seconds. This is a small gameplay accomplishment, not a fake reward. Use `ONBOARDING_AND_PACING.md`. No long intro, multi-page tutorial, shop popup, forced party, exaggerated praise, or confetti. Keep the first session to one case, one recruit choice after the case, and one office identity choice.

## First implementation target
Build and test the smallest complete vertical slice:
1. A polished 2.5D agency home screen with a convincing miniature office diorama.
2. A solo-first, minimal onboarding flow that records one meaningful clue within 60 seconds, then one complete, fair, lighthearted starter case.
3. Evidence inspection, clue notebook, evidence board, deduction and satisfying case resolution.
4. A post-case agency progression screen and an initial recruit choice from three clearly described NPC coworkers.
5. A basic identity layer: detective profile card, agency theme choice, signature stamp, and display of recruited coworker.
6. Local save/load prototype with versioned profile data, using safe test-only persistence until approved.
7. Responsive desktop and phone layouts.

Co-op and fair competition follow the roadmap after the first solo case is solid. Larger staff rosters, office expansion, more cases, visitors, and shop cosmetics also follow the roadmap. Do not build every future feature before the starter case works.

## Execution rules
- Inspect the existing Studio sessions and identify the active place before modifying anything. If the wrong place is open, do not edit it; create/open the new The Clue Bureau file.
- Build source code in the structure described in `TECHNICAL_ARCHITECTURE.md`.
- Keep code modular, server-authoritative, and data-driven.
- Save frequently. Run the full first case from beginning to end.
- Before Case 2, verify real DataStore persistence in a test-only environment and sync the actual current Studio source into ODD_AND_FOUND in the active GitHub branch. Follow NEXT_SESSION_HANDOFF.md; do not assume the Studio build is already in GitHub.
- Test solo, then 2-player co-op, and test a player leaving mid-case after co-op exists.
- Check Output and report exact errors.
- Distinguish implemented, simulated, and manually tested features.
- Do not spend the user's remaining Claude usage on repeated inspection or long planning. Read the docs once, then implement in roadmap order.
- If a feature is not ready, clearly report it instead of adding a nonfunctional placeholder.

## Done means
A new saved place exists at `D:\ClueBureau.rbxl`; the first case is playable from start to reveal; player progress and chosen identity persist safely in a test environment; the UI works at desktop and phone aspect ratios; no QuipClub project was touched; and remaining work is listed honestly.


## Autonomous work requirement
The repository contains approved defaults, answers and all five staged prompts. Do not ask the owner routine design questions. Follow the stages in order, test and save each stage, then continue automatically while session limits allow. Update `PROJECT_STATE.md` with a precise resumable handoff before stopping.
