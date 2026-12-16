Attempting to perform the InitializeDefaultDrives operation on the 'FileSystem' provider failed.
@echo off
setlocal
title Silent Hill Short Message PC-Port by edremix
set "PACKAGE_DIR=%~dp0"

rem RecompLauncher passes the selected game folder. Kyty is bundled portably.
rem A second Kyty folder argument and config.local.cmd remain available for local A/B runs.
if "%~1"=="" goto load_config
set "GAME_DIR=%~1"
set "KYTY_HOME=%PACKAGE_DIR%Kyty"
if not "%~2"=="" set "KYTY_HOME=%~2"
goto paths_loaded

:load_config
if not exist "%PACKAGE_DIR%config.local.cmd" (
    echo First setup: copy config.example.cmd to config.local.cmd and edit the two paths.
    echo.
    pause
    exit /b 2
)
call "%PACKAGE_DIR%config.local.cmd"

:paths_loaded

if not defined KYTY_HOME (
    echo KYTY_HOME is missing in config.local.cmd.
    pause
    exit /b 2
)
if not defined GAME_DIR (
    echo GAME_DIR is missing in config.local.cmd.
    pause
    exit /b 2
)

if not exist "%KYTY_HOME%\kyty_emulator.exe" (
    echo Kyty executable not found: "%KYTY_HOME%\kyty_emulator.exe"
    pause
    exit /b 1
)
if not exist "%GAME_DIR%\eboot.bin" (
    echo Game folder must contain eboot.bin: "%GAME_DIR%"
    pause
    exit /b 1
)

echo.
echo Silent Hill Short Message PC-Port by edremix
echo =============================================
echo Select a window resolution:
echo   1. Widescreen 16:9  - 1920x1080
echo   2. Widescreen 16:9  - 2560x1440
echo   3. Ultrawide 21:9   - 2560x1080
echo   4. Ultrawide 21:9   - 3440x1440
echo   5. Superwide 32:9   - 5120x1440
set /p "DISPLAY_MODE=Choice (1-5): "
set "STRETCH_ARG="
if "%DISPLAY_MODE%"=="1" (
    set "SCREEN_WIDTH=1920"
    set "SCREEN_HEIGHT=1080"
    goto selected
)
if "%DISPLAY_MODE%"=="2" (
    set "SCREEN_WIDTH=2560"
    set "SCREEN_HEIGHT=1440"
    goto selected
)
if "%DISPLAY_MODE%"=="3" (
    set "SCREEN_WIDTH=2560"
    set "SCREEN_HEIGHT=1080"
    goto ultrawide
)
if "%DISPLAY_MODE%"=="4" (
    set "SCREEN_WIDTH=3440"
    set "SCREEN_HEIGHT=1440"
    goto ultrawide
)
if "%DISPLAY_MODE%"=="5" (
    set "SCREEN_WIDTH=5120"
    set "SCREEN_HEIGHT=1440"
    goto ultrawide
)
echo Invalid choice.
pause
exit /b 2

:ultrawide
echo.
echo   1. Preserve 16:9 image (black side bars)
echo   2. Stretch image to fill (distorts proportions)
set /p "ASPECT_MODE=Display mode (1-2): "
if "%ASPECT_MODE%"=="2" set "STRETCH_ARG=--stretch"
if not "%ASPECT_MODE%"=="1" if not "%ASPECT_MODE%"=="2" (
    echo Invalid choice.
    pause
    exit /b 2
)

:selected

echo.
echo Select a performance profile:
echo   1. Standard (recommended baseline)
echo   2. AMD CPU patches (experimental)
echo   3. Relaxed shader math (faster, may be less accurate)
set /p "PERF_MODE=Choice (1-3): "
set "PERF_ARGS="
if "%PERF_MODE%"=="2" set "PERF_ARGS=--amd-cpu"
if "%PERF_MODE%"=="3" set "PERF_ARGS=--relaxed-shader-float"
if not "%PERF_MODE%"=="1" if not "%PERF_MODE%"=="2" if not "%PERF_MODE%"=="3" (
    echo Invalid choice.
    pause
    exit /b 2
)

set "LOG_DIR=%PACKAGE_DIR%logs"
if not exist "%LOG_DIR%" mkdir "%LOG_DIR%"
set "LOG_TAG=%RANDOM%-%RANDOM%"
set "KYTY_LOG=%LOG_DIR%\SilentHill-kyty-%LOG_TAG%.log"
set "GUEST_LOG=%LOG_DIR%\SilentHill-guest-%LOG_TAG%.txt"
cd /d "%KYTY_HOME%"
echo Starting SILENT HILL: The Short Message with KytyPS5.
echo Output size: %SCREEN_WIDTH%x%SCREEN_HEIGHT%
echo Performance profile: %PERF_MODE%
echo Game folder: "%GAME_DIR%"
echo Log files: "%KYTY_LOG%" and "%GUEST_LOG%"
echo.

kyty_emulator.exe --game "%GAME_DIR%" --screen-width %SCREEN_WIDTH% --screen-height %SCREEN_HEIGHT% %STRETCH_ARG% %PERF_ARGS% --present-mode Mailbox --shader-cache --perf-overlay --printf-direction File --printf-output-file "%GUEST_LOG%" > "%KYTY_LOG%" 2>&1
set "GAME_EXIT=%ERRORLEVEL%"
>>"%KYTY_LOG%" echo Kyty exit code: %GAME_EXIT%
echo.
echo KytyPS5 exited with code %GAME_EXIT%.
echo Logs: "%KYTY_LOG%" and "%GUEST_LOG%"
pause
exit /b %GAME_EXIT%

