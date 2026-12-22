# Decisions & FAQ — The Clue Bureau

This file answers common implementation questions in advance. These are approved project defaults. Claude should use them rather than asking the owner to make routine design decisions. If a technical choice is not listed, choose the simplest maintainable option that preserves the product pillars, record the choice in the handoff, and continue.

## Product identity
**Q: What are we building?**  
A: The Clue Bureau, a whimsical detective-agency mystery game for Roblox. Players solve unusual fictional cases, hire memorable NPC coworkers, personalize an agency office, and optionally investigate with friends or compete.

**Q: Is this QuipClub?**  
A: No. It is a new game and a new Roblox place. Do not reuse QuipClub gameplay, code, remotes, assets, UI, IDs or place files.

**Q: What is the name and tagline?**  
A: Working title **The Clue Bureau**. Tagline **Every clue leads somewhere.** These are provisional brand decisions, not trademark or Roblox-name clearance.

## Project and tools
**Q: Which repository and branch?**  
A: Repository `https://github.com/unknown534g/The-Clue-Bureau.git`; branch `game/odd-and-found`. Never use `main` or `game/quipclub-ui-party` as the active specification branch.

**Q: Which Studio place should I edit?**  
A: Create a fresh Baseplate and save it as `D:\ClueBureau.rbxl`. Verify the active Studio document before making changes. Never open, modify or overwrite `D:\QuipClub.rbxl`.

**Q: Can I ask for a screenshot, ZIP upload or manual copy of files?**  
A: No routine upload/download loop. Work in the connected repository and Studio environment. Use available repo/Studio integrations. Only report a specific blocker if the required tool or permission truly is unavailable.

**Q: What if a tool, Roblox Studio bridge or asset is unavailable?**  
A: Do not invent success. Implement the closest working feature possible with tools that are available, record the exact limitation, and continue with independent tasks. Ask the owner only if a specific permission or external action is genuinely required.

**Q: Should I read every old file in the repository?**  
A: No. Read root `CLAUDE_TASK.md`, root `AGENTS.md`, then the exact active files listed in `ODD_AND_FOUND/CLAUDE_TASK.md`, and `ODD_AND_FOUND/DEVELOPMENT_PROMPTS.md`. Other root documents and other branches are historical and not active requirements.

## Game format and camera
**Q: Is this a full 3D world?**  
A: No. It is a UI-first, stylized 2.5D experience. Players do not walk around a map. ScreenGui holds the real game interaction. Use a small number of ViewportFrames for a miniature office diorama, coworker portraits and evidence objects only when they improve the experience.

**Q: What should it look like?**  
A: A charming, premium miniature detective office: warm paper, ink navy, coral/teal/mustard accents, layered dossiers, expressive illustrated/3D characters, soft depth and clear typography. See `UI_VISUAL_DESIGN.md`. Never sacrifice readability for decoration.

**Q: What if a 3D ViewportFrame is too costly or unreliable?**  
A: Build a polished layered 2D diorama first. Add ViewportFrames selectively. Do not create a walkable world or let 3D asset work block the playable case.

## Gameplay
**Q: What does the player do?**  
A: Open a case, inspect evidence, log clues, compare facts, connect evidence, make a deduction, see the explanation, then return to improve their agency.

**Q: What is the first case?**  
A: `The Moonlight Medal Mix-Up`. A medal is temporarily misplaced at a fictional invention fair through a harmless chain of labeling and storage mix-ups. It is not a murder/crime story. Use the exact evidence chain in `CONTENT_BIBLE.md`.

**Q: How soon must the player accomplish something?**  
A: Start within 15 seconds and record one genuinely useful, logically supported clue within 60 seconds. See `ONBOARDING_AND_PACING.md`. Use understated feedback: clue card enters the file, small stamp, "1 lead found". No fake rewards, corny praise or confetti spam.

**Q: How long is the first case?**  
A: Target 8–12 minutes, then adjust from playtests. No artificial timers or waits.

**Q: What if a player picks the wrong deduction?**  
A: Explain which clue they may have missed, allow them to revisit evidence and retry without losing progress or rewards.

**Q: Is the game playable alone?**  
A: Yes, completely. No matchmaking, friends or active public server are required to play the main case.

## Coworkers and hiring
**Q: Are hired staff actual players?**  
A: No. They are explicitly fictional NPC coworkers with portraits, personalities and roles.

**Q: Who are the initial coworkers?**  
A: Design seeds: Margo Quill (Archivist), Pip Wicket (Detail Spotter), Theo Tinker (Gadget Maker), Bea Bell (Conversation Coach), Juniper "June" Finch (Timeline Keeper), and Sol Button (Field Scout).

**Q: Which three should be offered first?**  
A: Offer Margo, Pip and Theo as the first starter choice. The others can be earned later. Let the player inspect all three and choose one; do not randomize the result.

**Q: Do coworkers provide exclusive clues or paid advantages?**  
A: No. All essential clues are available to every player. Coworkers add optional interactions, different presentation and personality, never pay-to-win or mandatory power.

