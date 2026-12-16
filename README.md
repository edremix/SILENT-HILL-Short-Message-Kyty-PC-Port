Attempting to perform the InitializeDefaultDrives operation on the 'FileSystem' provider failed.
# Silent Hill Short Message PC-Port by edremix

Kyty-based Windows game port for **SILENT HILL: The Short Message**.

This Windows package includes a portable KytyPS5 runtime and a launcher profile for playing a user's own extracted PS5 game copy. It is an **emulator-based game port**, not a native PC port or a native recompilation. RecompLauncher can list game ports and emulators; catalog acceptance is subject to its review.

## RecompLauncher setup

The release contains `recomplauncher.json`. Easy Setup asks for the user's own extracted `PPSA10112-app` folder containing `eboot.bin`. KytyPS5 is included under `Kyty/`; a separate Kyty installation is not needed. RecompLauncher starts `Start-SilentHill.cmd` with the selected game folder.

## Windows installer

Run `Silent-Hill-Short-Message-PC-Port-by-edremix-installer-1.0.0-Windows-x64.exe`. During installation, select your own extracted game folder; setup copies it into the installation directory. The public installer contains no game data. For manual setup, use the portable ZIP and follow [Installation](docs/INSTALLATION.md).

## Run outside RecompLauncher

1. Extract the package.
2. Provide your own extracted game folder containing `eboot.bin`.
3. Copy `config.example.cmd` to `config.local.cmd`, edit `GAME_DIR`, then run `Start-SilentHill.cmd`.

The launcher uses the bundled Kyty runtime by default. A local `config.local.cmd` can still point to another Kyty folder for A/B comparisons.

Choose a 16:9 window (1920×1080 or 2560×1440), an ultrawide window (2560×1080 or 3440×1440), or a 32:9 window (5120×1440). On non-16:9 windows, choose between preserving the 16:9 game image with side bars or stretching it to fill the window. Stretching changes proportions; it does not add horizontal field of view. Higher output sizes may reduce performance.

These are host window/output sizes; they do not guarantee a lower internal PS5 render resolution. Changing the game's internal resolution would need a separate title-specific Kyty patch, which this profile does not include.

Then select a performance profile. Standard uses no experimental CPU/shader options. AMD CPU patches and relaxed shader math are separate A/B options: test them one at a time in the same game area. The AMD patch is experimental; relaxed math can be faster but less accurate. Kyty output and guest printf logs are written to uniquely named files in `logs/`.

## Compatibility notes

On the author's AMD Radeon RX 7900 XT / Ryzen 7 9800X3D system, gameplay was reported at roughly 20–35 FPS. A previous run crashed after reaching the second save point, so full-game stability is not established. Results can vary by Kyty build, driver, hardware, and game area. An earlier AnyPS5-based experiment ran materially slower on this machine.

The captured gameplay overlay showed high memory use (27.7 GB RAM and 12.9/13.6 GB VRAM) while the game ran near 20 FPS. Kyty's log later showed shader-cache hits without misses, so missing-shader compilation was not the main limit in that observed section. Closing GPU-heavy and memory-heavy apps may reduce memory pressure, though it may not raise the base frame rate if the emulator remains GPU-limited.

AMD Fluid Motion Frames 2.1 was enabled in Adrenalin, but generated-frame output was not separately measured. It may smooth displayed motion, but it does not improve the game's underlying simulation/render rate and can add artifacts or latency. It is not configured by this package.

## KytyPS5 notices and source

The bundled runtime is KytyPS5 build `d3e3251` (`KytyPS5-2026-12-04-d3e3251`). KytyPS5 is licensed under GPL-2.0-only. Its license and original Kyty MIT notice are included with the runtime, along with the third-party notices shipped in the Kyty distribution. The corresponding source is available from the [KytyPS5 source repository](https://github.com/KytyPS5/KytyPS5/tree/KytyPS5-2026-12-04-d3e3251) and the [matching release](https://github.com/KytyPS5/KytyPS5/releases/tag/KytyPS5-2026-12-04-d3e3251).

Do not include game files, extracted assets, saves, keys, shader caches, or other user data in a public release. Players must provide their own game copy. This project is not affiliated with Konami or Sony.

## References

- [KytyPS5 source](https://github.com/KytyPS5/KytyPS5)
- [KytyPS5 GPL-2.0-only license](https://github.com/KytyPS5/KytyPS5/blob/main/LICENSE)
- [RecompLauncher developer guide](https://github.com/elripalda/RecompLauncher/blob/main/docs/DEVELOPERS.md)
- [RecompLauncher submission page](https://recomplauncher.com/submit)
- [Changelog](CHANGELOG.md)

