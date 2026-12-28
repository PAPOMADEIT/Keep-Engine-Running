# Keep Engine Running

**Version:** 1.0.0  
**GTA VI single-player mod for VODKA**

This mod is designed to work on a **non-official PC port of GTA VI**. It may be unstable or not work correctly on other runners or game builds.

This mod contains:

- No files belonging to Rockstar Games
- No port or files required for a port
- No bypassing of anti-piracy protections

## Prerequisite: VISE

- VISE with Luau script support is required.
- ViceHook is not required.
- Tested only with VODKA.

## Description

Keep Engine Running leaves a vehicle's engine idling when you leave the driver's seat with one normal exit press. It makes the game's existing engine behavior the default, without adding a new menu or changing vehicle controls.

## What it does

- Keeps a running engine on when you exit normally.
- Works with Xbox **Y**, PlayStation **Triangle**, and the keyboard exit key.
- Does not start an engine that was already off.
- Does not override damage, fuel depletion, or scripted shutdowns.
- Makes no changes to game files.

## Installation

1. Install VISE and start VODKA once to confirm it works.
2. Close the game and VODKA.
3. Copy `scripts/keep_engine_running.luau` into the VODKA `scripts` folder.
4. Start the game, drive a vehicle, stop, and exit normally.

The engine should continue idling.

## Removal

Close the game and delete `scripts/keep_engine_running.luau` from the VODKA folder, then restart the game.

## Not working?

- Confirm the file is directly inside VODKA's `scripts` folder.
- Confirm VISE is running Luau scripts.
- If the game does not start, remove the script and check your VISE log.
- An engine that was already off is intentionally not started by this mod.

## Screenshots

![Keep Engine Running at night](docs/images/keep-engine-running-night.png)

![Keep Engine Running front view](docs/images/keep-engine-running-front.png)

## License

MIT License. See [LICENSE.txt](LICENSE.txt).

Unofficial fan project. Not affiliated with or endorsed by Rockstar Games, Take-Two Interactive, or VODKA.

