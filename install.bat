@echo off
setlocal
title SteamWorld Dig 2 - Chinese Patch Installer

set "SCRIPT_DIR=%~dp0"
set "PATCH=%SCRIPT_DIR%patch"

rem ---- locate game ----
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
  echo Game folder was not found automatically.
  echo Drag the game folder ^(that contains the game exe^) into this window, then press Enter:
  set /p "GAME=Path: "
)
if "%GAME:~-1%"=="\" set "GAME=%GAME:~0,-1%"

set "BUNDLE="
if exist "%GAME%\Bundle\Definitions\languages.xml" set "BUNDLE=%GAME%\Bundle"
if not defined BUNDLE if exist "%GAME%\SteamWorld Dig 2.app\Contents\Resources\Bundle\Definitions\languages.xml" set "BUNDLE=%GAME%\SteamWorld Dig 2.app\Contents\Resources\Bundle"
if not defined BUNDLE (
  echo ERROR: Bundle folder not found under "%GAME%"
  pause
  exit /b 1
)

rem ---- refuse to install while the game is running ----
tasklist /FI "IMAGENAME eq SteamWorld Dig 2.exe" 2>nul | find /I "SteamWorld" >nul
if not errorlevel 1 (
  echo The game is running. Please quit the game first, then run this again.
  pause
  exit /b 1
)

rem ---- backup original files, once ----
set "BK=%GAME%\_zh_patch_backup"
if not exist "%BK%\original.txt" (
  mkdir "%BK%\Fonts" "%BK%\Definitions" 2>nul
  copy /y "%BUNDLE%\Definitions\languages.xml" "%BK%\Definitions\" >nul
  for %%F in ("%PATCH%\Fonts\*") do if exist "%BUNDLE%\Fonts\%%~nxF" copy /y "%BUNDLE%\Fonts\%%~nxF" "%BK%\Fonts\" >nul
  echo Original files backed up to: %BK%
)

rem ---- install ----
copy /y "%PATCH%\Language\*.csv" "%BUNDLE%\Language\" >nul
copy /y "%PATCH%\Definitions\languages.xml" "%BUNDLE%\Definitions\" >nul
copy /y "%PATCH%\Fonts\*" "%BUNDLE%\Fonts\" >nul

rem ---- set game language ----
powershell -NoProfile -ExecutionPolicy Bypass -File "%SCRIPT_DIR%setlang.ps1" zh-Hans

echo.
echo Install complete! Start the game and enjoy.
echo To uninstall: run uninstall.bat in this folder.
pause
