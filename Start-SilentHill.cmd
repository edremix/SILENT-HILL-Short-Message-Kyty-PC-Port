@echo off
setlocal
title Silent Hill Short Message PC-Port by edremix
set "PACKAGE_DIR=%~dp0"

rem RecompLauncher passes the selected game folder. Kyty is bundled portably.
rem A second Kyty folder argument and config.local.cmd remain available for local A/B runs.
if "%~1"=="" goto load_config
set "GAME_DIR=%~1"
set "KYTY_HOME=%PACKAGE_DIR%Kyty"
if /i not "%RECOMPLAUNCHER%"=="1" if not "%~2"=="" set "KYTY_HOME=%~2"
if /i "%RECOMPLAUNCHER%"=="1" goto launcher_defaults
goto paths_loaded

:launcher_defaults
set "SCREEN_WIDTH=1920"
set "SCREEN_HEIGHT=1080"
set "STRETCH_ARG="
set "PERF_MODE=Standard"
set "PERF_ARGS="
set "CONSOLE_LANGUAGE=1"
shift

:parse_launcher_args
if "%~1"=="" goto launcher_args_done
if /i "%~1"=="--resolution=1920x1080" goto res_1920
if /i "%~1"=="--resolution=2560x1440" goto res_2560_1440
if /i "%~1"=="--resolution=2560x1080" goto res_2560_1080
if /i "%~1"=="--resolution=3440x1440" goto res_3440_1440
if /i "%~1"=="--resolution=5120x1440" goto res_5120_1440
if /i "%~1"=="--console-language" goto launcher_language
if /i "%~1"=="--aspect=preserve" set "STRETCH_ARG="
if /i "%~1"=="--aspect=stretch" set "STRETCH_ARG=--stretch"
if /i "%~1"=="--profile=standard" set "PERF_MODE=Standard"
if /i "%~1"=="--profile=standard" set "PERF_ARGS="
if /i "%~1"=="--profile=amd-cpu" set "PERF_MODE=AMD CPU patches (experimental)"
if /i "%~1"=="--profile=amd-cpu" set "PERF_ARGS=--amd-cpu"
if /i "%~1"=="--profile=relaxed-shader-float" set "PERF_MODE=Relaxed shader math (experimental)"
if /i "%~1"=="--profile=relaxed-shader-float" set "PERF_ARGS=--relaxed-shader-float"
shift
goto parse_launcher_args

:res_1920
set "SCREEN_WIDTH=1920"
set "SCREEN_HEIGHT=1080"
shift
goto parse_launcher_args
:res_2560_1440
set "SCREEN_WIDTH=2560"
set "SCREEN_HEIGHT=1440"
shift
goto parse_launcher_args
:res_2560_1080
set "SCREEN_WIDTH=2560"
set "SCREEN_HEIGHT=1080"
shift
goto parse_launcher_args
:res_3440_1440
set "SCREEN_WIDTH=3440"
set "SCREEN_HEIGHT=1440"
shift
goto parse_launcher_args
:res_5120_1440
set "SCREEN_WIDTH=5120"
set "SCREEN_HEIGHT=1440"
shift
goto parse_launcher_args
:launcher_language
shift
if "%~1"=="" goto launcher_args_done
set "CONSOLE_LANGUAGE=%~1"
shift
goto parse_launcher_args

:launcher_args_done
call :validate_console_language
if errorlevel 1 (
    echo Invalid console language ID: %CONSOLE_LANGUAGE%
    exit /b 2
)
if not defined RECOMPLAUNCHER_DATA (
    echo RecompLauncher did not provide its game data folder.
    exit /b 2
)
goto paths_loaded

:load_config
if not exist "%PACKAGE_DIR%config.local.cmd" (
    echo First setup: copy config.example.cmd to config.local.cmd and edit the two paths.
    echo.
    if /i not "%RECOMPLAUNCHER%"=="1" pause
    exit /b 2
)
call "%PACKAGE_DIR%config.local.cmd"

:paths_loaded

if not defined KYTY_HOME (
    echo KYTY_HOME is missing in config.local.cmd.
    if /i not "%RECOMPLAUNCHER%"=="1" pause
    exit /b 2
)
if not defined GAME_DIR (
    echo GAME_DIR is missing in config.local.cmd.
    if /i not "%RECOMPLAUNCHER%"=="1" pause
    exit /b 2
)

if not exist "%KYTY_HOME%\kyty_emulator.exe" (
    echo Kyty executable not found: "%KYTY_HOME%\kyty_emulator.exe"
    if /i not "%RECOMPLAUNCHER%"=="1" pause
    exit /b 1
)
if not exist "%GAME_DIR%\eboot.bin" (
    echo Game folder must contain eboot.bin: "%GAME_DIR%"
    if /i not "%RECOMPLAUNCHER%"=="1" pause
    exit /b 1
)

