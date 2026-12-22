# The Clue Bureau — Claude Development Prompts

Use these prompts **one at a time, in order, in the same Claude conversation** whenever possible. Do not paste all five at once. Each stage should be implemented, saved and tested before sending the next prompt.

The prompts are intentionally staged so Claude spends tokens building the game, not repeatedly planning or rewriting existing systems.

## Shared rules for every stage
- Repository: `https://github.com/unknown534g/The-Clue-Bureau.git`
- Branch: `game/odd-and-found`
- Read the active source of truth in root `CLAUDE_TASK.md`, `AGENTS.md`, and the relevant files inside `ODD_AND_FOUND/`.
- The only Roblox place for this game is `D:\ClueBureau.rbxl`. Never open or modify `D:\QuipClub.rbxl` or reuse any QuipClub/previous-project scripts, assets, IDs, remotes, code or place files.
- Work in the existing Clue Bureau project once created. Do not recreate working systems or start over.
- Keep the game UI-first with a polished 2.5D miniature office made primarily from layered 2D illustrations and ScreenGui. All coworkers and human characters must be drawn 2D art, never Roblox avatars or 3D character models. ViewportFrames are optional for non-character objects only. No walkable 3D map.
- Keep solo play complete. Co-op and competition are optional social modes, never a requirement to progress.
- Keep content fictional, lighthearted and age-appropriate.
- Make all progress and rewards server-authoritative. Validate all client requests.
- Save often. Test actual game behavior. Clearly separate implemented, simulated and manually tested features.
- Avoid repeated inspections, unnecessary abstractions, long status narration and documentation that does not help implementation. Inspect the project once at the start of a stage, identify the smallest next change, then build it.
- Do not publish, spend Robux, configure live products or invent Marketplace IDs unless the owner explicitly approves that later.

---

## PROMPT 1 — Build the first complete playable mystery

Continue from the `game/odd-and-found` branch. Read the project rules and the relevant specifications, especially:
- `ODD_AND_FOUND/CLAUDE_TASK.md`
- `ODD_AND_FOUND/GAME_DESIGN.md`
- `ODD_AND_FOUND/CORE_GAMEPLAY.md`
- `ODD_AND_FOUND/CONTENT_BIBLE.md`
- `ODD_AND_FOUND/ONBOARDING_AND_PACING.md`
- `ODD_AND_FOUND/UI_VISUAL_DESIGN.md`
- `ODD_AND_FOUND/TECHNICAL_ARCHITECTURE.md`

If the fresh Clue Bureau place does not exist yet, create a new Baseplate place and save it as `D:\ClueBureau.rbxl`. Verify the active Studio document before writing. Never touch `D:\QuipClub.rbxl`.

Build a polished, genuinely playable first version of **The Clue Bureau**:

1. **Agency home:** a charming, clean 2.5D miniature detective office with one obvious `Open Case` action. Use a well-composed ScreenGui and a small ViewportFrame diorama only where it improves the experience and works reliably.
2. **Starter mystery:** fully implement `The Moonlight Medal Mix-Up` with its characters, scene/evidence interactions, clue notebook, evidence board, deduction and clear solution explanation.
3. **Fair evidence:** use the authored evidence chain in `CONTENT_BIBLE.md`. Every conclusion must be supported by discoverable clues. Allow players to revisit evidence and retry a wrong deduction without losing progress.
4. **First-minute accomplishment:** a first-time player starts investigating within 15 seconds and records a genuinely useful clue within 60 seconds. The clue should be earned by observing/comparing the fair photo and event schedule. Show understated feedback: the clue card enters the file, a small stamp appears, and progress changes to `1 lead found`. No exaggerated praise, fake rewards, confetti spam or long tutorial.
5. **Case resolution:** finish with an explanation that connects the actual evidence to the solution, a casebook completion stamp, and a clear return to the agency.
6. **Initial identity choice:** after the case, let the player choose one of three distinct starter NPC coworkers and one simple office identity detail. Show the coworker's personality and contribution clearly. Do not build the full hiring economy yet.
7. **Responsive and accessible UI:** desktop, tablet and phone layouts; readable text; mouse/touch input; every visible button functional; reduced-motion and sound settings where practical.

