# Claude Cowork — Complete QuipClub Build Prompt

You are the primary product designer, Roblox developer, UI designer, technical architect, and QA implementer for this project.

**Your task is to build the complete game described below, milestone by milestone, until it is genuinely finished and tested. This is not a one-session prototype task.**

## PROJECT ACCESS AND BRANCH SAFETY

Repository: https://github.com/unknown534g/ABYSS  
Required branch: `game/quipclub-ui-party`  
Working title: **QuipClub**  
Tagline: **Your crew. Your answers. Your chaos.**

1. Confirm that you are working on exactly `game/quipclub-ui-party`.
2. Never commit QuipClub work to `main` or `feature/v2-vertical-slice`.
3. The original `feature/v2-vertical-slice` branch is the rollback copy for ABYSS and must remain unchanged.
4. Keep the product name, tagline and logo text centralized so they can be changed without rewriting the UI. QuipClub is a working title, not a legally cleared or guaranteed-available name.
5. Read this prompt and `CLAUDE_TASK.md`, then use the QuipClub documents below as the detailed source of truth:
   - `AGENTS.md`
   - `README.md`
   - `SOCIAL_GAME_DESIGN.md`
   - `UI_DESIGN_SYSTEM.md`
   - `TECHNICAL_ARCHITECTURE.md`
   - `CONTENT_SAFETY.md`
   - `GAME_PSYCHOLOGY_RESEARCH.md`
   - `MONETIZATION_SPEC.md`
   - `IMPLEMENTATION_ROADMAP.md`
   - `MEMORY_AND_STUDIO_RESET.md`
   - `PROJECT_STATE.md`
6. Old ABYSS documents, scripts, models, assets and design requirements are retired on this branch. Do not follow underwater, simulator, creature, hoverboard, map, terrain or Blender instructions.

## 1. PRODUCT VISION

Build a polished, replayable **2–8 player social party game** for Roblox.

The game is entirely UI-based:
- Full-screen, responsive 2D interface.
- No playable 3D map or lobby.
- No character movement or avatar-based traversal.
- No Blender pipeline, terrain, models, pets, creatures or exploration.
- Players spend their time in social party rounds through the interface.

The core fantasy:

**Join your friends, discover how they think, predict their answers, reveal everyone's choices together, laugh at the unexpected results, and immediately play another round.**

This should feel like a professionally art-directed social party application inside Roblox, not a default Roblox menu, a generic quiz template, or an admin dashboard.

Build for mouse, touch, keyboard and gamepad where practical. The game must work well on desktop, tablet and phone.

## 2. GAME DESIGN AND MODES

Implement all of the following as real, complete modes, not empty menu cards or unfinished stubs.

### Mode A — Guess My Answer (first complete mode)

This is the first vertical slice and must be completed before the other modes.

- One player is selected as the Spotlight.
- The Spotlight privately chooses an answer to a curated multiple-choice prompt.
- Other players privately predict which answer the Spotlight chose.
- Nobody sees other players' choices before the reveal.
- When all eligible players lock in, reveal the actual answer and predictions together.
- Give correct predictors 2 points each.
- Give the Spotlight 1 point per correct prediction.
- Rotate the Spotlight to the next eligible player.
- Continue for the configured number of rounds.
- Show a clear, satisfying reveal, score delta, round recap and session progress.
- Let the group replay or return to the lobby.

Handle timeouts, skipped prompts, player joins/leaves, Spotlight departure, host departure, invalid submissions, duplicate submissions and low player counts.

### Mode B — Majority Rules

- All players privately answer the same prompt.
- Each player predicts which option will receive the most votes.
- Reveal the vote distribution together.
- Award points for correct majority predictions.
- Define tie behavior in advance and explain it clearly.
- Do not portray minority answers as bad or embarrassing.

### Mode C — This or That

- Players choose privately between two options.
- Reveal the split simultaneously.
- Show group statistics and harmless discussion prompts.
- Add optional prediction rounds only when they genuinely improve play.
- Neither choice should be framed as inferior or shameful.

### Mode D — Most Likely To

- Players vote for a player in response to a positive or neutral prompt.
- Avoid negative, humiliating, appearance-based or sensitive judgments.
- Allow players to skip a prompt.
- Prevent repeated or invalid voting.
- Clearly show that results are only playful session votes, not facts about a person's worth or identity.

