# The Clue Bureau — Long-Term Agency Expansion Blueprint

Status: Approved product direction; design and production plan, not a claim that these systems are implemented.

## Product direction

The Clue Bureau is not intended to stop at a sequence of disconnected mystery levels. It should grow into a detective-agency management game. Investigations are the main way players earn reputation and Case Credits; the agency is the long-term project they build with those rewards.

The fantasy is: start with one modest office, earn a reputation, hire a distinctive team, open new rooms and branches, take on more interesting clients, and eventually operate a respected detective network.

Keep the experience UI-first and illustrated. Districts and branches are presented through designed scenes, case boards and office screens. Do not turn this into a walkable city or generic idle simulator.

## Three connected loops

### Investigation loop
1. Select an available case or client contract.
2. Read a short briefing and meet the relevant characters.
3. Inspect the scene, collect evidence and record observations.
4. Connect facts and make a fair deduction.
5. Read the solution and receive the advertised rewards.
6. Add the case stamp and memento to the Casebook.

A standard case should feel complete on its own. Early cases target approximately 8–12 minutes; longer chapter finales can be longer when the story justifies it.

### Agency loop
1. Spend earned Case Credits on clearly priced office cosmetics, furniture and eligible recruitment.
2. Earn Agency Reputation to unlock rooms, staff capacity, case categories and new districts.
3. Assign available coworkers to optional roles that change commentary, presentation or side activities, never essential clue access.
4. Display solved-case mementos and customize the Agency Card.
5. Open new client and case opportunities as the bureau earns trust.

Agency upgrades should create visible changes and useful choices. Do not add rent, wages, staff energy, upkeep, offline decay, forced waiting or chores.

### Return loop
- Daily Bureau Desk: a small set of rotating optional tasks.
- Daily Curio: one short, curated observation or matching puzzle.
- Weekly Client Contract: a slightly longer optional objective with a fixed, disclosed reward.
- Casebook collections: themed sets earned by playing.
- New content drops: case packs, office themes, coworkers and district stories.

A missed day must never erase progress, break a meaningful streak or remove an earned item. Do not use guilt messages, fake urgency or forced notifications. Return because there is something enjoyable to do, not because the game threatens to take something away.

## Agency growth stages

These are progression themes, not a requirement to build all stages now. Exact thresholds and prices must be playtested and kept in configuration data.

| Stage | Agency identity | New systems and content |
|---|---|---|
| 1. The Small Bureau | A single warm office and a starter coworker | Starter cases, Casebook, daily desk, first furniture choices |
| 2. The Growing Agency | A fuller headquarters | More staff candidates, an archive room, evidence room, office upgrades and client contracts |
| 3. The City Agency | A network across city districts | First branch office, district-specific cases, department assignments and local reputation |
| 4. The Regional Bureau | Several specialist branches | Multi-case story arcs, specialist coworker teams, branch identity sets and larger client projects |
| 5. The International Bureau | A recognizable agency network | Distinct city hubs, cross-branch campaigns, advanced Casebook collections and collaborative investigations |

The early game should not display locked future stages as a wall of grayed-out buttons. Reveal the next achievable goal and let the wider scale emerge as the agency grows.

## Office and department expansion

Use rooms as meaningful, illustrated management screens rather than empty maps:
- Reception: incoming clients, available contracts and case selection.
- Investigation Desk: active case, notebook and evidence board.
- Archive: Casebook, solved-case collections and related authored notes.
- Evidence Room: display shelves, case mementos and cosmetic organization.
- Staff Room: coworker roster, introductions, familiarity and assignments.
- Workshop: office furniture, decorations and visual customization.
- Branch Office: district identity, local case catalog and branch progress.

Only build a room when it has a clear player-facing purpose. Early room unlocks may initially be a new tab or scene panel; they do not need separate physical spaces.

## Staff management

Coworkers are authored NPC characters with distinct personalities and useful presentation roles. Hiring is deliberate and transparent, not random.
- The first recruit remains a direct player choice.
- Later candidates unlock through cases and reputation.
- Familiarity can unlock extra dialogue, portrait expressions, desk poses and cosmetic variants.
- Assignments can add optional case commentary, sort evidence already discoverable by all players, or introduce a side activity.
- No coworker owns an essential clue or provides a paid deduction advantage.
- No salary, energy, hunger, morale decay or offline penalty.

Keep each new coworker mechanically distinct. Do not add staff whose only difference is a bigger stat number.

## Case and content release model

Use authored content packs rather than trying to hand-build an enormous catalog at once.

