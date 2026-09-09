# Configure Vanilla Map Markers (CVM)

CVM gives every player local control over Arma 3's vanilla map indicators.
It is a standalone mod and does not depend on cTab or any other map mod.

> Version 1.2.0 is currently being prepared and tested for its next public
> release.

## Requirements

- Arma 3
- CBA_A3

## Available settings

Open `Options > Addon Options > CLIENT`, select
`Configure Vanilla Map Markers`, and open the `Vanilla Map Indicators` group.

Each player can independently show or hide:

- Friendly-unit indicators
- Own position while friendly-unit indicators are hidden
- Detected-enemy indicators
- Detected-mine indicators
- Tactical-ping indicators

All `Show` options default to `true`, preserving vanilla Arma behavior until a
player changes their local settings.

The optional own-position marker follows the player's position and facing. It
uses Arma 3's vanilla red player-selection ring to keep the local position easy
to identify. It is only used while vanilla friendly indicators are hidden and
does not override server difficulty restrictions.

CVM reapplies the saved values whenever the main map opens. This prevents Arma
from restoring vanilla indicators when a map display is recreated, for example
after returning from Eden Editor to a mission.

## Scope and compatibility

CVM uses Arma's `disableMapIndicators` command. Its options therefore affect the
vanilla indicator layer on all map displays, including the main map, GPS, and
map displays provided by other mods.

Markers and contacts drawn by another mod through its own system are outside
CVM's scope.

## Support

For help with this mod, [join our Discord](https://discord.gg/C2adpmAsR9) and
open a support ticket. This invite automatically assigns the Mod Support role,
giving you access to the mod support area.

Please include the mod name, version, and a description of the issue. Add
screenshots or RPT logs when relevant.

## Repository layout

```text
addons/main/       Arma config, SQF source, and in-game assets
.hemtt/            HEMTT project configuration
mod.cpp            Arma Launcher metadata
meta.cpp           Steam Workshop metadata
```

## Development status

Before the first release, finalize the Workshop metadata and branding assets,
test every setting in Arma 3, and create a dedicated signing key.

Packaged test builds and releases use `@CVM` as their mod-folder name.

For servers with signature verification enabled, copy
`keys/cvm_1_0_0.bikey` into the server's `keys` directory. The private signing
key is never distributed with the mod.

## License

This project is licensed under GPL-2.0-only. See [`LICENSE`](LICENSE).
