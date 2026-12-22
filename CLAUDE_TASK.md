# ACTIVE TASK — THE CLUE BUREAU

This branch is dedicated to **The Clue Bureau**. The active product specification, decisions, FAQ and staged implementation prompts live in `ODD_AND_FOUND/`.

## Read once, in this order
1. `ODD_AND_FOUND/CLAUDE_TASK.md`
2. `ODD_AND_FOUND/DECISIONS_AND_FAQ.md`
3. `ODD_AND_FOUND/README.md`
4. `ODD_AND_FOUND/GAME_DESIGN.md`
5. `ODD_AND_FOUND/CORE_GAMEPLAY.md`
6. `ODD_AND_FOUND/COOP_AND_COMPETITION.md`
7. `ODD_AND_FOUND/AGENCY_AND_STAFF.md`
8. `ODD_AND_FOUND/PLAYER_IDENTITY_AND_PROGRESSION.md`
9. `ODD_AND_FOUND/CONTENT_BIBLE.md`
10. `ODD_AND_FOUND/ONBOARDING_AND_PACING.md`
11. `ODD_AND_FOUND/BRAND_AND_ASSET_BRIEF.md`
12. `ODD_AND_FOUND/UI_VISUAL_DESIGN.md`
13. `ODD_AND_FOUND/ECONOMY_AND_MONETIZATION.md`
14. `ODD_AND_FOUND/TECHNICAL_ARCHITECTURE.md`
15. `ODD_AND_FOUND/SAFETY_AND_PRIVACY.md`
16. `ODD_AND_FOUND/ROADMAP_AND_ACCEPTANCE.md`
17. `ODD_AND_FOUND/COMPETITIVE_RESEARCH.md`
18. `ODD_AND_FOUND/PROJECT_STATE.md`
19. `ODD_AND_FOUND/DEVELOPMENT_PROMPTS.md`

## Project separation
- This is a new game, not a QuipClub update.
- Work only on branch `game/odd-and-found`.
- Never open, edit, reuse, convert or overwrite `D:\QuipClub.rbxl`.
- Do not reuse any QuipClub code, UI, assets, remotes, IDs, gameplay or place files.
- Create a fresh Baseplate place saved as `D:\ClueBureau.rbxl`. Verify the active Studio document before every write session.
- The experience is UI-first 2.5D, not a walkable 3D world.
- Never publish, spend Robux, create live Marketplace products or trigger real purchase prompts.

## Product pillars
- Complete solo play from an empty server.
- First investigation starts within 15 seconds; a genuinely useful clue is recorded within 60 seconds.
- A polished lighthearted starter mystery, fair clues and a satisfying explanation.
- Memorable NPC coworker hiring and meaningful agency identity.
- Optional 2–4 player shared co-op investigation.
- Optional fair Case Race competition with transparent scoring.
- Player-respecting monetization based on optional cosmetics and fixed previewable story content.

## Autonomous execution
Follow the five sequential stages in `ODD_AND_FOUND/DEVELOPMENT_PROMPTS.md`. Implement and test each stage before moving to the next. Continue automatically while context, usage, tools and time allow. Do not ask the owner routine questions: `DECISIONS_AND_FAQ.md` contains approved defaults and answers. For minor open choices, make the simplest high-quality decision and record it.

Save and commit work regularly on the current branch where permissions allow. After each stage, update `ODD_AND_FOUND/PROJECT_STATE.md` with exact changes, files, tests, remaining work and the next action. If a usage/context limit is reached, leave a clear handoff there so the next session can resume without re-inspecting everything.

Ask only if an irreversible/external action or missing permission is genuinely required. Publishing, spending Robux, setting up live products, deleting old projects and granting new permissions are not authorized in this task. If a tool is unavailable, report the exact blocker and continue independent work.

Never claim a feature was implemented, tested, saved, committed or pushed unless it actually was.