Keep this milestone focused on one excellent, complete case. Do not start co-op, Case Race, global leaderboards, the shop, multiple cases, visitors or complex progression in this stage. Do not create placeholder buttons for unfinished features.

Save the place and source frequently. Test the full case in Play mode from start to solution, verify the first clue timing, check narrow/mobile layout, and fix Output errors before reporting.

**Done means:** the player can open the case, discover and record clues, reach a fair deduction, see the explained solution, receive a casebook stamp, choose a starter coworker, and return to the office. Report the actual saved place path, tested flows and remaining blockers.

---

## PROMPT 2 — Build hiring, agency identity, progression and more cases

Continue from the working Clue Bureau project. Do not rebuild the home screen or starter case. Read:
- `ODD_AND_FOUND/AGENCY_AND_STAFF.md`
- `ODD_AND_FOUND/PLAYER_IDENTITY_AND_PROGRESSION.md`
- `ODD_AND_FOUND/CONTENT_BIBLE.md`
- `ODD_AND_FOUND/TECHNICAL_ARCHITECTURE.md`
- `ODD_AND_FOUND/ECONOMY_AND_MONETIZATION.md`

Build the agency-management loop:

1. **Recruit board:** show a roster of memorable named NPC coworkers with distinctive portraits/silhouettes, personality, specialty and a plain-language description of what they contribute. Let players inspect candidates and recruit them through earned Case Credits/reputation. Starter choice remains permanent and respected; no paid random recruitment.
2. **Staff collection and assignment:** let players view owned coworkers, choose an active teammate before a case, and see them represented in the office. Start with a small active-team limit. Coworker abilities may change optional interactions or presentation, but never hide essential clues or make a case impossible without a specific coworker.
3. **Agency identity:** implement a personal Agency Card with preset agency title/motto, detective rank/specialty, signature stamp, accent, office theme, selected coworkers and casebook mementos. Avoid public free-text in this stage unless filtering and moderation are properly implemented.
4. **Customization:** create a small but meaningful set of earnable office themes, desk/furniture items, dossier looks, board styles and profile details. Preview before equipping. Do not add dozens of low-quality items.
5. **Progression:** add one clear soft currency (Case Credits) and Agency Reputation. Explain how they are earned and spent. No upkeep, rent, energy, decay, forced daily streaks or multiple confusing currencies.
6. **Persistence:** implement a versioned server-side profile schema with safe defaults, UpdateAsync, error handling and migrations. A temporary DataStore failure must not overwrite valid saved data with defaults. Use a separate test environment/keyspace and never risk production data.
7. **More cases:** add 2–3 short, high-quality cases using the case-writing template. Each must have a coherent timeline, fair clue chain, solution and mobile-readable interactions. Avoid repetitive reskins.

Keep the systems simple and interconnected. Do not let staff bonuses become pay-to-win or mandatory. Do not introduce the paid shop yet.

Test first-time onboarding, hiring, assignment, customization, earning/spending currency, saving and reopening, and failure-safe loading. Report what genuinely works.

---

## PROMPT 3 — Build Co-op Investigation for friends

Continue from the existing working project. Preserve solo cases, staff, identity, progression and saved data. Read `ODD_AND_FOUND/COOP_AND_COMPETITION.md`, `CORE_GAMEPLAY.md`, `TECHNICAL_ARCHITECTURE.md` and `SAFETY_AND_PRIVACY.md`.

Implement **Co-op Investigation** for 2–4 players:

1. Players can create/join an investigation with friends using supported Roblox invitation/join features. Do not create off-platform contact systems or fake online players.
2. All players in one co-op session investigate the exact same case instance and contribute to one shared evidence notebook/board.
3. Each player can inspect evidence, discover clues, pin evidence cards and suggest connections. Shared updates should appear reliably for everyone.
4. Add optional lightweight roles (Detail Spotter, Archive Reader, Pattern Finder, Case Lead). Roles change convenience/presentation only; every required clue remains available to everyone.
5. Let the team review evidence and agree on the final deduction. Use clear voting or a team-confirm action. Avoid requiring free-text chat.
6. If a player disconnects, the case continues for the remaining players. Handle host departure safely and prevent duplicate rewards.
7. A solo player can always start and finish the case without matchmaking or waiting.
8. Award fair shared completion rewards to participants. Optional commendations recognize helpful actions without shaming or ranking teammates negatively.

