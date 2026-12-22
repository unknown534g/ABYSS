# Game Design — The Clue Bureau

## 1. Product vision
Create a welcoming mystery game that combines the satisfaction of solving a clever puzzle with the ownership fantasy of running a small, quirky detective agency. The mysteries bring players in; the coworker team and personalized office give them a reason to care about their agency and return.

## 2. Audience and tone
- Broad Roblox audience. Keep language easy to understand for players who are not fluent English speakers.
- Whimsical, curious, clever, warm and lightly comedic.
- The stakes are small but meaningful inside each story: a swapped trophy, a vanished recipe card, a clock that keeps showing the wrong time, a museum display that has changed overnight.
- Avoid graphic crime, murder, realistic violence, weapons, disturbing themes, real-world criminal methods, or horror as the main hook.
- Characters should be memorable through personality, visual silhouette, habits, and dialogue, not stereotypes.

## 3. Player promise
Every case gives the player a clear question, a set of discoverable clues, and a satisfying explanation. Between cases, the player can make their agency more personal: select coworkers, decorate the office, display achievements, and shape a detective identity.

## 4. Differentiation
The genre already includes Roblox detective games focused on crime scenes, suspect interrogation and culprit identification. The Clue Bureau differentiates through:
- **Whimsical mysteries rather than grim crime scenes.**
- **Agency management:** hiring, assigning, developing and showcasing an NPC crew.
- **Player identity:** every agency becomes a curated expression of its owner.
- **UI-first 2.5D presentation:** a miniature office and evidence objects presented in a polished interface, not a large walkable map.
- **Solo-first onboarding:** a real case can be completed when the server is empty.
- **Fair deduction:** the core is connecting evidence, not buying hints or repeating random tasks.

## 5. Primary loops
### Moment-to-moment
Inspect something → notice a detail → log a clue → compare it with another clue → update a theory → test the theory.

### Session loop
Open a case → complete 3–5 investigation beats → solve the deduction → receive a case summary and rewards → improve the agency → select the next case.

### Long-term loop
Raise agency reputation → recruit and develop coworkers → unlock office spaces and presentation options → complete themed case collections → earn displayable case mementos → build a distinct agency visitors can explore.

## 6. Game modes
- **Solo Case:** the primary mode and first implementation target. Full beginning-to-end experience for one player.
- **Team Case:** optional 2–4 player co-op; shared evidence board, shared case progress, and lightweight investigation roles.
- **Daily Curio:** one short, optional micro-mystery with a score/record. No punishing streak loss or urgency pressure.
- Future: **Case Replay** with a different deduction route or optional challenge. Only add after the base case format is strong.

## 7. Session and pacing principles
- A new player can start immediately; never require a full party.
- First playable case target: 8–12 minutes, adjustable after playtesting.
- Each step presents one clear action and gives immediate feedback.
- Use a case map/timeline so players understand progress without feeling hurried.
- Hints, when eventually added, are opt-in accessibility support and never paid.
- No artificial wait after a completed case. Reveal the solution immediately once the player confirms.
- Allow players to pause between beats in solo mode. Co-op should use clear shared status and a generous inactivity/leave policy.

## 8. Quality principles
- Mystery solutions must be authored before clues.
- Every essential conclusion must be supported by more than one clue where practical.
- Red herrings must be explainable and disproven by discoverable evidence, never arbitrary.
- A player who reads carefully should be able to solve the case without lucky guessing.
- Reward curiosity, observation and reasoning, not excessive clicking or repetitive grinding.


## 9. Social and competitive layer
The product is solo-first, not solo-only. Players can choose:
- Solo Cases for a complete independent investigation.
- Co-op Investigation for 2–4 friends solving one shared case together.
- Case Race for optional friendly competition on the same fixed case version.

Co-op creates shared discovery and discussion. Case Race compares evidence quality and deduction accuracy; completion time is only a tie-breaker. Neither mode should block solo progress or make players feel inferior for losing. See `COOP_AND_COMPETITION.md`.
