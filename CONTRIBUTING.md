# Contributing

## Requirements

- HEMTT
- Arma 3
- CBA_A3

## Code style

- Keep code and documentation in English.
- Use `cvm` for config classes, functions, settings, and log messages.
- Keep all settings client-local unless a future feature explicitly requires
  server enforcement.
- Do not add a dependency on cTab or another map mod.
- Do not commit private signing keys, PBOs, signatures, release archives, or
  `.hemttout` build output.

## Validation before a future release

Run HEMTT checks, test all settings in Arma 3, and inspect the client RPT for
script or config errors. Release builds must be signed with a key dedicated to
CVM.
