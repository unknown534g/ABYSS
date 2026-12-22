# Core Gameplay Systems

## 1. Case anatomy
Every case is a self-contained investigation definition with:
- Case ID, title, one-sentence hook, difficulty and estimated playtime.
- A short opening briefing and clear goal.
- 2–4 scenes or evidence locations presented as UI panels/illustrated dioramas.
- 6–10 inspectable evidence objects for a small starter case.
- 3–5 named characters with distinct accounts, schedules, preferences or motives (keep stakes light).
- Evidence records containing facts, observations, source, and links to one or more deduction questions.
- Optional micro-puzzles such as order a timeline, compare two documents, spot a changed object, or connect matching symbols.
- A final deduction with clear answer choices and an explanation.
- A case summary, completion stamp, rewards and next-step suggestion.

## 2. Investigation flow
1. **Briefing:** introduce the odd event and the objective. Show a miniature case cover and a plain-language summary.
2. **Explore:** inspect the available scene cards/objects. A player can zoom, rotate or flip a 3D evidence object where it adds value.
3. **Record:** discovered facts automatically enter the case notebook. The player can pin clues to their evidence board.
4. **Compare:** read character statements and compare them with known facts. Dialogue is authored, multiple-choice, and age-appropriate.
5. **Connect:** place evidence cards on the board and connect related facts. The game checks meaningful links and gives informative feedback.
6. **Deduce:** answer a small number of questions, such as what changed, how it happened, and which explanation fits all the clues.
7. **Resolve:** show the full solution, replayable case recap and clear reasons each key clue matters.
8. **Return to agency:** award reputation and Case Credits; show a new memento or agency progress; allow the player to recruit, customize or choose another case.

## 3. Fairness rules
- All essential clues needed to solve the case are available to every player.
- No case can require a paid item, paid staff member, paid hint or premium office decoration.
- Do not hide critical clues behind random rolls, Robux, daily streaks, or a long wait.
- If a clue is missed, the player can return to the scene.
- The final explanation must explicitly connect the important clues to the answer.
- A wrong deduction should explain which fact was overlooked and allow a retry in the starter case. Do not punish with loss of purchased or earned items.

## 4. Evidence board
- Board is a responsive UI canvas with movable clue cards and clear connectors.
- Cards show a short title, source icon, and one-line observation.
- Players may pin/unpin, group and connect cards.
- For the MVP, links can be selected from a clear list or drag-to-connect. Ensure touch users do not need precise mouse dragging.
- Only the server validates required case progress/deductions in co-op.
- In solo mode, local layout can be saved as a convenience, but solved-state rewards are server validated.

## 5. Character conversations
- Characters have a short profile, authored lines and branching multiple-choice responses.
- A clue may unlock a new response or allow the player to ask a specific follow-up.
- Do not allow free-form interrogation/chat in the MVP.
- No voice analysis or claims that mimic real lie detection. Contradictions are based on written facts in the fictional case.

## 6. Cooperation
- Co-op size: 2–4.
- The host selects a case, but any player can inspect the evidence and contribute to the shared board.
- Lightweight optional roles such as Document Reader, Detail Spotter, Timeline Keeper and Conversation Lead add flavour; no role should lock a required clue from the rest of the team.
- All players can vote on the final deduction. If votes differ, show the evidence and allow a team discussion phase.
- If one player disconnects, the case continues for remaining members. A solo player can always complete the case.
- Use Roblox's supported invite/join affordances; do not build off-platform contact systems.

## 7. Replay value
Replay should come from new authored cases, optional alternate clue paths, collecting case mementos, team composition and challenge goals. Do not rely on randomizing a solution in a way that makes clues contradictory or unfair.


## Social modes
The case system should support two later extensions without changing the solo case definitions:
- Co-op Investigation: 2–4 players share case progress, discoveries and an evidence board.
- Case Race: independent runs of the same fixed case version, with server-computed accuracy/evidence score and time as tie-breaker.

Keep all clues available to every player. Treat team roles as presentation helpers, not gates. See `COOP_AND_COMPETITION.md` for full rules.
