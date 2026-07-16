# StarshipBattles — Installer

Windows installer for **StarshipBattles**, a Total Annihilation / Supreme Commander-style
real-time strategy game: deterministic lockstep multiplayer, a dual ground + orbital
theater in a single match, hundreds of units, and a data-driven 41-unit roster spanning
land, sea, air, and orbit.

## Download

Get the latest `StarshipBattles-Setup-<version>.exe` from the
[Releases page](https://github.com/ericej1/StarshipBattles-Installer/releases/latest).

## Install

1. Run the setup exe. No admin rights are required — by default it installs per-user to
   `%LOCALAPPDATA%\Programs\StarshipBattles` (the wizard also offers a machine-wide install).
2. Windows SmartScreen may warn that the publisher is unknown because the installer is
   not code-signed. Click **More info → Run anyway**.
3. Launch from the Start menu (or the optional desktop shortcut).

## Requirements

- Windows 10 or 11, 64-bit
- A DirectX 11/12-capable GPU

## Uninstall

Settings → Apps → Installed apps → **StarshipBattles** → Uninstall
(or run `unins000.exe` in the install folder).

## What the game includes (v1)

- Skirmish vs. AI with fog of war, minimap, control groups, and patrol orders
- Networked multiplayer (host/join over UDP) with lockstep determinism and desync detection
- Dual-theater warfare: ground battles below, an orbital shell above, in the same match
- Streaming TA-style economy: metal extractors, energy, storage, reclaim, assist
- Replays: matches autosave and can be played back from the menu

## What's in this repo

Only the installer: the Inno Setup script used to build it (`StarshipBattles.iss`) and
the compiled setup executables attached to releases. The game's source code is not
published here.