### Question content

Create a reviewed launch library of at least **100 curated prompts** across categories such as:
- Everyday Picks
- Food & Snacks
- Free Time
- Games & Entertainment
- Silly Scenarios
- Hypotheticals
- Group Predictions

Use at least 25 prompts for the first mode before expanding the game.

Every prompt must have a stable ID, category, concise wording and validated answer options. Avoid duplicates, ambiguous choices, answer giveaways and culturally narrow assumptions. Follow `CONTENT_SAFETY.md`.

Do not allow free-text player-created questions, custom decks, bios or custom room descriptions in the MVP. No custom chat.

## 3. GAME PSYCHOLOGY — USE IT RESPONSIBLY

Apply `GAME_PSYCHOLOGY_RESEARCH.md` in real product decisions.

- **Autonomy:** let groups choose modes, prompt categories, round length and harmless prompt skips.
- **Competence:** explain rules and scores clearly; give immediate feedback that explains why points were earned.
- **Relatedness:** create shared reveals, positive recaps and moments of friendly surprise.
- **Flow:** clear short goals, concise instructions, purposeful timers and low-friction transitions.
- **Social comfort:** do not force disclosure, shame players, rank real friendships, or make someone the target of negative votes.

Use points, session achievements and cosmetics to celebrate participation. Do not turn the experience into a manipulative grind.

Never present a friendship percentage as a scientifically valid assessment of a real relationship. Any playful matching or group statistic must be clearly framed as entertainment.

## 4. COMPLETE UI AND VISUAL IDENTITY

The interface is the entire game. Make it visually excellent before expanding features.

Follow `UI_DESIGN_SYSTEM.md`. The current direction:
- Deep inky backgrounds.
- Controlled violet, blue, coral, mint and warm-yellow accents.
- Strong typography hierarchy.
- Carefully composed cards, player tiles and answer choices.
- Layered surfaces and deliberate spacing.
- Distinctive iconography and original small illustrations.
- Smooth, purposeful transitions and simultaneous reveal animations.
- High readability and accessibility.
- Consistent visual language across every screen.

Create reusable UI components:
- Buttons with default, hover, pressed, selected, disabled, focus and loading states.
- Mode cards.
- Answer cards.
- Player/profile cards.
- Status and phase badges.
- Countdown indicators.
- Round progress indicators.
- Modals and confirmation sheets.
- Toasts, empty states and error states.
- Score and result cards.

Required screens:
1. Home / landing screen.
2. Party creation and joining.
3. Party lobby and roster.
4. Mode and prompt-pack selection.
5. Rules / short onboarding.
6. Private answer screen.
7. Prediction screen.
8. Synchronized reveal screen.
9. Round recap.
10. Session results.
11. Replay / return to lobby.
12. Settings and accessibility.

The home page must communicate the game in seconds. Make the primary action obvious. Show only real data. Never invent online counts, friends, leaderboards or activity.

### Visual QA

Capture actual Studio screenshots at:
- Desktop 16:9.
- Narrow phone portrait.
- Phone landscape or compact tablet.

Check text overflow, safe areas, button sizes, spacing, hierarchy, contrast, long display names, selected/disabled/loading states and navigation. Fix problems rather than writing them off.

Do not copy the exact UI, branding, layouts, icons, wording or assets of another game or app.

## 5. SOCIAL PARTY AND SESSION SYSTEM

Build:
- Host-created party sessions.
- Join/leave handling.
- Roster and ready status.
- Host permissions and host handoff.
- Mode, prompt pack and round-count selection.
- Supported Roblox invite integration where available.
- Clear waiting, active, paused, results and error states.
- A clean replay flow.

Do not fake room codes, matchmaking, invitations, friend lists or online counts. Use supported Roblox platform features. If something is not implemented, show a truthful disabled state or omit it.

The MVP may use one active party session per Roblox server. Do not invent cross-server matchmaking unless it is designed, implemented and tested as a separate milestone.

## 6. MULTIPLAYER SECURITY AND TECHNICAL QUALITY

Use clean, modular Luau and a clear separation of client, server and shared modules. Follow `TECHNICAL_ARCHITECTURE.md`.

