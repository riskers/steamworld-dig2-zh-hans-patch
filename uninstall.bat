@echo off
setlocal
title SteamWorld Dig 2 - Chinese Patch Uninstaller

set "SCRIPT_DIR=%~dp0"

set "GAME="
if not "%~1"=="" set "GAME=%~1"
if not defined GAME (
  for %%D in (
    "C:\Program Files (x86)\Steam\steamapps\common\SteamWorld Dig 2"
    "C:\Program Files\Steam\steamapps\common\SteamWorld Dig 2"
    "D:\Steam\steamapps\common\SteamWorld Dig 2"
    "D:\SteamLibrary\steamapps\common\SteamWorld Dig 2"
    "E:\Steam\steamapps\common\SteamWorld Dig 2"
    "E:\SteamLibrary\steamapps\common\SteamWorld Dig 2"
  ) do if exist "%%~D" set "GAME=%%~D"
)
if not defined GAME (
  echo Drag the game folder ^(that contains the game exe^) into this window, then press Enter:
  set /p "GAME=Path: "
)
if "%GAME:~-1%"=="\" set "GAME=%GAME:~0,-1%"

set "BUNDLE="
if exist "%GAME%\Bundle\Definitions\languages.xml" set "BUNDLE=%GAME%\Bundle"
if not defined BUNDLE if exist "%GAME%\SteamWorld Dig 2.app\Contents\Resources\Bundle\Definitions\languages.xml" set "BUNDLE=%GAME%\SteamWorld Dig 2.app\Contents\Resources\Bundle"
set "BK=%GAME%\_zh_patch_backup"

if not exist "%BK%\original.txt" (
  echo ERROR: backup folder not found at "%BK%"
  echo The patch was probably never installed, or the backup was deleted.
  pause
  exit /b 1
)

tasklist /FI "IMAGENAME eq SteamWorld Dig 2.exe" 2>nul | find /I "SteamWorld" >nul
if not errorlevel 1 (
  echo The game is running. Please quit the game first, then run this again.
  pause
  exit /b 1
)

rem ---- restore original files ----
copy /y "%BK%\Fonts\*" "%BUNDLE%\Fonts\" >nul
copy /y "%BK%\Definitions\languages.xml" "%BUNDLE%\Definitions\" >nul
del /q "%BUNDLE%\Language\zh-Hans.csv" "%BUNDLE%\Language\zh-Hans_conversations.csv" 2>nul

rem ---- reset language setting ----
powershell -NoProfile -ExecutionPolicy Bypass -File "%SCRIPT_DIR%setlang.ps1" ""

echo Original files restored. Patch uninstalled.
pause
