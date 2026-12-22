<h1 align="center">Black Ops 2 Zombies - Reimagined Vanilla</h1>

<p align="center">
  <img alt="Version" src="https://img.shields.io/badge/version-0.3.0-e8822a" />
  <img alt="Plutonium T6" src="https://img.shields.io/badge/Plutonium-T6-1f1f1f" />
  <img alt="Black Ops II Zombies" src="https://img.shields.io/badge/Black_Ops_II-Zombies-7a1f1f" />
  <a href="https://github.com/Jbleezy/BO2-Reimagined"><img alt="Based on BO2 Reimagined" src="https://img.shields.io/badge/based_on-BO2_Reimagined-555" /></a>
  <img alt="GSC" src="https://img.shields.io/badge/GSC-scripts-3a6ea5" />
  <img alt="Lua" src="https://img.shields.io/badge/Lua-UI-000080" />
</p>

A fork of [BO2 Reimagined](https://github.com/Jbleezy/BO2-Reimagined) for [Plutonium T6](https://plutonium.pw) that brings the game back to **vanilla Black Ops 2 Zombies**, keeping bug fixes and only a few deliberate changes.

**Author:** henriqt  
**Base:** Reimagined by **Jbleezy**: the whole foundation this fork is built on is his work. Please check and support the [original project](https://github.com/Jbleezy/BO2-Reimagined).

This mod was developed with the help of AI.

> **Alpha:** the easter eggs of every map are still being tested. Please report any bug in the issues.

## The idea

Black Ops 2 Zombies the way I think it should have been back in its day: the original game, but with **the same buildable pieces mechanics and the same HUD on every map**. In vanilla, each map handles pieces, held items and their HUD in its own way. Here, picking up, sharing and building pieces works the same everywhere, and the HUD shows them the same way everywhere. Everything else stays as close to vanilla as possible.

## What is vanilla again

Most of Reimagined's gameplay changes were reverted to how the original game works:

- Movement, zombie health, speed and spawning, and the 2-hit down with vanilla health regen.
- Weapons and wallbuys (Reimagined's extra weapons are not included).
- Perks, perk machines and the perk limit of 4 on every machine.
- Maps, zones and texts.
- The HUD, apart from pieces and held items (Reimagined's extra HUD elements are gone).
- Vulture Aid, Buried's ending (the button needs the easter egg of all 3 maps by the same side) and Origins' giant robots (one foot opens per pass).

## What stays different from vanilla

### Fixes
- Bug fixes from Reimagined, plus new ones (spawning, respawn position, elevators, HUD, weapons that differed between maps and more).
- Damage now checks the weapon that hit, not the one in hand: grenades thrown before entering the afterlife no longer open afterlife doors (MOTD), and charged staff shots count as the staff (Origins).
- Revive: the right Syrette is taken back after reviving in or from the afterlife (MOTD).
- Claymore laser no longer plays at a wrong position.
- Pack-a-Punched M16 plays the right animation when switching back from the grenade launcher.
- Solo Play counts as solo on MOTD and Origins, as in vanilla (3 afterlives on MOTD). Custom Games, even alone, uses the co-op rules.
- EMP grenades no longer hide the crosshair while their effect lasts (TranZit).
- Solo, instant deaths (falls, lava pit) with Quick Revive: you come back at a safe spot near where you died, as on Buried, instead of the start of the map (TranZit and Die Rise). TranZit leaves out the fog and lava; Die Rise leaves out elevators and the escape pod.

### Easter eggs
- All easter eggs can be completed solo. Some steps made for more players keep their vanilla rules when there are enough players.
- NAV tables and Navcards work as in vanilla, with an easier build/insert area and a subtle indicator.
- MOTD, one player: the ending plays a few seconds of music before the white screen (going down ends it early).
- Buried, Richtofen's side: only the permanent Fire Sale (no permanent 4th weapon). Richtofen's possessed zombie on Maxis' side gives only a power-up (no 500 points).

### Buildables
- **Shared pieces (TranZit, Die Rise, Buried):** pieces go to a team inventory, shown on the HUD and in the scoreboard (TAB) by category.
- **Open workbenches:** any equipment can be built on any equipment workbench of the map (change it with 1/2), as on MOTD and Origins.
- All workbenches say "Hold F to build".
- **Electric Trap and Turret (TranZit):** work without the Turbine and last 30 seconds (the Turret only counts while firing); the trap kills zombies on any round (from Reimagined). The trap hurts players as in vanilla, and Turret bullets hit any player in their path, as in vanilla, for 50 damage each.

### Maps
- **Knife:** range 64, as in Black Ops 1 (from Reimagined).
- **Carpenter:** gives 10 points per board it repairs, rounded to 50, from 300 to 500 (vanilla: 200).
- **Prices:** on every map, solo and co-op: Remington 870 750, B23R 900, PDW-57 1200, AN-94 1500 and SVU-AS 1500.
- **Bank and Weapon Locker (TranZit, Die Rise, Buried, story mode only):** as in vanilla (saved between matches, 1000 to deposit, 100 point withdraw fee, the weapon comes back exactly as stored), but the bank holds up to 100,000 (vanilla: 250,000).
- **Zombies:** the same standing collision height (48) on every map, as on TranZit, Die Rise, Nuketown and MOTD (Buried and Origins used 72).
- **TranZit:** the bus is 1.75x faster. The Jet Gun is a weapon: once taken from the workbench it can also come from the Mystery Box (1 per map) and gives 50 points per kill. EMP grenades turn machines off for 60 seconds (vanilla: 90). Extra Mystery Box location in the Cabin. A door opened by the Turbine while the power is on stays open. Denizens have a rare (2%) chance to drop a free perk when shot down mid-jump, still away from the players. Denizens hold on from the first attack (solo too) and show no hint, as in Reimagined.
- **Die Rise:** each player has their own elevator key, which respawns after use. The spawn escape pod returns by itself after the power is on, with an alarm before it rises. Zombies walk instead of running while on an elevator. Extra Mystery Box locations. Doors that open the same zone open together (Dragon Rooftop and Sweatshop, from Reimagined).
- **Mob of the Dead:** all barriers start built (the map has no Carpenter). Stamin-Up in the Cafeteria, with a perk machine in the map's style. The afterlife counter sits in the held item slots.
- **Origins:** all barriers start built (the map has no Carpenter). The One Inch Punch tablet sits in the held item slots, and the gramophone square shows next to the records. In solo, the B23R keeps the price of every other map (doors still get the vanilla solo discount).

### Perks and Pack-a-Punch
- **Free perks from drops** work right away on Buried too, even before the power is on.
- **Who's Who / Tombstone:** reworked so both work in solo and co-op, saving your exact loadout when you go down.
- **Mule Kick:** you always lose the 3rd weapon; buying it again returns that weapon with the same ammo.
- **Double Tap Root Beer 2.0:** costs 2500 and keeps the double shot and faster fire rate, but each bullet deals 80% damage.
- **Deadshot Daiquiri:** +25% headshot damage (no aim assist). Both perks together match the original Double Tap headshot damage. It also tightens the Acid Gat's spread.
- **Pack-a-Punch:** the attachment swap costs 1500. The camo of TranZit, Die Rise, Buried and Nuketown has a black and white second layer. The upgraded Vitriolic Withering, Remington New Model Army and Mauser C96 use their own Pack-a-Punch fire sounds (from Reimagined).

### HUD and menus
- Picked up pieces show one group at a time at the top of the screen, on every map.
- Held items (keys, booze, candy, chalk, easter egg parts) use Buried's 3 slots on every map.
- Wonder Weapon reticles fixed, a cleaner Jugger-Nog icon, a new Who's Who icon and the Syrette's name while reviving.
- A lobby image for each Survival location.
- Custom Games: with more than 4 options, the options, their description and the changed option mark shrink together, leaving room for the start countdown.
- Power-ups stick to moving vehicles (bus, tank, elevators, gondola).

### Game modes
- **Survival:** no buildables (every workbench has a tarp). The Mystery Box has the Ray Gun, the Ray Gun Mark II and the map's wonder weapon: the Jet Gun on TranZit (Cornfield, Power Station and Town), the Sliquifier on Die Rise, the Blundergat on Mob of the Dead and the Paralyzer on Buried. Tacticals: Monkey Bomb on TranZit (no EMP) and G-Strike on Origins (no Monkey Bomb).
- **Multiplayer modes (Grief, Search & Rezurrect, Race, Containment, Meat and Turned):** Reimagined's modes and rules are kept (how to win, score, respawn, kept perks, starting points and player vs player), with mechanics closer to vanilla:
  - Zombies play like round 20 of vanilla (health, spawn rate and explosive damage). Brutus and the Panzer have vanilla round 20 health, scaled by the number of players. Crawlers bleed out after 30 seconds without attacking or taking damage, as in Reimagined.
  - No shield, no reduced reserve ammo, and Max Ammo no longer cools heat weapons.
  - Power-ups: drops and Max Ammo as in Reimagined. Insta-Kill and Double Points last 15 seconds and only help the team that picks them up (another one resets the timer). Nuke gives 400 points to your team and no longer hurts the other team (on Turned it still kills the other team's zombie players). Carpenter and Fire Sale follow each map's vanilla list (neither on TranZit, no Fire Sale on Die Rise).
  - Mystery Box without Ray Guns or wonder weapons. Tacticals: EMP on TranZit (no Monkey Bomb) and G-Strike on Origins (no Monkey Bomb).
  - Workbenches: Turret on TranZit's Diner and Farm and Electric Trap on Power Station and Town (1000 each), Trample Steam on Die Rise's Shopping Mall and Sweatshop, and Trample Steam, Subsurface Resonator and Head Chopper on Buried's Borough. Every other workbench has a tarp.
  - Zombies walk on Die Rise's elevators, as in the other modes.
- Extra Custom Games options: score to win, starting points and Magic with a Pro level.

## Installation

1. Download the latest release.
2. Extract the `zm_reimagined_vanilla` folder to `%localappdata%\Plutonium\storage\t6\mods\`.
3. In Black Ops 2 Zombies, open **Mods** and load **Reimagined Vanilla**.

## Building

Requires [OpenAssetTools](https://github.com/Laupetin/OpenAssetTools) and PowerShell 7.
Set `OAT_BASE` (folder with `Linker.exe`) and `OAT_GAME` (Black Ops 2 folder), then run `build_full.bat`.
The first build uses `mod.ff` from the original Reimagined (`mods\zm_reimagined`) as a base.
The campaign's `angola.ff` is also needed (upgraded M16 animation): it is looked for in `OAT_GAME`, then in `OAT_CAMPAIGN` (campaign install folder).
If only `.gsc` scripts or `.lua` menus changed, `quick.bat` is enough (client `.csc` scripts and texts go into `mod.ff`).

## License

See [LICENSE.md](LICENSE.md).
