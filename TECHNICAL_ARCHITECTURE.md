# QuipClub — Technical Architecture

## Platform
Roblox Studio + Luau. UI-first 2D game. Use a standard Roblox character only if required by platform defaults; the player must not need to control or move it. The game loop lives entirely in UI and server session state.

## Recommended source tree
```
src/
  shared/
    Config.lua
    Types.lua
    QuestionBank.lua
    ModeDefinitions.lua
    RemoteNames.lua
  server/
    Main.server.lua
    Services/
      PartyService.lua
      RoundService.lua
      ScoringService.lua
      QuestionService.lua
      RateLimitService.lua
  client/
    Main.client.lua
    Controllers/
      AppController.lua
      PartyController.lua
      RoundController.lua
      SettingsController.lua
    Components/
      Button.lua
      ModeCard.lua
      AnswerCard.lua
      PlayerCard.lua
      StatusPill.lua
    Screens/
      HomeScreen.lua
      PartyScreen.lua
      GameScreen.lua
      ResultsScreen.lua
      SettingsScreen.lua
  ui/
    (Optional Rojo-managed UI assets if the team chooses declarative UI construction)
tests/
  (Unit and Studio test notes/scripts)
```

This is a suggested organization, not permission to create needless abstraction. Keep the first vertical slice small and maintainable.

## Server responsibilities
The server owns:
- Party roster and host identity.
- Current mode and pack.
- Round number and phase.
- Spotlight selection.
- Private Spotlight answer.
- Each predictor's submitted answer.
- Phase deadlines and transitions.
- Score totals and score deltas.
- Player join/leave behavior.
- Validation and rate limiting.

The server sends only the information each client is allowed to see. During the private answer phase, non-Spotlight clients must not receive the Spotlight answer. Do not broadcast private answers in a RemoteEvent and hide them only in the UI.

## Client responsibilities
The client owns:
- Screen construction and layout.
- Presentation state derived from server snapshots.
- Local selection highlights before submission.
- Input affordances and accessibility.
- Animations and audio presentation.
- Non-authoritative timers only for display. Server time/state is authoritative.

The client must never award points, choose the actual Spotlight answer, decide whether a prediction is correct, or advance the session phase.

## State machine
Use explicit session phases, for example:
- `Lobby`
- `SpotlightAnswer`
- `Predictions`
- `Reveal`
- `Intermission`
- `Results`

Define legal transitions and who may trigger them. The server advances phases on valid actions or deadline expiry. No client can skip phases by sending a guessed next-state value.

## Remote contract
Keep remotes in a single `ReplicatedStorage.QuipClub.Remotes` folder. Use a small, documented surface such as:
- `GetSnapshot` (RemoteFunction, read-only snapshot for the requesting player).
- `Action` (RemoteEvent, client requests such as Ready, Start, SubmitSpotlightAnswer, SubmitPrediction, Replay, Leave).
- `StateUpdate` (RemoteEvent, sanitized state changes for clients).

Do not create a remote per button. Validate payload types, known action names, answer IDs from the active question, player membership, current phase, host permissions, and request frequency. Avoid trusting any client-sent score, time, userId, spotlight identity, or phase.

## Scoring and data
- Store session scores in server memory for the MVP.
- No DataStore persistence in the initial vertical slice.
- The session ends when the selected round count is complete or fewer than two players remain.
- Tie-breaker is a shared tie / co-winner, not an arbitrary hidden rule.
- Keep scoring rules visible and simple.

## Multiplayer edge cases
Test:
- Player joins during Lobby.
- Player joins after a round starts.
- Spotlight leaves during private answer.
- Predictor leaves during prediction.
- Host leaves before Start and during a round.
- Player submits twice.
- Client sends invalid answer IDs or actions out of phase.
- Timer expires with no submission.
- The server loses players below minimum count.
- Players reconnect or reset character.
- Duplicate event delivery or high-frequency requests.

## Character and camera
- No character movement gameplay.
- Hide or disable unnecessary character presentation only after confirming Roblox UI, input, and platform behavior remain stable.
- Do not build a map, 3D lobby, custom avatar rig, or camera-based gameplay.
- A plain neutral Workspace is sufficient. Keep the ScreenGui full-screen and ensure the default world does not distract behind it.

## Performance
- Keep the UI hierarchy lean.
- Avoid per-frame loops where events or tween completions suffice.
- Disconnect event connections when screens/controllers are destroyed.
- Avoid creating/destroying hundreds of UI instances repeatedly; reuse components where sensible.
- Keep remote payloads compact and send deltas/snapshots only as needed.
- Ensure UI scales and remains responsive on low-end mobile devices.