if /i "%RECOMPLAUNCHER%"=="1" goto start_game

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
if /i not "%RECOMPLAUNCHER%"=="1" pause
exit /b 2

:ultrawide
echo.
echo   1. Preserve 16:9 image (black side bars)
echo   2. Stretch image to fill (distorts proportions)
set /p "ASPECT_MODE=Display mode (1-2): "
if "%ASPECT_MODE%"=="2" set "STRETCH_ARG=--stretch"
if not "%ASPECT_MODE%"=="1" if not "%ASPECT_MODE%"=="2" (
    echo Invalid choice.
    if /i not "%RECOMPLAUNCHER%"=="1" pause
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
    if /i not "%RECOMPLAUNCHER%"=="1" pause
    exit /b 2
)

echo.
echo Select console language (PS5 language ID):
echo   0 Japanese                         1 English (United States)
echo   2 French (France)                 3 Spanish (Spain)
echo   4 German                          5 Italian
echo   6 Dutch                           7 Portuguese (Portugal)
echo   8 Russian                         9 Korean
echo  10 Chinese (Traditional)          11 Chinese (Simplified)
echo  12 Finnish                        13 Swedish
echo  14 Danish                         15 Norwegian
echo  16 Polish                         17 Portuguese (Brazil)
echo  18 English (United Kingdom)       19 Turkish
echo  20 Spanish (Latin America)        21 Arabic
echo  22 French (Canada)                23 Czech
echo  24 Hungarian                      25 Greek
echo  26 Romanian                       27 Thai
echo  28 Vietnamese                     29 Indonesian
echo  30 Ukrainian
set /p "CONSOLE_LANGUAGE=Choice (0-30, Enter=1): "
if not defined CONSOLE_LANGUAGE set "CONSOLE_LANGUAGE=1"
call :validate_console_language
if errorlevel 1 (
    echo Invalid console language ID. Enter a number from 0 to 30.
    if /i not "%RECOMPLAUNCHER%"=="1" pause
    exit /b 2
)

:start_game
set "WORK_DIR=%KYTY_HOME%"
set "LOG_DIR=%PACKAGE_DIR%logs"
if /i "%RECOMPLAUNCHER%"=="1" (
    set "WORK_DIR=%RECOMPLAUNCHER_DATA%"
    set "LOG_DIR=%RECOMPLAUNCHER_DATA%\logs"
)
if not exist "%WORK_DIR%" mkdir "%WORK_DIR%"
if not exist "%LOG_DIR%" mkdir "%LOG_DIR%"
set "LOG_TAG=%RANDOM%-%RANDOM%"
set "KYTY_LOG=%LOG_DIR%\SilentHill-kyty-%LOG_TAG%.log"
set "GUEST_LOG=%LOG_DIR%\SilentHill-guest-%LOG_TAG%.txt"
cd /d "%WORK_DIR%"
echo Starting SILENT HILL: The Short Message with KytyPS5.
echo Output size: %SCREEN_WIDTH%x%SCREEN_HEIGHT%
echo Performance profile: %PERF_MODE%
echo Console language ID: %CONSOLE_LANGUAGE%
echo Game folder: "%GAME_DIR%"
echo Log files: "%KYTY_LOG%" and "%GUEST_LOG%"
echo.

"%KYTY_HOME%\kyty_emulator.exe" --game "%GAME_DIR%" --screen-width %SCREEN_WIDTH% --screen-height %SCREEN_HEIGHT% --console-language %CONSOLE_LANGUAGE% %STRETCH_ARG% %PERF_ARGS% --present-mode Mailbox --shader-cache --perf-overlay --printf-direction File --printf-output-file "%GUEST_LOG%" > "%KYTY_LOG%" 2>&1
set "GAME_EXIT=%ERRORLEVEL%"
>>"%KYTY_LOG%" echo Kyty exit code: %GAME_EXIT%
echo.
echo KytyPS5 exited with code %GAME_EXIT%.
echo Logs: "%KYTY_LOG%" and "%GUEST_LOG%"
if /i not "%RECOMPLAUNCHER%"=="1" pause
exit /b %GAME_EXIT%

:validate_console_language
set "VALID_LANGUAGE="
for %%L in (0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30) do if "%CONSOLE_LANGUAGE%"=="%%L" set "VALID_LANGUAGE=1"
if not defined VALID_LANGUAGE exit /b 1
exit /b 0
