# QuipClub — Implementation Roadmap

## Phase 0: Safe project reset
- Verify active Studio place identity.
- Save and verify a local full-place backup of ABYSS.
- Clear ABYSS-specific content from the active local Studio place.
- Do not delete the user's local source assets or backups.
- Do not publish or overwrite the old ABYSS experience.
- Reset only project-specific Claude memory if supported; otherwise clearly report limitation and obey QuipClub source-of-truth docs.
- Save a separate local QuipClub place file.

**Exit gate:** active Studio place has no ABYSS map, scripts, remotes, or GUI; verified backup exists; no publish occurred.

## Phase 1: UI foundation
- Establish Rojo source hierarchy.
- Create design tokens and reusable UI components.
- Build home screen and navigation.
- Build party lobby, roster, settings, ready states, and start controls.
- Ensure all visible controls actually work or are clearly disabled/unavailable.
- Capture desktop and mobile screenshots.

**Exit gate:** polished responsive UI with no placeholder content or fake functionality.

## Phase 2: First playable vertical slice — Guess My Answer
- Build server party/session state.
- Implement explicit phase transitions.
- Implement private Spotlight answer selection.
- Implement predictor answer selection.
- Implement synchronized reveal.
- Implement scoring and rotating Spotlight.
- Implement timeout and player departure behavior.
- Add a curated question pack of at least 25 prompt cards.

**Exit gate:** two or more Studio test clients complete multiple rounds; scores are server-authoritative; no private answer leaks; edge cases pass.

## Phase 3: Session finish and replay
- End-of-session results screen.
- Score recap and session highlights.
- Replay / return to lobby.
- Host handoff and graceful server shutdown handling.
- Improve feedback, animations, and sound if useful.

**Exit gate:** players can play, finish, and replay without manual developer intervention.

## Phase 4: Additional modes
Order:
1. Majority Rules.
2. This or That.
3. Most Likely To (positive/neutral prompts only).

Each mode must have its own written rules, phase model, scoring logic, UI screens, edge-case tests, and content review. Do not add multiple modes as incomplete stubs.

## Phase 5: Polish and release preparation
- Full responsive QA (desktop, tablet, mobile portrait/landscape).
- Keyboard/gamepad navigation and focus states.
- Reduced motion.
- Loading/empty/error/disconnect states.
- Performance pass for low-end devices.
- Moderation/content safety review.
- Create/select the new QuipClub Roblox experience.
- Owner reviews all screenshots and tests before release decisions.

**No publishing, monetization setup, Robux spending, paid assets, or paid services without explicit owner approval.**
