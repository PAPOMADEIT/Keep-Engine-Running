# Keep Engine Running

<p align="center">
  <img src="docs/images/keep-engine-running-night.png" alt="Keep Engine Running in VODKA" width="900">
</p>

<p align="center"><strong>Leave the driver's seat without shutting off a running engine.</strong></p>

A small, focused single-player mod for VODKA by **PAPOMADEIT**.

> **Compatibility:** Tested only with VODKA. VISE is required. ViceHook is not required.

## What it does

- Keeps a vehicle's engine idling when you exit the driver's seat normally.
- Works with Xbox **Y**, PlayStation **Triangle**, and the keyboard exit key.
- Preserves the game's normal behavior when the engine was already off.
- Does not override damage, fuel depletion, or scripted engine shutdowns.
- Makes no changes to game files.

## Requirements

- VODKA
- VISE with Luau script support
- A single-player game build compatible with your VISE installation

VISE, ViceHook, NativeQuit, and game files are not included. Obtain dependencies separately.

## Installation

1. Close the game and VODKA.
2. Copy `scripts/keep_engine_running.luau` into the VODKA `scripts` folder.
3. Start VODKA and launch the game.
4. Drive a vehicle, stop, and exit normally. The engine should continue idling.

## Removal

Close the game and delete `scripts/keep_engine_running.luau` from the VODKA folder, then restart the game.

## Troubleshooting

- **The engine still shuts off:** Confirm VISE is running Luau scripts and that the file is directly inside VODKA's `scripts` folder.
- **The game does not start:** Remove the script, launch once to confirm the base setup, then check your VISE log.
- **The engine was already off:** This mod intentionally does not start stopped engines.

## Screenshots

| Night scene | Front view |
|---|---|
| ![Night scene](docs/images/keep-engine-running-night.png) | ![Front view](docs/images/keep-engine-running-front.png) |

## License

MIT License. See [LICENSE.txt](LICENSE.txt).

Unofficial fan project. Not affiliated with or endorsed by Rockstar Games, Take-Two Interactive, or VODKA.
