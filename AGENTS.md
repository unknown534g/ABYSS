# The Clue Bureau — Agent Rules

## Source of truth
The sole active specification is `ODD_AND_FOUND/`. Begin with `ODD_AND_FOUND/CLAUDE_TASK.md`. Ignore other historical root-level project documents and all previous-project specifications. Never infer that a script, asset, place, ID, or system from another game should be reused.

## Project identity and separation
- Project: The Clue Bureau (working title), a whimsical detective-agency mystery game.
- Work only in a separate fresh local place: `D:\ClueBureau.rbxl`.
- Do not open or modify `D:\QuipClub.rbxl`, any QuipClub project, any previous game, or any unrelated asset folder.
- Verify the active Studio document before every write session.
- Never publish, spend Robux, create real Marketplace products, or use live product IDs without explicit later approval.

## Implementation
- Use maintainable Luau modules and a clear shared/server/client separation.
- The server authoritatively validates case progress, clue discoveries, deductions, currency, staff ownership, unlocks, inventory, and purchases.
- Treat every client request as untrusted; validate types, sizes, session membership, state, ownership, and rate limits.
- Use data-driven case and staff definitions. Avoid giant scripts and unnecessary frameworks.
- Persist only after the vertical slice works; use versioned schemas, safe defaults, `UpdateAsync`, pcall/error handling, and test-only data stores.
- Never put secrets, API keys, tokens, private URLs, or credentials in source or repository files.

## Visual quality
- The main experience is a polished 2.5D interface with a living miniature office scene, layered dossier cards, clear typography and tactile interactions.
- Build the office, coworkers and human characters primarily from layered 2D illustrations in ScreenGui. Coworkers and all human characters must be drawn 2D art, never Roblox avatars, R6/R15 rigs, blocky 3D people, photorealistic people or anime. A ViewportFrame may be used for a non-character object only when it clearly improves the experience. Do not build a walkable world for the MVP.
- Support desktop, tablet and phone. Prefer responsive constraints/layouts over hard-coded screen positions.
- Animations must be short, lightweight, non-blocking, and respect reduced-motion settings.
- Do not ship generic default buttons, blank panels or nonfunctional controls.

## Player trust and safety
- Follow `ODD_AND_FOUND/SAFETY_AND_PRIVACY.md` and `ODD_AND_FOUND/ECONOMY_AND_MONETIZATION.md`.
- Keep cases fictional, lighthearted and age-appropriate. No graphic crime, real-world crime tutorials, violence, weapons, or sensitive personal data.
- No paid random recruitment, paid clue advantages, pay-to-win, artificial waiting, fake scarcity, deceptive offers, or repeated purchase pressure.
- Staff are fictional NPC coworkers. Never represent them as real players.
- Custom free text is out of scope for the MVP unless Roblox TextService filtering and moderation flows are designed and tested.

## Social systems
- Follow `ODD_AND_FOUND/COOP_AND_COMPETITION.md` for optional shared co-op and fair competition.
- Solo play is always complete; no player waits for matchmaking.
- Co-op shared clue state and Case Race scoring are server-authoritative. Time is only a tie-breaker. Never fake players or grant paid advantages.

## Testing and reporting
- Test solo first, then two-player co-op, then reconnect/leave behavior.
- Check Output for errors and test a complete case from start to conclusion.
- Distinguish implemented, simulated, and manually tested behavior.
- Do not publish or configure production monetization.


## Autonomous development and token efficiency
- The approved product decisions and answers are in `ODD_AND_FOUND/DECISIONS_AND_FAQ.md`. Do not ask the owner to repeat or decide anything already covered there.
- The five ordered implementation stages are in `ODD_AND_FOUND/DEVELOPMENT_PROMPTS.md`. Complete and test each stage before continuing.
- Read the active specification once per task/stage, not repeatedly. Avoid repeated broad inspections, repeated summaries, unnecessary documentation, speculative feature work and nonfunctional placeholders.
- Prefer making the next concrete code change over explaining plans. Keep status messages brief.
- Continue to the next stage automatically while context, usage and tools allow. Update `ODD_AND_FOUND/PROJECT_STATE.md` at each stage boundary or before stopping, including exact next action.
- If blocked by unavailable tools, continue independent work. Ask the owner only for a genuinely required external permission/action.
