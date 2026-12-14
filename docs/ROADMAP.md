# Project Roadmap: Cozy Trash Collector

## Vision
A casual, cozy, non-stressful clean-up game where players pick up trash, deposit it into cans for coins, and spend those coins on a perk and cosmetic system that speeds up the gameplay loop.

---

## Milestones

### Milestone 1: Prototype (Current Phase)
*Focus: Foundational core loop feel, automated spawning, and structural integrity.*
- [x] Player movement strategy pattern & basic input controller
- [x] Trash collection mechanics (`CollectionComponent`, `CollectionData`) with max-capacity enforcement
- [x] Trash can deposition, cooldowns, and coin-pop VFX (`TrashCan`, `ProgressionData`)
- [x] Sandbox testing environment and clean project directory structure
- [x] **Trash Spawner & Variants:** Implement an automated spawner in the sandbox that randomly selects from the 3 trash sprite variants over time.
- [x] **Shared Play Area:** Extract the boundary polygon and `NavigationRegion2D` from `TrashSpawner` into a shared play-area node for spawning and player navigation.
- [x] **Player Boundary Confinement:** Constrain player movement to the shared play-area boundaries.
- [x] **Minimal Main Scene:** Add a `Main` scene that instances the sandbox as its level and provides a `CanvasLayer` for UI. Keep gameplay objects in the level; let the main scene own the shared `ProgressionData` and connect trash deposits to coin awards. Defer menus, saving, and level transitions.
- [x] **Barebones Coin HUD:** Implement a clean on-screen coin counter wired to `ProgressionData`.
- [ ] **Prototype Usability:** Deliver a `Main` scene that shows the configured movement controls and explains proximity-based pickup and deposit on first launch. At the default game window size, the play area should use the gameplay viewport well, the player should read as the focal character, the trash can should be an obvious target, and the HUD should remain unobscured.

**Milestone 1 is complete when:** A fresh launch of `Main` presents clear controls and readable gameplay framing, then supports several complete collect-and-deposit loops: trash spawns within the play area, movement stays confined, full-capacity feedback works, the can cooldown prevents rapid repeat deposits, the HUD reflects deposited trash values, and no runtime errors occur.

### Milestone 2: Vertical Slice
*Focus: Economy, progression depth, and designed space.*
- [ ] **Perk Shop & Economy Integration:**
  - Implement the "Bag" unlock as the first mandatory progression gate.
  - Define the fresh-player starting state and a viable path to earn the Bag unlock without getting stuck.
  - Add dynamic bag scale based on inventory fill percentage.
  - Build upgrade tiers for Bag Capacity and Movement Speed using `ProgressionData`.
  - Add a foundational cosmetic skin purchase to test non-stat items.
- [ ] **Movement Strategies:**
  - Rename the existing coasting `MovementStrategy` to `on_ice` and update references.
  - Add a new `MovementStrategy` that stops without coasting.
  - Decide how players encounter or select each strategy, then verify the intended strategy is active and understandable.
- [ ] **Designed Level:**
  - Transition out of the sandbox into an intentional, cozy play space layout.
- [ ] **Loop Balancing:**
  - Tune spawn rates, inventory caps, and coin costs for optimal cozy pacing.

**Milestone 2 is complete when:** The designed level supports the full intended progression loop from the defined fresh-player starting state, with a clear path to unlock the Bag. Capacity and movement upgrades affect gameplay, the cosmetic purchase changes the player's appearance, and players can understand and use the movement strategies. Spawn rates, inventory limits, and prices support a satisfying cozy pace.

### Milestone 3: Complete Indie Game
*Focus: Advanced features, polish, and final packaging.*
- [ ] **Advanced Perks:**
  - Trash Magnet, Longer Reach pickup aura, and Companion pet logic.
- [ ] **Expanded Content & Cosmetics:**
  - Additional player skins, trash variants, and environment dressings.
- [ ] **Progression Persistence:** Define what persists between sessions and implement saving/loading, or document that progression is session-only.
- [ ] **Long-Term Goal:** Define the player's long-term goal, or establish that the game is intentionally an endless cozy experience.
- [ ] **Audio Design:**
  - Custom sound effects and ambient audio layer (developer-created last step).
- [ ] **Release Targets:** Choose target platform(s) and validate the exported build on each.
- [ ] **Final Polish & Build:**
  - Juice pass (tweens, particles, screen feel), export presets, and final distribution prep.

**Milestone 3 is complete when:** The long-term goal and progression persistence behavior are defined, intended content and perks work in the designed level, audio and final polish are integrated, and release builds launch and play correctly on all chosen target platforms.
