# ABYSS Monetization and Reward Design

Status: Design specification only. No Roblox passes or developer products have been created, configured, or published. All product IDs remain unset until the owner explicitly approves product setup.

## 1. Design goal

Build a shop that earns trust. Players should be excited to explore, collect, improve, and show off what they have earned. Purchases are optional shortcuts or self-expression, never the price of having a good experience.

The game may create aspiration through beautiful previews, visible landmarks, creature galleries, hoverboard showcases, and clear next goals. Do not use jealousy, shame, fear of missing out, artificial scarcity, or social pressure to make a player spend.

A player who never spends Robux must still be able to:
- Reach every core world through gameplay.
- Discover and collect every core creature.
- Unlock every gameplay skill and meaningful progression upgrade.
- Earn strong hoverboards and useful equipment through play.
- Complete the main game loop and experience all core content.

## 2. Reward design that feels good without pressure

Use a clear, varied progression structure:

- Immediate feedback: satisfying capture animation, sound, reward pop-up, collection update, and visible progress.
- Short goals: approachable quests and discoveries that can be completed during normal play.
- Medium goals: unlock a new path, creature habitat, board upgrade, skill level, or collection milestone.
- Long goals: reach the next world, complete a collection set, earn a prestige title, or unlock a special cosmetic.
- Exploration rewards: hidden paths, landmarks, secret rooms, and discoveries should reward curiosity, not payment.

Make upcoming goals visible and understandable:
- Show the next zone gate or a safe preview of the next world.
- Show its exact gameplay unlock requirements.
- Preview its creatures and hoverboard style without implying that Robux is required.
- Make progress measurable and attainable through normal play.
- Use distinctive world entrances and beautiful landmarks to make the next destination exciting.

Reward players consistently for meaningful play. Give quests clear rewards before they begin. Provide catch-up paths so missing a day does not delete progress or make players feel punished. Daily rewards may exist, but do not use streak loss, escalating pressure, or messages that shame players for being away.

Do not make rewards intentionally frustrating and then sell the fix. Do not nerf free progression to force purchases. Do not use endless reward notifications or purchase prompts to keep players from focusing on play.

## 3. Optional low-cost purchases

The following are candidate products for a future owner-approved shop. Prices are design examples, not created Roblox products. The owner must review the final catalog before any real products are configured.

### Candidate 9-Robux developer product: 2x Coins Boost

- Effect: doubles eligible gameplay coin rewards for 15 minutes of active play.
- Type: repeatable Developer Product.
- Price target: 9 Robux, subject to the current Creator Dashboard price configuration.
- The purchase card must state the exact multiplier, duration, eligible reward types, and whether the timer pauses while the player is offline.
- Do not multiply Robux purchases, paid rewards, or other excluded transaction sources.
- No stacking multiplier. If the boost is active, clearly show remaining time and the exact effect of buying another one before showing the purchase prompt.
- Enforce a reasonable active-time cap and never silently waste a purchase.
- Free players must be able to earn equivalent boosts from quests, milestones, and gameplay.
- The game must remain balanced and fully enjoyable without the boost.

### Optional low-cost cosmetics

Candidate 9-Robux cosmetics can include:
- A named hoverboard trail color.
- A profile/nameplate theme.
- A small emote or capture-effect style.
- A cosmetic board decal.

Use a Pass for permanent one-time ownership, or a Developer Product only when the item is intentionally consumable/repeatable. Explain exactly what becomes owned. Do not sell a duplicate permanent item to a player who already owns it.

### Optional larger cosmetic bundles

A clearly itemized cosmetic bundle may include a board skin, matching trail, nameplate, and emote. List every included item. Do not bundle gameplay power or exclusive core progression into a cosmetic bundle.

## 4. Gamepasses

Possible pass themes:
- VIP nameplate and profile styling.
- Cosmetic hoverboard skin and trail set.
- Extra cosmetic loadout presets.
- Access to a social display deck or photo area that has no exclusive gameplay advantage.

