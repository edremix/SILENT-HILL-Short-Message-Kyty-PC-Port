# Changelog

## 1.0.2

- Add selectable PS5 console language to the direct launcher and RecompLauncher settings (English US by default).

## 1.0.0

- First release as **Silent Hill Short Message PC-Port by edremix**.
- Bundle the KytyPS5 `d3e3251` portable runtime and its license notices.
- Add RecompLauncher setup metadata for a user's own extracted `PPSA10112-app` folder.
- Add an English launcher flow, installation guide, setup guide, and original app icon artwork.
- Give each run unique log filenames so it does not overwrite previous reports.
- The public build contains no PS5 game data, saves, keys, or shader cache.
- Reported gameplay on the author's system is approximately 20–35 FPS; full-game stability is not established.
# v1.0.1

- Added RecompLauncher Settings for output resolution, ultrawide image handling, and performance profiles.
- Added a direct-launch mode that uses RecompLauncher's selected game folder and per-game data path without waiting for console input.
- Moved RecompLauncher saves, trophies, logs, and shader cache paths under `{data}`.
- Added PS5 title ID verification and the themed RecompLauncher README badge.
- Added a portable release packaging script that always includes the manifest at the ZIP root and omits the standalone installer.
