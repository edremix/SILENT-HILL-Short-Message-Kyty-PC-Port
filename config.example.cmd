Attempting to perform the InitializeDefaultDrives operation on the 'FileSystem' provider failed.
@echo off
rem Copy this file to config.local.cmd and set the path to your own game folder.
rem The portable Kyty runtime is included beside this script.
set "KYTY_HOME=%~dp0Kyty"
rem Point GAME_DIR to your own extracted game dump containing eboot.bin.
set "GAME_DIR=C:\Path\To\PPSA10112-app"