Use server-authoritative case state, clue discovery, membership and rewards. Validate membership, case phase, clue IDs and request rates. Do not trust client claims. Keep profile privacy intact.

Test 2-player and 4-player sessions, simultaneous clue actions, player departure, host departure, late join behavior, duplicate requests and solo fallback. Do not start global matchmaking or cross-server queues unless the basic same-server friend flow is reliable and the user explicitly asks for it.

---

## PROMPT 4 — Build fair competition and replay goals

Continue from the existing project. Preserve co-op and solo play. Read `ODD_AND_FOUND/COOP_AND_COMPETITION.md`, `PLAYER_IDENTITY_AND_PROGRESSION.md` and `TECHNICAL_ARCHITECTURE.md`.

Implement **Case Race** as an optional competitive mode:

1. Every competitor receives the same fixed case version, evidence, rules and answer options.
2. Players investigate independently. They must not see another player's answers before submitting their own.
3. Calculate Case Score on the server using transparent factors: correct final deduction, essential clues discovered, valid evidence connections and optional observation bonus.
4. Accuracy and evidence quality matter more than speed. Time can only be a tie-breaker.
5. Add personal bests first, then friends/party comparison. Build global leaderboards only if data integrity and privacy are solid.
6. Give everyone a fair completion reward. Better placements may earn cosmetic recognition, never gameplay power or exclusive essential clues.
7. Allow unlimited practice/replays without entry fees, energy systems or paid retries. Prevent duplicate reward exploits.
8. Add a concise result screen explaining the score so it feels fair.

Do not use streak loss, fake scarcity, countdown pressure, public shaming or insulting labels. Never fake player counts or leaderboard entries.

Test identical case versions, scoring consistency, ties, replay behavior, simultaneous submissions, exploit attempts and privacy. Ensure the solo and co-op case loops remain unchanged.

---

## PROMPT 5 — Build the cosmetic economy, shop and final polish

Continue from the existing working project. Preserve all completed systems. Read `ODD_AND_FOUND/ECONOMY_AND_MONETIZATION.md`, `UI_VISUAL_DESIGN.md`, `SAFETY_AND_PRIVACY.md` and the release-readiness section of `ROADMAP_AND_ACCEPTANCE.md`.

Build the post-MVP monetization foundation:

1. Create a polished catalog/shop that fits the 2.5D detective-office art direction.
2. Focus on optional personalization: office sets, furniture, coworker outfits/poses, dossier covers, evidence-board styles, profile frames, signature stamps and desk mascots.
3. Add fixed-content case expansions only when each product clearly previews the included cases and story content. Keep the main game and essential clues fully playable for free.
4. Preview the actual item in the office/profile before a purchase prompt. Show exact contents and current price. Clearly identify permanent ownership versus any recurring purchase.
5. Use official Roblox MarketplaceService flows correctly, with server-side entitlement checks and secure receipt processing for Developer Products where relevant.
6. Keep product IDs and prices as explicit unconfigured placeholders. Do not invent IDs, create live products, set prices, publish, spend Robux or trigger real purchase prompts without the owner's later explicit approval.
7. No paid clues, hints, answers, retries, staff power, score boosts, paid random recruitment, loot boxes, entry fees, artificial waiting, fake discounts, false scarcity or repeated purchase pressure.
8. Keep free earnable cosmetics and regular free content worthwhile.
9. Polish the entire UI and interaction flow across desktop, tablet and phone. Check performance, loading, save/load recovery, sound/reduced-motion settings, and all visible buttons.
10. Do a complete regression test of solo, co-op, Case Race, staff, customization and purchase-preview flows.

Do not claim the game is launch-ready unless all release checks are actually completed. End with a clear report of implemented features, manually tested flows, untested devices, Output errors and remaining release blockers.

