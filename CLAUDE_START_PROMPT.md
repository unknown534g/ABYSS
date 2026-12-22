# Claude Cowork — QuipClub Start Prompt

You are starting a new project. The old ABYSS game is retired on this branch.

**Git branch:** `game/quipclub-ui-party`. Confirm you are on this exact branch before editing. Do not commit QuipClub work to `main` or `feature/v2-vertical-slice`. The original ABYSS branch is the rollback copy.

Read `CLAUDE_TASK.md` first, then all QuipClub documents it references. The active project is **QuipClub**, a polished 2–8 player UI-only social party game. Do not use any ABYSS document, code, asset, or design instruction.

Work in this order:
1. Follow `MEMORY_AND_STUDIO_RESET.md`: verify the connected place, create and validate a full local backup, create a separate local `QuipClub.rbxlx` copy, disconnect from the cloud ABYSS place, and clear ABYSS-specific content from the local copy only. Never publish or save the reset to the old ABYSS place/universe.
2. Attempt to clear only ABYSS-specific Claude project memory if the interface supports it. If not, report the limitation truthfully. Do not erase unrelated user preferences or other project memories.
3. Build the QuipClub source hierarchy from `default.project.json`.
4. Build a high-quality, responsive, full-screen home and party lobby UI following `UI_DESIGN_SYSTEM.md`.
5. Implement one complete playable mode: Guess My Answer. Use `SOCIAL_GAME_DESIGN.md` and `TECHNICAL_ARCHITECTURE.md`.
6. Use only curated, friendly prompt content, following `CONTENT_SAFETY.md`.
7. Test with 2+ Studio clients and document evidence.

Do not create a 3D map, use Blender, import models, or add character movement. Do not build four unfinished modes. Do not use paid assets/services, spend Robux, or publish. Make actual progress and save/test checkpoints rather than writing another plan.