**Q: Do staff need food, salary, energy, rent or upkeep?**  
A: No. No punishment for taking a break, no decay, no staff departure while offline.

## Identity and progression
**Q: How can every agency look different?**  
A: Combine office shell/theme, furniture, desk setup, evidence-board style, dossier cover, coworker outfit/pose, detective title, signature stamp, profile frame, casebook stamps and displayed case mementos.

**Q: Which currencies should exist?**  
A: Only one early soft currency: **Case Credits**, earned by playing. **Agency Reputation** is progression, not a second spendable currency. Do not introduce premium currency for the MVP.

**Q: What should progress unlock?**  
A: New coworker candidates, staff presentation, free office areas, furniture, cosmetic identity, ranks, casebook collections and more cases. Never unlock essential clues behind purchases or grind.

## Solo, co-op and competition
**Q: How many players?**  
A: Solo is first-class. Co-op supports 2–4 players. Case Race supports 1–4 independent competitors.

**Q: How does co-op work?**  
A: Friends investigate the same case instance and share one evidence board/notebook. Each can inspect and pin clues. Team decides the final answer. If someone leaves, remaining players continue. Every essential clue remains available to everyone.

**Q: What if one player is alone?**  
A: Start Solo Case immediately. Never show fake player counts or pretend NPCs are real players.

**Q: How does competition work?**  
A: Case Race gives everyone the same fixed case version, clue set and rules. Score is based on correct deduction, essential clues and valid evidence connections. Time is only a tie-breaker. Start with personal bests and friend comparisons; global leaderboards later.

**Q: Can players sabotage, shame or exclude each other?**  
A: No. No stealing clues, locking clues to roles, insulting ranks, public "worst player" lists or punishment for disconnecting.

## Content and safety
**Q: What mystery topics are allowed?**  
A: Harmless, fictional oddities: missing objects, mixed-up labels, strange inventions, schedules, art displays, unusual patterns, lost-and-found mix-ups and playful secrets. No graphic crime, violence, weapons, murder, real cases or crime tutorials.

**Q: Can players write their own public cases or messages?**  
A: Not in the MVP. Use curated content and preset name/motto choices. Any future user text requires Roblox TextService filtering and moderation/report flows.

**Q: Can the game use Toolbox assets?**  
A: Only if ownership and license/permission are clear and asset quality is verified. Prefer original procedural art and simple geometry. Do not copy other games' art or UI.

## Persistence and engineering
**Q: What is authoritative?**  
A: The server validates case progress, clue discoveries, deduction completion, rewards, Case Credits, reputation, hired staff, inventory, cosmetics, co-op state and competition score. Client is presentation and input only.

**Q: When should DataStores be added?**  
A: After the solo vertical slice works. Use versioned schema, UpdateAsync, pcall/error handling and test-only data keyspace. If Studio API access is unavailable, implement a safe test adapter/mock and report the limitation. Never overwrite a valid profile with defaults after a load failure.

**Q: Should the architecture be complex?**  
A: No. Use a small modular Luau shared/server/client structure. No large framework or premature abstraction. Build only the systems needed for the current milestone.

## Monetization
**Q: How should the game earn Robux?**  
A: Later, optional cosmetics and fixed, previewable story expansions: office sets, furniture, coworker outfits/poses, dossier skins, board styles, identity frames/stamps and desk mascots. Keep core cases and essential clues free.

**Q: Can a premium coworker be stronger?**  
A: No. No pay-to-win, premium clue access, paid hints, answers, retries, score boosts or role advantages.

**Q: Can I build the shop now?**  
A: Design the catalog, but no live purchases in the prototype. No live Marketplace IDs, prices, real purchase prompts, publishing or Robux spend without explicit approval.

**Q: What about loot boxes, fake sales or timers?**  
A: Never. No paid random recruitment, loot boxes, fake scarcity, deceptive discounts, artificial waiting, energy gates, punitive streaks or repeated purchase pressure.

## Autonomous working rules
1. Do not ask the owner questions already answered here or in the active specs.
2. Do not ask for approval on ordinary design decisions. Use these defaults; if a minor detail is open, choose the simplest high-quality option and note it.
3. Read the active specs once at the beginning of a stage. Do not repeatedly reread the entire repository.
4. Follow the five stages in `DEVELOPMENT_PROMPTS.md` in order. Complete and test a stage, save/commit progress, update `PROJECT_STATE.md`, then continue to the next stage automatically while time/context/tool access allows.
5. If usage/context runs out, leave a concise handoff in `PROJECT_STATE.md` with exact completed work, current blockers, changed files, tests run, and the next specific task. Do not leave the project in an ambiguous state.
6. If a technical tool is unavailable, continue other tasks that do not depend on it. Do not ask the owner to upload ZIPs or repeat setup unless absolutely necessary.
7. Ask only when an irreversible or account-level action is required, such as publishing, spending Robux, configuring live products, deleting an existing project, accessing private personal data, or granting new permissions. These actions are outside the current task anyway.
8. Never claim a build/test/save/commit/push succeeded unless the tool confirms it.