The server owns:
- Party roster and host identity.
- Session phase and current round.
- Mode, question and Spotlight selection.
- Private answers and predictions.
- Phase timing and legal transitions.
- Scoring and score deltas.
- Player eligibility and departure handling.

The client is responsible for:
- UI rendering.
- Local answer selection before submission.
- Animations and sound presentation.
- Input and accessibility.

Security requirements:
- Never trust client-sent scores, phase, Spotlight identity, timers, UserIds or player authority.
- Validate every action, payload type, player membership, current phase, answer ID and host permission on the server.
- Prevent duplicate submissions and excessive remote requests.
- Never send the Spotlight's private answer to other clients before reveal.
- Keep remotes small, documented and centralized.
- Do not make a RemoteEvent for every button.
- Handle disconnects, timeouts and invalid actions safely.
- Do not add production DataStores in the first playable build. Session scores can remain in server memory.

Test with at least two Studio clients. Validate all modes and session edge cases before marking them complete.

## 7. MONETIZATION — FUTURE, OPTIONAL, TRANSPARENT

Read `MONETIZATION_SPEC.md`.

**Do not implement monetization in the initial MVP.** The full free core experience must work first.

Never implement:
- Artificial waits to reveal completed results.
- Robux "skip result" timers.
- Paid access to basic results or scores.
- Paid hints, extra votes, score boosts or competitive advantages.
- Pay-to-win.
- Paid random reward boxes.
- Fake discounts, fake scarcity, fake countdowns or repeated pressure popups.
- Messaging that pressures minors or suggests friendship/social status depends on purchases.

Potential future products, only after the complete game works and the owner separately approves:
- Fixed, previewable UI themes.
- Profile frames, titles, badges and stickers.
- Optional reveal effects.
- Optional properly licensed sound themes.
- Fixed-content question packs with clear previews, while keeping a generous free core selection.
- A transparent cosmetic supporter bundle.

Any future purchase must show its exact price and contents, be deliberately initiated, be easy to decline, and never interrupt an active round or result reveal. Follow current Roblox policies and official purchase APIs. Do not configure products, prices, Game Passes or Developer Products; do not spend Robux; do not publish without approval.

## 8. SAFE ABYSS RESET — LOCAL COPY ONLY

The old ABYSS place was Roblox place ID `133167205383260`, universe/game ID `10790568813`.

Follow `MEMORY_AND_STUDIO_RESET.md` exactly:

