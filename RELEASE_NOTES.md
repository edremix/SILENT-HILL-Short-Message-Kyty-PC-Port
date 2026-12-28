# Silent Hill Short Message PC-Port by edremix — v1.0.2

## RecompLauncher support

- Adds a schema-based `recomplauncher.json` with Easy Setup for the player's own extracted PS5 game folder and a PS5 title ID check for `PPSA10112`.
- Adds launcher settings for 16:9, 21:9, and 32:9 output sizes, preserved or stretched ultrawide output, and standard/experimental performance profiles.
- Adds a console-language setting with all 31 languages supported by the bundled KytyPS5 build; English (United States) is the default.
- Adds the same language selection to the normal direct-launch menu.
- Starts with the standard 1920×1080 profile without a keyboard prompt when launched by RecompLauncher.
- Uses RecompLauncher's per-game data folder for Kyty saves, trophies, logs, and shader cache.
- Adds `Build-PortableRelease.ps1` so the manifest is included at the ZIP root in each portable release. The packaging script rejects an empty launcher and excludes the standalone installer, game/user files, and Kyty runtime caches.
- Adds the official theme-aware RecompLauncher badge and documents the current Windows-only, untested Proton/Linux status.

The standalone installer remains a manual setup path; RecompLauncher uses the portable ZIP.

This is an emulator-based game port, not a native PC conversion or native recompilation.

## Changes and improvements

- **Portable KytyPS5 runtime:** bundles the tested KytyPS5 `d3e3251` Windows runtime and its required Qt/runtime files. Users do not need a separate Kyty installation.
- **RecompLauncher metadata:** adds `recomplauncher.json` so the launcher can request the player's own extracted `PPSA10112-app` folder and start the bundled runtime.
- **First-run installer:** asks for the extracted game folder, checks for `eboot.bin`, copies the user's folder into the per-user install location, writes the local path configuration, and creates Start menu and desktop shortcuts.
- **Display choices:** supports 1920×1080 and 2560×1440 (16:9), 2560×1080 and 3440×1440 (21:9), and 5120×1440 (32:9) output modes. Ultrawide choices preserve the 16:9 image with side bars or stretch it; they do not add field of view.
- **Performance profiles:** offers a standard baseline, an experimental AMD CPU patch option, and relaxed shader math as separate A/B choices.
- **Diagnostics:** keeps Kyty output and guest logs under unique filenames in `logs`, preserving reports from earlier runs, and enables the performance overlay for troubleshooting.
- **English materials:** translates the launcher prompts and includes separate installation and first-run setup guides.
- **Project identity:** uses the name “Silent Hill Short Message PC-Port by edremix” and includes original atmospheric icon artwork.
- **License notices:** includes KytyPS5's GPL-2.0-only license, the original Kyty MIT notice, and third-party notices shipped with the runtime.

## Game files and privacy

The public ZIP and installer contain **no game files, firmware, keys, saves, shader caches, or user configuration**. The installer asks each player to select their own extracted game folder and copies it locally during installation. The public GitHub release must not include a ROM-bearing installer.

## Compatibility status

On the author's AMD Radeon RX 7900 XT and Ryzen 7 9800X3D, gameplay was reported at roughly 20–35 FPS. A prior session reached the second save point and then crashed. Full-game stability is not established; this release does not claim full-game playability.

The ultrawide modes change the emulator output window only. Preserved mode uses side bars; stretch mode changes image proportions. Neither mode provides native ultrawide field of view. DLSS, FSR, and frame generation are not implemented or validated by this project.

## Requirements

- 64-bit Windows PC with a Vulkan 1.3-capable GPU.
- Your own extracted PS5 game copy, with `eboot.bin` in the selected folder.
- Game files are not included. Do not upload them, keys, saves, or cache data with the release.

See [Installation](docs/INSTALLATION.md), [Setup](docs/SETUP.md), and the [KytyPS5 source and license](README.md#kytyps5-notices-and-source).

