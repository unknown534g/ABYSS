# Roadmap & Acceptance Criteria

## Principle
Build one small, polished, complete case before expanding into a detective-management platform. Avoid feature sprawl. Every milestone should end with a working, testable experience.

## Milestone 0 — Clean project setup
- Create a fresh Baseplate place and save as `D:\ClueBureau.rbxl`.
- Confirm the correct Studio document before writes.
- Create a new source tree according to TECHNICAL_ARCHITECTURE.md.
- No QuipClub project/place/assets/code are opened or reused.
**Pass when:** the new place opens from disk, has the expected hierarchy, and a minimal UI boots without errors.

## Milestone 1 — First-minute experience + one complete solo case
- Agency home with 2.5D office diorama.
- One prominent Open Case action.
- The Moonlight Medal Mix-Up case, from briefing to solution.
- 6–8 useful evidence items, clear notebook, one deduction flow, retries and solution explanation.
- First clue logged inside 60 seconds.
- Desktop and phone layouts.
**Pass when:** a new tester reaches a meaningful clue in under 60 seconds and finishes the case in an 8–12 minute target session; no unsubstantiated or arbitrary solution steps; no Output errors.

## Milestone 2 — Agency identity + recruit choice
- Three initial coworkers with portraits, roles, personality and exact contribution.
- After first case, choose one of three starter coworkers.
- Basic agency profile card, signature stamp and one office accent/theme.
- Show staff on the office diorama or agency card.
**Pass when:** the player can distinguish the three candidates and understand each role; selection persists in a test profile.

## Milestone 3 — Reliable progression and persistence
- Case Credits and Agency Reputation.
- Earned staff roster and a small set of furniture/identity unlocks.
- Versioned server-side player profile and safe migration path.
- No pressure timers, upkeep, decay or currency selling.
**Pass when:** earned state saves/reloads safely and a simulated datastore failure does not reset a valid profile.

## Milestone 4 — Optional two-to-four-player co-op
- Join/create investigation sessions using supported Roblox systems.
- Shared case state and evidence board.
- Clear host permissions and disconnect behavior.
- No requirement to find another player for solo progression.
**Pass when:** two-player full case works; host leaving does not corrupt progress; private profile information stays private.

## Milestone 5 — Fair Case Race competition
- Same fixed case version and identical clues/rules for all competitors.
- Personal-best score based on correct deduction, essential clues and evidence connections; time is a tie-breaker only.
- Personal record first, then friends/party comparison; wider leaderboard later if validated.
- No paid entry, hints, extra retries, boosts or streak punishment.
**Pass when:** repeated runs use consistent scoring, players can explain how score is calculated, and replays cannot grant duplicate rewards.

## Milestone 6 — More cases and deeper agency features
- Add 2–3 new cases using the content template.
- Add coworker familiarity, alternate authored dialogue and optional case interactions.
- Add a few additional office spaces and cosmetics earned in play.
- Optional read-only agency visits after privacy controls are ready.
**Pass when:** each added case passes clue consistency review and mobile readability review.

## Milestone 7 — Shop prototype only
- Build a nonfunctional shop preview UI if requested.
- Add cosmetic catalog data and ownership mock states, no real purchase prompts.
- No live Marketplace IDs, no product config and no publishing.
**Pass when:** every item preview clearly explains exactly what is included and has no gameplay advantage.

## Milestone 8 — Release-readiness review
- Full mobile/device test.
- Performance and memory review, save/load resilience, co-op validation.
- Roblox moderation/privacy/accessibility review.
- Test title/logo/icon/thumbnail at small sizes.
- Confirm real product catalog only after owner approval.
- Do not publish from this task.

## Final handoff checklist
Claude must report:
1. Exact place path and whether it reopened successfully.
2. What is implemented versus not implemented.
3. First-minute test result and elapsed time.
4. Full case test result.
5. Device sizes tested.
6. Save/load test result.
7. Co-op test result, if reached.
8. Server/client Output errors.
9. Exact remaining blockers.
No claims of testing without actual execution.
