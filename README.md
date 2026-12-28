# Keep Engine Running

A VODKA mod by PAPOMADEIT that keeps a vehicle engine running when the player
exits the driver's seat with one normal exit press.

## Compatibility

- Tested only with VODKA
- Requires VISE Luau support
- ViceHook is not required

## Installation

1. Close the game and VODKA.
2. Copy `scripts/keep_engine_running.luau` into the VODKA `scripts` folder.
3. Start VODKA and the game.
4. Drive a vehicle, stop, and exit normally. The engine should continue idling.

It does not start an engine that was already off and does not override damage,
fuel, or scripted shutdowns.

## Removal

Close the game and delete `scripts/keep_engine_running.luau` from the VODKA
folder, then restart the game.

## License

MIT License. See `LICENSE.txt`.
