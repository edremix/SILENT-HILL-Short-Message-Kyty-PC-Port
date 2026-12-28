# Bundled KytyPS5 runtime

The portable Windows package includes KytyPS5 release `KytyPS5-2026-12-04-d3e3251`, built from commit `d3e3251`. The matching source and release are linked from the [KytyPS5 repository](https://github.com/KytyPS5/KytyPS5/tree/KytyPS5-2026-12-04-d3e3251) and [release page](https://github.com/KytyPS5/KytyPS5/releases/tag/KytyPS5-2026-12-04-d3e3251).

This project does not patch or rebuild KytyPS5. `Start-SilentHill.cmd` launches the bundled `Kyty/kyty_emulator.exe` and passes the selected output dimensions, optional stretch mode, performance flags, game folder, and log paths. The Kyty license and third-party notices shipped with the runtime are included under `Kyty/licenses/`.

The RecompLauncher settings select 16:9, 21:9, or 32:9 output dimensions; preserve or stretch the 16:9 image; choose the standard, AMD CPU patch, or relaxed shader math profile; and set the console language with KytyPS5's `--console-language` option. IDs 0–30 follow the language names in the bundled KytyPS5 launcher, with ID 1 (English United States) as the default. The game may only include some languages in its own files. The resolution setting changes the output window size and does not add field of view or change the game's internal render resolution.

## Release verification

The v1.0.1 launcher was recovered from the local ROM-free release archive and matched byte-for-byte. v1.0.2 adds the console-language selection; its `Start-SilentHill.cmd` is 7,976 bytes with SHA-256 `C9D77B087745599BA4F7AE4875019D7092391E8B365BBBBE15A1D885DC392D44`. The portable release builder rejects an empty or whitespace-only launcher, checks that the ZIP contains a non-empty launcher at its root, and excludes Kyty's runtime data folders (`_DownloadData`, `_PipelineCache`, `_SaveData`, `_Trophies`).
