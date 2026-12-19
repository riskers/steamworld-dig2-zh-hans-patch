# Sets Language.Custom in the game's settings.xml (Windows).
# Usage: powershell -File setlang.ps1 zh-Hans   (or pass "" to reset)
param([string]$Value = 'zh-Hans')

$roots = @(
    "$env:APPDATA\SteamWorld Dig 2",
    "$env:LOCALAPPDATA\SteamWorld Dig 2",
    "$env:USERPROFILE\Documents\SteamWorld Dig 2",
    "$env:USERPROFILE\Saved Games\SteamWorld Dig 2"
) | Where-Object { Test-Path $_ }

if (-not $roots) {
    Write-Host 'settings.xml not found - select Chinese in game Options (Language).'
    exit 0
}

$files = Get-ChildItem $roots -Recurse -Filter settings.xml -ErrorAction SilentlyContinue
if (-not $files) {
    Write-Host 'settings.xml not found - select Chinese in game Options (Language).'
    exit 0
}

foreach ($f in $files) {
    $c = [IO.File]::ReadAllText($f.FullName)
    $c = [regex]::Replace($c, '(<Setting Key="Language\.Custom" Value=")[^"]*(")', ('$1' + $Value + '$2'))
    [IO.File]::WriteAllText($f.FullName, $c, [Text.UTF8Encoding]::new($false))
    Write-Host "Language set in: $($f.FullName)"
}