Suggested expansion pack:
- 4 standard cases with different deduction mechanics.
- 1 optional capstone case connecting the pack's story or characters.
- 1 new illustrated location or location treatment.
- 1–2 new coworker candidates or recurring guest characters.
- 1 office decoration set and several Casebook mementos.
- A small batch of achievements and optional daily/weekly tasks using the new content.

This is a planning shape, not a promise that every pack must contain exactly these quantities. A smaller polished pack is better than a large repetitive one.

Keep a content backlog so production can happen in parallel:
1. Approve the mystery solution and evidence logic.
2. Finalize the character and scene art brief.
3. Generate artwork in consistent batches.
4. Review every asset for style, clarity, rights and mobile readability.
5. Integrate the case as a data module with stable IDs.
6. Test every accepted deduction and solution explanation.
7. Add the case to the Case Catalog and release notes.

## Daily Bureau system

The current Studio report says a daily bonus exists, but its real save behavior has not been confirmed. Verify the existing implementation before replacing or duplicating it.

Target design:
- One daily claim with a modest, predictable Case Credits reward.
- Three rotating optional desk assignments selected from a curated task pool.
- One Daily Curio puzzle with a small bonus.
- One weekly contract with a larger fixed reward.
- A small cosmetic or Casebook reward can appear in the rotation, but core cases remain available without daily participation.

Technical rules:
- Server time determines the day boundary; never trust the device clock.
- Store the last claimed day and task completion IDs in the player profile.
- Claim and reward grants must be server-authoritative and idempotent.
- Rejoining, duplicate remote calls or reconnecting must not grant a reward twice.
- If the DataStore is unavailable, do not claim success or overwrite valid data.
- Missing a day only means missing that day's optional activity; it does not reset progress or remove an earned reward.
- Do not use countdown pressure, paid streak repair, forced notifications or escalating chores.

## Economy principles

Keep the current two-track model:
- Case Credits are the one early spendable soft currency.
- Agency Reputation is a progression value, not another currency.

Case Credits can fund ordinary furniture, eligible staff recruitment and cosmetic identity. Reputation unlocks new agency capabilities and content. Keep rewards disclosed before an activity begins.

No paid currency, random recruitment, loot boxes, paid hints, paid retries, pay-to-win staff, artificial waits, staff upkeep or premium-only essential clues. Any future paid catalog must remain optional, fixed-content, cosmetic or a clearly described story expansion and requires separate owner approval.

## Technical requirements for future updates

- Every case has a permanent CaseId and a CaseVersion.
- Every content pack and district has a stable ID.
- Case definitions live separately from presentation and server validation.
- A central catalog/registry discovers approved content modules.
- Each module declares its title, chapter, unlock rule, reward, characters, scenes, evidence, deduction questions and solution recap.
- The UI reads the catalog; do not hardcode a new button for every new case.
- New content must not change the meaning of completed cases or invalidate existing saves.
- Player profiles use explicit SchemaVersion migrations.
- New asset imports update the asset manifest with file name, Roblox asset ID, dimensions, intended use and source/license note.
- Never put API keys or secrets in the repository.
- Keep a test content catalog and a production catalog separate if needed.
- Feature flags may hide unfinished rooms or shop functions, but never show a visible button that does nothing.

## Suggested delivery order

### Gate 0 — Stabilize the current build
- Verify the correct Studio place and save version.
- Verify real DataStore save/load in a separate test environment.
- Export the current working Luau source into the active repository branch.
- Record exact tests, failures and remaining gaps.

Do not start a large new content implementation until this gate passes.

### Release 1 — First expansion case
- Add Case 2 using CASE_002_DESIGN.md.
- Add its unique evidence art and at least one location illustration.
- Test clue logic, rewards, replay and persistence.

### Release 2 — Agency foundation
- Confirm daily bonus and assignment systems work with persistent profiles.
- Add one or two useful office upgrades and clear unlock goals.
- Give the Casebook a visible role in the agency loop.

### Release 3 — First content pack
- Add several varied cases, a recurring character and a small set of visual rewards.
- Include more than one deduction mechanic; do not make every case a suspect quiz.

### Release 4 — First district branch
- Introduce one new district, a branch identity and a short local case arc.
- Make the branch feel like a business expansion, not just another case button.

### Later
- More districts, specialist departments, co-op campaigns, events and a curated cosmetic catalog only after the current loop is stable and playtested.

## Quality and health checks

Measure whether players understand and enjoy the experience:
- Case starts and completions.
- Time to first useful clue.
- Which deduction steps cause repeated confusion.
- Voluntary return visits and participation in optional daily content.
- Which office upgrades and cosmetic previews players actually use.

Use aggregate, privacy-respecting analytics. Do not collect unnecessary personal information or optimize the design for compulsive play. Higher concurrent users are an outcome of a useful, social and enjoyable game, not something any one reward system can guarantee.