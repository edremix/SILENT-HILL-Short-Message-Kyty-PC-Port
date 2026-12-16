# Installation

## RecompLauncher

Install the portable Windows ZIP from the GitHub releases. RecompLauncher reads the included `recomplauncher.json` and asks for your own extracted PS5 game folder. Select the folder containing `eboot.bin`; the profile verifies title ID `PPSA10112`. KytyPS5 is bundled in the ZIP, so no separate emulator installation is needed. The standalone setup EXE is not used by RecompLauncher.

## Standalone Windows installer

1. Download and run `Silent-Hill-Short-Message-PC-Port-by-edremix-installer-1.0.0-Windows-x64.exe`.
2. Select your own extracted PS5 game folder. The selected folder must contain `eboot.bin`. If you select its parent, it may contain a `PPSA10112-app` subfolder.
3. Choose an installation folder. The default is under your Windows user profile and does not require administrator rights.
4. Setup copies the port and its bundled portable KytyPS5 runtime, then copies the selected game folder into `PPSA10112-app` inside the installation directory.
5. Start the game from the desktop shortcut or Start menu.

The public installer contains no game data. You must provide your own game copy. The installer does not download the game or firmware.

## Portable ZIP

Extract the latest `silent-hill-short-message-pc-port-by-edremix-v1.0.1-windows-x64.zip`. Copy `config.example.cmd` to `config.local.cmd`, edit `GAME_DIR` to point to your own extracted game folder, and run `Start-SilentHill.cmd`. The bundled Kyty runtime is used automatically.

## Remove the installation

Close the game. Remove the desktop shortcut and the `Silent Hill Short Message PC-Port by edremix` folder from the Start menu. Then delete the selected installation directory. For RecompLauncher installs, use its Saves tab to back up save data and trophies stored under its per-game data folder. Manual installs store them below `Kyty\_SaveData` and `Kyty\_Trophies`; back these up first if you want to keep them.

