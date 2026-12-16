# First-run setup

## RecompLauncher

Easy Setup asks for your own extracted PS5 game folder. Pick the `PPSA10112-app` folder containing `eboot.bin`. The profile checks the PS5 title ID before Play is enabled. Choose output resolution, ultrawide image handling, and performance profile on the game's Settings page. The default is 1920×1080 with the standard profile; Play starts without a console prompt. RecompLauncher stores saves, trophies, logs, and Kyty's shader cache in the game's per-user data folder.

## Game folder

Use your own extracted copy of **SILENT HILL: The Short Message** for PS5. In setup, choose the `PPSA10112-app` folder that contains `eboot.bin`. The installer copies that folder into the port's installation directory and stores its path in `config.local.cmd`.

## Display options

When launching directly, choose an output window size:

- 1920×1080 or 2560×1440 (16:9)
- 2560×1080 or 3440×1440 (21:9)
- 5120×1440 (32:9)

For ultrawide output, choose either a proportionally preserved 16:9 image with side bars or stretched output. RecompLauncher has the same options on its Settings page. Stretching does not expand the game's field of view. Larger output sizes may reduce performance.

## Performance profiles

- **Standard**: baseline Kyty settings.
- **AMD CPU patches**: experimental; use for comparison.
- **Relaxed shader math**: may improve speed with possible accuracy trade-offs.

Change one option at a time and compare the same area. RecompLauncher exposes these profiles in the game's Settings page. These options do not guarantee higher frame rates. AMD Fluid Motion Frames is controlled in the graphics driver and is not enabled by this launcher.

## Logs and save data

Kyty output and guest logs are written to `logs`. RecompLauncher mode writes logs, saves, trophies, and the shader cache under the per-game data folder, keeping them separate from replaceable program files. Manual mode writes logs beside the package and saves/trophies under the bundled `Kyty` folder. Do not send logs containing personal paths publicly without reviewing them first.

## Current compatibility status

On the author's AMD Radeon RX 7900 XT and Ryzen 7 9800X3D, gameplay was reported at roughly 20–35 FPS. A prior session crashed after the second save point, so full-game stability is not established. Performance and stability vary by Kyty build, driver, hardware, and game area.