Passes must not:
- Unlock a core world that is otherwise unavailable.
- Be required for any creature, skill, main quest, or essential progression.
- Provide such a large advantage that free players feel ineffective.
- Claim to include a benefit that is not implemented.

Show each pass's exact benefit and current price before the official Roblox purchase prompt. Verify ownership on the server. Use a real pass ID supplied after the owner creates the pass; never invent IDs.

## 5. Shop user experience

- Shop cards show the exact item, price, ownership state, and exact benefit.
- Temporary items show duration and activation/expiry rules before purchase.
- A purchase prompt only appears after the player deliberately selects that item.
- Never auto-open the shop, preselect a purchase, or obscure the close button.
- Do not show purchase prompts at spawn, after a failed capture, after a loss, or repeatedly during gameplay.
- Never imply that an item is nearly sold out, exclusive, or expiring unless the claim is objectively true and approved.
- No fake timers, resetting countdowns, false discounts, fake purchase notifications, or fake scarcity.
- Use neutral wording such as "View item", "See details", and "Purchase". Avoid urgency language.
- Show a clear success or failure result after Roblox reports the purchase outcome.
- Provide a clear way back to gameplay.
- Do not compare a player's inventory/spending with other players to pressure them.

## 6. Systems and platform correctness

Use the correct Roblox commerce type:
- Passes are for one-time permanent privileges.
- Developer Products are for repeatable consumables or currency-like items.

For Developer Products:
- Implement a single server-side MarketplaceService.ProcessReceipt handler.
- Validate PlayerId, ProductId, and receipt status.
- Grant only on the server.
- Make granting idempotent using a durable receipt/transaction ledger so retries cannot duplicate rewards.
- Do not acknowledge a receipt until the benefit has been safely granted and recorded.
- Handle a player leaving or a server error without losing a paid benefit.
- Do not trust client purchase events as proof of payment.

For Passes:
- Use official Roblox MarketplaceService purchase prompts.
- Check ownership server-side with the appropriate Roblox API.
- Handle purchase completion and failed/cancelled prompts.
- Keep all real IDs in one configuration module and leave them unset until approved.

Do not implement paid randomized rewards. No paid eggs, loot boxes, gacha, spin wheels, paid luck boosts, paid drop-rate modifiers, paid rerolls that affect random outcomes, or purchasable random creature capsules. Avoid paid random item trading entirely. Core creature discoveries may be earned through gameplay with transparent, fair game mechanics.

## 7. Analytics and balance

Measure only what is needed to understand whether the shop is clear and fair:
- Product card views and intentional clicks.
- Purchase completion/cancellation rates.
- Boost use and effect on normal progression.
- Free-player progression and completion rates.
- Reports and refund-related issues.

Use aggregate balancing insights. Do not target individuals with increasingly aggressive prompts, infer vulnerability, or trigger offers after frustration, repeated failure, or long sessions.

Test that:
- A non-spending player can complete the full core progression.
- A 9-Robux boost does not break the coin economy.
- Buying while a boost is active has a transparent outcome.
- Repeat receipts never duplicate grants.
- Already-owned passes cannot be purchased again through the in-game UI.
- Cancelled/failed purchases grant nothing and do not block play.
- Shop UI works on desktop, mobile, and controller where supported.

## 8. Release gates

- Design and build the shop UI using placeholder product data first.
- Do not create actual passes or Developer Products, assign live IDs, set live prices, publish products, or enable paid purchase prompts until the owner explicitly approves the final product list.
- Once approved, configure products in Creator Dashboard, record their actual IDs and prices, integrate them, and test using Roblox's supported purchase-testing workflow.
- Do not publish the experience or enable production monetization as part of ordinary development.

## 9. Roblox references

- Monetization overview: https://create.roblox.com/docs/production/monetization
- Passes: https://create.roblox.com/docs/production/monetization/passes
- Developer Products: https://create.roblox.com/docs/production/monetization/developer-products
- Paid Random Items policy: https://create.roblox.com/docs/production/monetization/paid-random-items

The design intentionally excludes paid randomized items and pressure tactics. Follow the current Roblox Creator Hub requirements and check them again before implementing live commerce.
