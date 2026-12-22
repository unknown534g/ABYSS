# QuipClub — Content and Player Safety

## MVP content policy
All prompts are curated by the development team. Do not accept free-text questions, custom decks, user submissions, profile bios, or custom room descriptions in the MVP.

Prompt content must be light, inclusive, and suitable for a general Roblox audience.

## Allowed prompt themes
- Everyday preferences (food, hobbies, ordinary routines).
- Silly imaginary scenarios.
- Harmless entertainment preferences.
- Light game and media preferences without copyrighted trivia or quoting protected text.
- Positive and neutral group predictions.

## Do not ask about
- Real names, phone numbers, addresses, school names, class schedules, account details, passwords, or other identifying information.
- Sexual content, dating pressure, sexual orientation, or intimate experiences.
- Health, mental health, disability, diagnoses, body image, weight, or physical appearance.
- Religion, ethnicity, race, political opinions, or other sensitive personal attributes.
- Self-harm, suicide, violence, weapons, dangerous stunts, illegal behavior, or substance use.
- Family conflict, trauma, financial circumstances, or secrets that pressure someone to disclose private information.
- Who is unpopular, disliked, ugly, dumb, poor, least attractive, or otherwise invite humiliation.
- Prompts that encourage bullying, harassment, exclusion, or targeted dogpiling.

## Most Likely To mode
This mode can easily become a pile-on. Only ship it with positive or neutral, non-sensitive prompts. Include skip/report controls. Do not display insulting player-created statements. Do not use negative awards or humiliating "last place" labels.

## Player data
- Use Roblox UserId for internal identity, not display name as a unique key.
- Display names and usernames must be escaped/safely rendered as text; never concatenate into executable code or URLs.
- Do not collect off-platform handles, contact info, location, school, or other personal data.
- Keep session scores in memory for the MVP.
- If persistence is added later, store the minimum necessary and explain the purpose in the UI.

## Moderation and future UGC
If player-generated content is ever proposed, stop and design a separate moderation and filtering plan first. Use Roblox's supported text filtering APIs for all user-generated text displayed to other players. Filtering must occur server-side. Never assume that client-side filters or a button that says "Report" are sufficient.
Do not add custom chat. Use Roblox's built-in, moderated communication systems where suitable.

## UX safety
- Let players skip a prompt without penalty.
- Avoid friendship labels that imply an objective assessment of real relationships.
- Do not encourage players to reveal private information to improve scores.
- Keep feedback playful and kind.
- Make it easy to leave a session.
