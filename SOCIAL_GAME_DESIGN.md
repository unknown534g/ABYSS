# QuipClub — Social Game Design

## Product fantasy
QuipClub turns a friend group into a playable game night. The player should understand the promise immediately: join friends, answer a fun prompt, predict how someone else thinks, and see the room's choices revealed together.

**Tagline:** Your crew. Your answers. Your chaos.

This is a social party game, not a friendship diagnostic. Scores are temporary game points and must never be presented as a scientific or permanent measurement of friendship, compatibility, popularity, intelligence, or personal worth.

## Audience and session shape
- Designed for friend groups and casual public-server play.
- 2–8 players in one server session.
- A session should be easy to start, understandable without a tutorial, and short enough for repeat play.
- No required voice chat, text chat, or external app.
- Core play must work with mouse, touch, keyboard, and gamepad.

## Psychology-informed design principles

Use motivation research to make play satisfying, not coercive. The game should earn repeat visits because the social rounds are fun and friction is low.

- **Relatedness:** create moments where friends feel connected: shared reveals, funny discoveries, team reactions, and positive group recaps. Do not frame scores as a true measure of friendship.
- **Autonomy:** let the group choose modes, prompt categories, round length, and whether to skip a prompt. Avoid pressuring anyone to answer personal questions.
- **Competence:** make rules obvious, actions easy to understand, and feedback immediate. Show exactly why points were awarded.
- **Flow:** keep each phase short and purposeful, with a clear goal, immediate feedback, and no needless dead time. Match the pace to a casual group rather than demanding fast reflexes.
- **Social comfort:** keep prompts simple enough to answer in a group, but provide private answer entry where needed. Never require someone to perform, disclose a secret, or become the target of a negative vote.

### Core loop
1. Join a server and land on the QuipClub home/lobby UI.
2. Join the current party or create the session as host.
3. Choose a mode and a curated prompt pack.
4. Read the rules in one short, skippable card.
5. Play short rounds with a visible phase indicator and timer.
6. Reveal everyone’s choices together as soon as the round is ready to resolve.
7. Award points and show an immediate, clear round recap.
8. Rotate the Spotlight / next decision maker.
9. End with a group recap and a one-tap replay option.

**Never add an artificial 20-minute wait to reveal completed results, then charge Robux to skip it.** A wait caused by other players answering must be short, clearly timed, and have a free timeout/continue path. The default result should be immediate once everyone has answered or the fair timeout ends.

## MVP mode: Guess My Answer

### The hook
One player is the **Spotlight**. They privately answer a fun multiple-choice question. Everyone else predicts which answer the Spotlight chose. The answer is revealed to the whole group at once.

### Round phases
1. **Spotlight intro:** Show the selected player with a friendly visual spotlight. Explain that only their answer is private.
2. **Private answer:** The Spotlight chooses one answer from the four available options. Other players see a waiting state and cannot see the selection.
3. **Prediction:** Everyone except the Spotlight selects the answer they think the Spotlight chose. Their selections remain hidden from other players until reveal.
4. **Reveal:** Lock all answers, show the Spotlight's choice, reveal who guessed correctly, and animate the group result.
5. **Scoring:** Correct predictors earn 2 points. The Spotlight earns 1 point per correct prediction. Use server-calculated scores only.
6. **Next round:** Rotate Spotlight to the next eligible player. Continue until the configured round count or each player has had a turn, depending on session settings.

### MVP rules
- Minimum 2 players, maximum 8.
- Spotlight cannot submit a prediction for their own answer.
- Each player can submit only one valid answer per phase.
- A player's selection may be changed until they press Lock In or the timer expires.
- If Spotlight leaves before answering, select the next eligible Spotlight and restart that phase.
- If a predictor leaves, remove them from the active prediction count.
- A timeout must resolve safely and visibly. A missing Spotlight answer should trigger a skip/reselect path, not a fabricated answer.
- When fewer than 2 eligible players remain, pause or end the session with a clear message.
- No player is permanently ranked by friendship or guessed answers.

## Planned modes after MVP

### Majority Rules
Every player answers the same question privately. Before the reveal, each player also predicts which answer will receive the most votes. Award points for predicting the majority. Tie handling must be stated clearly and consistent.

### This or That
Players choose between two options. Reveal the vote split, highlight the most popular choice, and optionally run a short bonus prediction round. Do not frame minority choices as bad or embarrassing.

### Most Likely To
Players vote for one player in response to a friendly, positive, non-sensitive prompt. Prefer prompts that celebrate fun habits or harmless strengths. Make skip available, prevent repeated voting, and avoid prompts that single someone out negatively. This mode is lower priority than the first three.

## Host/session behavior
- One active party session per Roblox server in the MVP.
- The host selects the mode, pack, and round count.
- The host can start only when the minimum player count is met.
- Players can Ready / Not Ready.
- Use supported Roblox invite APIs where appropriate. If the invite flow is not implemented, show a truthful alternative (for example, "Invite friends using Roblox's server invite") rather than a fake button.
- Do not invent room codes or cross-server matchmaking in the MVP.
- If the host leaves, elect a new host deterministically (for example, earliest joined active player) and show the change.
- Late joiners may spectate the current round and join the next session; do not insert them into an in-progress phase.
- Server shutdown / session failure must return players to a usable lobby state.

## Prompt packs
Start with curated packs only:
- Everyday Picks
- Food & Snacks
- Free Time
- School-Life (light and non-identifying; no questions about school name, location, grades, teachers, or private details)
- Games & Entertainment (original generic prompts; no copyrighted trivia required)
- Silly Scenarios

Every prompt must have a stable ID, category, display prompt, and answer choices. Avoid repetitive questions and obvious answer giveaways. Do not ship with fewer than 25 well-reviewed prompts for Guess My Answer.

## Progression and replay
The MVP should prioritize session fun over grinding:
- Session score and round highlights.
- A simple end-of-session recap.
- Optional non-purchasable titles or profile accents may be added after the main loop works.
- No paid products, Robux purchases, gamepasses, or Developer Products in the first version.
- No permanent social rating or relationship score.
- Do not add daily streak pressure or manipulative timers.

## Success criteria
A new player should be able to:
- Understand the home screen in under 10 seconds.
- Join or host a party without reading a wall of text.
- Complete a full Guess My Answer round without verbal instructions.
- Understand why they earned points.
- Replay without being forced through the same tutorial.
