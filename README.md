# 🍭 CANDY WORLD

A Roblox Simulator starter project written in Luau and mapped for [Rojo](https://rojo.space/).

## Included
- Procedurally built pastel candy island with lighting and decorative candy trees.
- Server-authoritative candy pickups and player currencies.
- DataStore loading, autosaving, and safe kick on load failure.
- Sweet Egg with configurable pet rarity chances.
- Pet inventory and equip/unequip remote logic.
- Capacity upgrades and Rebirth progression.
- Responsive, code-generated HUD with egg, upgrade, rebirth, and pet-inventory controls.
- Basic server-side validation for all gameplay remotes.

## Open in Roblox Studio
1. Install Roblox Studio.
2. Install Rojo CLI and the Rojo Studio plugin.
3. Clone/download this repository.
4. In the project folder run `rojo serve`.
5. In Roblox Studio, connect through the Rojo plugin to `localhost:34872`.
6. Press **Play** to test.

Project mapping: `default.project.json`.

## DataStore setup
1. Publish a private test experience from Roblox Studio.
2. Open **Game Settings → Security**.
3. Enable **Studio Access to API Services** for the test experience.
4. Test saving in a published test server.

Do not rely on Studio DataStores as a substitute for testing in a published test experience. Never reset player data after a temporary DataStore failure; this project kicks the player when loading fails.

## Gameplay controls
- Walk into glowing candies to collect them.
- Use **Open Egg** to hatch a Sweet Egg for 100 Candy.
- Open **My Pets** to inspect and equip/unequip owned pets.
- Buy bag capacity upgrades and use Rebirth when eligible.

## Before monetizing / publishing
- Add your own Game Pass and Developer Product IDs only after creating those products in Creator Dashboard.
- Implement purchases with MarketplaceService and server-side ProcessReceipt handling.
- If any random reward can be bought directly or indirectly with Robux, show the odds and follow Roblox's current regional restrictions.
- Keep gameplay progression possible without paying; do not promise Robux payouts or guaranteed rare rewards.

## Current scope
This is a playable foundation, not a finished commercial release. Additional world unlocks, trading, quests, daily rewards, sound design, bespoke meshes, animation polish, and monetization still need implementation and testing.