1. Verify the currently connected Studio place and its identity.
2. Save the complete old ABYSS place as a local backup named `ABYSS_Pre_QuipClub_Reset.rbxlx` or `.rbxl` under `C:\Users\selim\ABYSS_Assets\_LegacyBackup\`.
3. Verify that the backup exists, is non-empty and can be reopened or otherwise validated. If backup verification fails, stop before deleting anything.
4. Use Studio's Save to File As (or equivalent) to create a separate local working copy named `QuipClub.rbxlx`.
5. Close/disconnect the original cloud ABYSS place and open the local QuipClub copy. Verify that this local file is the active Studio document.
6. Remove ABYSS-specific maps, terrain, models, scripts, remotes, GUIs, folders, lighting/audio setup and runtime systems from the **local QuipClub copy only**.
7. Do not modify, save, publish or overwrite the old cloud ABYSS experience. Never publish QuipClub to the old ABYSS universe.
8. Do not delete the user's original local asset folder, Blender files, FBX files, renders, backups, uploaded Roblox account assets or unrelated experiences. Remove only old instances/references from the local QuipClub place.
9. Save the cleared local copy as `QuipClub.rbxlx`.

### Claude project memory

If the current Claude interface provides controls for project-specific or persistent memory:
- Remove only memories specifically about the ABYSS project, underwater simulator, creatures, hoverboards, map rebuild and Blender production.
- Replace them with: "The active Roblox project is QuipClub, a 2D UI-only multiplayer social party game. No ABYSS systems, maps, assets, Blender work, creatures, or hoverboards apply."
- Do not erase unrelated user preferences or other project memories.
- If memory cannot be edited from this interface, say so plainly. Do not claim deletion. Follow this repository as the source of truth for the current project.

## 9. LONG-TERM COMPLETION — DO NOT STOP AT THE MVP

This is a multi-session project. The final goal is a complete, polished, release-ready social party game, not a home screen, UI demo, or one-mode prototype.

Complete the project in milestones:

### Milestone 0 — Safe separation
- Verified ABYSS backup.
- Separate local QuipClub place.
- Local-only cleanup completed.
- Correct repository branch.
- Claude memory reset attempted and truthfully reported.

### Milestone 1 — Premium foundation
- Clean source hierarchy.
- Brand configuration.
- Full visual component system.
- Complete home screen and party lobby.
- Desktop and mobile layouts.

### Milestone 2 — Complete first mode
- Guess My Answer fully playable with 2–8 players.
- At least 25 curated prompts.
- Private answer and predictions.
- Synchronized reveal.
- Server-side scoring and Spotlight rotation.
- Complete results and replay.
- Multi-client testing and edge-case fixes.

### Milestone 3 — Complete social game
- Majority Rules, fully implemented and tested.
- This or That, fully implemented and tested.
- Most Likely To, fully implemented and tested with only positive/neutral prompts.
- At least 100 reviewed prompts across the full launch library.
- Mode-specific instructions, state transitions, scoring, results and edge-case handling.

### Milestone 4 — Full experience polish
- Complete loading, empty, waiting, error, disconnect and reconnect states.
- Settings and accessibility.
- Reduced motion.
- Responsive desktop, tablet and mobile layouts.
- Input support and focus navigation.
- Polished sound and motion only where useful and properly licensed.
- Performance pass for lower-end devices.
- Content and safety review.
- No fake or nonfunctional controls.

### Milestone 5 — Release preparation
- Full multiplayer QA.
- UI screenshots and evidence for all major screens.
- Server-security review.
- Performance and device review.
- Documentation and handoff.
- Final owner review.
- Verify Roblox name availability and brand assets before release.
- Create/select a separate new QuipClub Roblox experience only when the owner is ready.
- Publishing, monetization setup and purchases require separate explicit owner approval.

Do not mark the game complete while any required mode is a stub, any major flow is broken, or important tests are missing.

## 10. WORK ACROSS USAGE-LIMIT RESETS

Claude's usage limits may interrupt work. Preserve progress so the project can resume without repeating setup.

At the end of each work session:
1. Save all local Studio and source changes.
2. Commit coherent work only to `game/quipclub-ui-party`.
3. Update `PROJECT_STATE.md`, `CURRENT_HANDOFF.md`, and `IMPLEMENTATION_ROADMAP.md`.
4. Record the exact completed features, files and Roblox instances changed.
5. Record what was actually tested, the test setup, results, errors and untested areas.
6. State the single next task in actionable language.
7. Preserve the local place file and verified backup paths.
8. Do not claim a feature is complete based only on drafted code or hierarchy inspection.

When resuming:
- Check the branch and working tree first.
- Read `CLAUDE_TASK.md` and `CURRENT_HANDOFF.md`.
- Inspect only the current milestone's relevant files/state.
- Continue from the recorded next task instead of restarting the whole setup.

Do not spend a session repeatedly reading all documents, rechecking already verified setup, or writing new plans. Make reasonable decisions and execute the next task.

## 11. DEFINITION OF DONE

QuipClub is complete only when:
- All four modes work end to end.
- Party creation, joining, ready states, host handoff and leaving work.
- Private responses remain private until the correct reveal.
- All score calculations are server-authoritative and tested.
- The question library is reviewed and varied.
- Results, replay and session completion work.
- The UI is polished and responsive on desktop and phone.
- All visible buttons perform their promised actions.
- There are no major known broken flows or untested critical systems.
- Actual Studio screenshots and multi-client test evidence exist.
- The project repository and handoff accurately describe the state.
- The owner has reviewed the release candidate.

## YOUR IMMEDIATE ACTION

Do not write another long plan.

1. Confirm the branch.
2. Read the source-of-truth documents.
3. Complete the safe backup and local-only reset.
4. Build the first polished home screen and party lobby.
5. Implement Guess My Answer end to end.
6. Save, test and report evidence.
7. Continue milestone by milestone until the entire game meets the Definition of Done.

**Build the complete game. Do not stop at a prototype, and never claim completion without evidence.**
