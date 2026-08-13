# Steam Workshop preparation

This document collects the metadata and assets that still need to be finalized
before the first CVM release.

## Current identity

- Display name: `Configure Vanilla Map Markers`
- Short name: `CVM`
- Release folder: `@CVM`
- Author: `[GRP9] Niklas Ky`
- Required mod: `CBA_A3`
- Workshop ID: not assigned

## Metadata to review

- Author or team name
- Review the prepared short and long descriptions in
  [`WORKSHOP_DESCRIPTION.md`](WORKSHOP_DESCRIPTION.md)
- Supported languages
- Workshop tags
- Public source repository URL
- Issue tracker URL

## Assets to create

- Square project logo
- In-game and Launcher logo: `cvm_logo_ca.paa`
- Workshop preview image
- Workshop screenshots showing the CBA settings

The current in-game and Launcher icon uses the Gruppe 9 logo copied into the
CVM repository as `cvm_logo_ca.paa`. Keep Workshop branding separate so it can
be replaced later without changing the in-game icon.

## Release preparation

- Test all four settings in a clean Arma profile
- Verify the settings appear on the CBA `CLIENT` tab
- Confirm behavior on the main map and GPS
- Check compatibility with cTab and other common map mods
- Create a dedicated CVM signing key
- Add the public key to releases and keep the private key outside Git
- Replace `publishedid = 0` in `meta.cpp` after the first Workshop upload
