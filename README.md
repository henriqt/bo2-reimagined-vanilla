# Black Ops 2 Zombies - Reimagined Vanilla

A fork of [BO2 Reimagined](https://github.com/Jbleezy/BO2-Reimagined) for [Plutonium T6](https://plutonium.pw) that brings the game back to **vanilla Black Ops 2 Zombies**, keeping bug fixes and only a few deliberate changes.

**Author:** henriqt  
**Base:** Reimagined by **Jbleezy**: the whole foundation this fork is built on is his work. Please check and support the [original project](https://github.com/Jbleezy/BO2-Reimagined).

## What changes from Reimagined

Most of Reimagined's gameplay changes were reverted to how the original game works (weapons, perks, maps, zombies and HUD). What stays different from vanilla:

- **Fixes:** bug fixes from Reimagined, plus new ones (spawning, respawn position, elevators, HUD and more).
- **Easter Eggs:** all completable solo. The NAV tables and Navcards work as in vanilla, with an easier build/insert area and a subtle indicator.
- **Shared buildable pieces:** TranZit, Die Rise and Buried pieces go to a team inventory, shown in the scoreboard (TAB) by category.
- **TranZit:** bus and Jet Gun changes.
- **Die Rise:** elevator keys respawn after use. The spawn escape pod returns by itself after the power is on, with an alarm before it rises.
- **Who's Who / Tombstone:** reworked so both work in solo and co-op, saving your exact loadout when you go down (checkpoint).
- **Mule Kick:** buying it again returns the lost weapon with the same ammo.
- **Prices:** Double Tap Root Beer 2.0 costs 2500 and the Pack-a-Punch attachment swap costs 1500.
- **Double Tap 2.0 / Deadshot:** Double Tap keeps the double shot and faster fire rate, but each bullet deals 80% damage. Deadshot deals +25% headshot damage (no aim assist). Both together match the original Double Tap headshot damage.
- **Mystery Box:** extra locations in TranZit (Cabin) and Die Rise.
- **Power-ups:** drops stick to moving vehicles (bus, tank, elevators, gondola).
- **Game modes:** Reimagined's Encounter modes (Grief, Race, Meat, etc.) are kept.

## Installation

1. Download the latest release.
2. Extract the `zm_reimagined_vanilla` folder to `%localappdata%\Plutonium\storage\t6\mods\`.
3. In Black Ops 2 Zombies, open **Mods** and load **Reimagined Vanilla**.

## Building

Requires [OpenAssetTools](https://github.com/Laupetin/OpenAssetTools) and PowerShell 7.
Set `OAT_BASE` (folder with `Linker.exe`) and `OAT_GAME` (Black Ops 2 folder), then run `build_full.bat`.
The first build uses `mod.ff` from the original Reimagined (`mods\zm_reimagined`) as a base.

## License

See [LICENSE.md](LICENSE.md).
