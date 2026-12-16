Attempting to perform the InitializeDefaultDrives operation on the 'FileSystem' provider failed.
# First-run setup

## Game folder

Use your own extracted copy of **SILENT HILL: The Short Message** for PS5. In setup, choose the `PPSA10112-app` folder that contains `eboot.bin`. The installer copies that folder into the port's installation directory and stores its path in `config.local.cmd`.

## Display options

At launch, choose an output window size:

- 1920×1080 or 2560×1440 (16:9)
- 2560×1080 or 3440×1440 (21:9)
- 5120×1440 (32:9)

For ultrawide output, choose either a proportionally preserved 16:9 image with side bars or stretched output. Stretching does not expand the game's field of view. Larger output sizes may reduce performance.

## Performance profiles

- **Standard**: baseline Kyty settings.
- **AMD CPU patches**: experimental; use for comparison.
- **Relaxed shader math**: may improve speed with possible accuracy trade-offs.

Change one option at a time and compare the same area. These options do not guarantee higher frame rates. AMD Fluid Motion Frames is controlled in the graphics driver and is not enabled by this launcher.

## Logs and save data

Kyty output and guest logs are written to `logs`. Save data and trophies are stored under the bundled `Kyty` folder and are included in the RecompLauncher save paths. Do not send logs containing personal paths publicly without reviewing them first.

## Current compatibility status

On the author's AMD Radeon RX 7900 XT and Ryzen 7 9800X3D, gameplay was reported at roughly 20–35 FPS. A prior session crashed after the second save point, so full-game stability is not established. Performance and stability vary by Kyty build, driver, hardware, and game area.

