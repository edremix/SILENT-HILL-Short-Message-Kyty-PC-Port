# Silent Hill Short Message PC-Port by edremix

<a href="https://recomplauncher.com/game/silent-hill-short-message-kyty-pc-port"><picture><source media="(prefers-color-scheme: dark)" srcset="https://recomplauncher.com/assets/press/launcher/badge-light.svg"><img alt="Get it on RecompLauncher" src="https://recomplauncher.com/assets/press/launcher/badge-dark.svg" height="48"></picture></a>

<a href="https://www.buymeacoffee.com/edremix" target="_blank"><img src="https://cdn.buymeacoffee.com/buttons/v2/default-yellow.png" alt="Buy Me a Coffee" style="height: 60px !important;width: 217px !important;" ></a>

[![ko-fi](https://ko-fi.com/img/githubbutton_sm.svg)](https://ko-fi.com/J3J51IXR7B)

## How to play

Install the portable Windows ZIP from the [v1.0.2 GitHub release](https://github.com/edremix/SILENT-HILL-Short-Message-Kyty-PC-Port/releases/tag/v1.0.2). In RecompLauncher, choose your own extracted PS5 game folder when Easy Setup asks for it, then press Play. The folder must contain `eboot.bin` and have the PS5 title ID `PPSA10112`. RecompLauncher settings choose the output resolution, ultrawide image mode, performance profile, and console language.

The project is [listed on RecompLauncher](https://recomplauncher.com/game/silent-hill-short-message-kyty-pc-port) as a Kyty-based package. The badge links to its game page.

Kyty-based Windows game port for **SILENT HILL: The Short Message**.

This Windows package includes a portable KytyPS5 runtime and a launcher profile for playing a user's own extracted PS5 game copy. It is an **emulator-based game port**, not a native PC port or a native recompilation. RecompLauncher can list game ports and emulators; catalog acceptance is subject to its review.

## RecompLauncher setup

Each portable release ZIP includes `recomplauncher.json` at its root. Easy Setup asks for the user's own extracted PS5 game folder containing `eboot.bin` and checks title ID `PPSA10112`. KytyPS5 is included under `Kyty/`; a separate Kyty installation is not needed. RecompLauncher starts `Start-SilentHill.cmd` with that folder and uses its settings for resolution, aspect handling, performance, and console language. English (United States) is the default console language. In RecompLauncher mode, the launcher selects 1920×1080 with the standard profile by default and does not wait for console input. Saves, trophies, logs, and the shader cache use RecompLauncher's per-game data folder.

## Windows installer

The standalone setup EXE from v1.0.0 is for manual Windows installation; RecompLauncher does not run installers. For RecompLauncher and portable manual setup, use the portable ZIP and follow [Installation](docs/INSTALLATION.md).

## Run outside RecompLauncher

1. Extract the package.
2. Provide your own extracted game folder containing `eboot.bin`.
3. Copy `config.example.cmd` to `config.local.cmd`, edit `GAME_DIR`, then run `Start-SilentHill.cmd`.

The launcher uses the bundled Kyty runtime by default. A local `config.local.cmd` can still point to another Kyty folder for A/B comparisons.

Choose a 16:9 window (1920×1080 or 2560×1440), an ultrawide window (2560×1080 or 3440×1440), or a 32:9 window (5120×1440). On non-16:9 windows, choose between preserving the 16:9 game image with side bars or stretching it to fill the window. RecompLauncher exposes these as per-game settings; direct manual launch keeps the interactive menu. The console-language setting passes one of KytyPS5's supported PS5 language IDs to the game; English (United States) is the default. The game still needs to contain the selected language. Stretching changes proportions; it does not add horizontal field of view. Higher output sizes may reduce performance.

These are host window/output sizes; they do not guarantee a lower internal PS5 render resolution. Changing the game's internal resolution would need a separate title-specific Kyty patch, which this profile does not include.

Then select a performance profile. Standard uses no experimental CPU/shader options. AMD CPU patches and relaxed shader math are separate A/B options: test them one at a time in the same game area. The AMD patch is experimental; relaxed math can be faster but less accurate. Kyty output and guest printf logs are written to uniquely named files in `logs/`.

## Compatibility notes

On the author's AMD Radeon RX 7900 XT / Ryzen 7 9800X3D system, gameplay was reported at roughly 20–35 FPS. A previous run crashed after reaching the second save point, so full-game stability is not established. Results can vary by Kyty build, driver, hardware, and game area. An earlier AnyPS5-based experiment ran materially slower on this machine.

The captured gameplay overlay showed high memory use (27.7 GB RAM and 12.9/13.6 GB VRAM) while the game ran near 20 FPS. Kyty's log later showed shader-cache hits without misses, so missing-shader compilation was not the main limit in that observed section. Closing GPU-heavy and memory-heavy apps may reduce memory pressure, though it may not raise the base frame rate if the emulator remains GPU-limited.

AMD Fluid Motion Frames 2.1 was enabled in Adrenalin, but generated-frame output was not separately measured. It may smooth displayed motion, but it does not improve the game's underlying simulation/render rate and can add artifacts or latency. It is not configured by this package.

The current 1.0.1 release ships only the portable Windows build; the historical 1.0.0 release also includes a standalone installer. Linux, Proton, and Steam Deck behavior have not been tested.

## KytyPS5 notices and source

The bundled runtime is KytyPS5 build `d3e3251` (`KytyPS5-2026-12-04-d3e3251`). KytyPS5 is licensed under GPL-2.0-only. Its license and original Kyty MIT notice are included with the runtime, along with the third-party notices shipped in the Kyty distribution. The corresponding source is available from the [KytyPS5 source repository](https://github.com/KytyPS5/KytyPS5/tree/KytyPS5-2026-12-04-d3e3251) and the [matching release](https://github.com/KytyPS5/KytyPS5/releases/tag/KytyPS5-2026-12-04-d3e3251).

See [Bundled KytyPS5 runtime](docs/KYTY-RUNTIME.md) for the included build identifier, launcher options, and release verification details.

Do not include game files, extracted assets, saves, keys, shader caches, or other user data in a public release. Players must provide their own game copy. This project is not affiliated with Konami or Sony.

## References

- [KytyPS5 source](https://github.com/KytyPS5/KytyPS5)
- [KytyPS5 GPL-2.0-only license](https://github.com/KytyPS5/KytyPS5/blob/main/LICENSE)
- [RecompLauncher developer guide](https://github.com/elripalda/RecompLauncher/blob/main/docs/DEVELOPERS.md)
- [RecompLauncher submission page](https://recomplauncher.com/submit)
- [Changelog](CHANGELOG.md)

