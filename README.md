# Roblox Luau Modular XP & Leveling System

A server side `ModuleScript` written in Luau for Roblox Studio. It manages player experience points (XP), calculates exponential function level up requirements, handles XP difference when a player levels up, and fires client remotes for UI feedback. Also has some datastore functionality.

## Key Concepts Demonstrated
- **Modern Luau:** Uses `const` variables alongside specific paramiters (`Player`, `number`, `string`, optional `number?`) for cleaner code.
- **Modulation (`ModuleScript`):** Encloses progression logic into a reusable server module (`module.giveXp`) that any gameplay script can use.
- **Game Math & Scaling:** Implements exponential function level curves (`baseXP * (growthRate ^ level)`) with `math.round` for clean XP level up requirements.
- **Client-Server Communication:** Separates all server side data persistence (`BindableEvents` / `BindableFunctions`) from client UI notifications (`RemoteEvents`).

## Usage
Require the module from any server script and call `giveXp` whenever a player completes something that should give xp and/or scrap:

```luau
const progressionModule = require(path.to.progressionModule)
progressionModule.giveXp(player, 50, "Completed Quest", 10)
