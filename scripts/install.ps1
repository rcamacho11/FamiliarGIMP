# FamiliarGIMP installer
# Sets up GIMP 3 on Windows to look and work like Photoshop, adds autosave,
# and turns on automatic GIMP updates. Safe to run more than once.
#
# Run it by double-clicking Install.bat in the folder above this one.
# Add -NoAutoUpdate to skip the automatic update task.

param([switch] $NoAutoUpdate)

$ErrorActionPreference = 'Stop'
$Root      = Split-Path -Parent $PSScriptRoot
$ConfigSrc = Join-Path $Root 'gimp-config'

function Say($text, $color = 'Gray') { Write-Host $text -ForegroundColor $color }
function Step($text) { Write-Host ''; Write-Host "==> $text" -ForegroundColor Cyan }
function Stop-Setup($text) {
    Write-Host ''
    Write-Host "Setup stopped: $text" -ForegroundColor Red
    Write-Host 'Nothing else was changed.' -ForegroundColor Red
    exit 1
}

Write-Host ''
Write-Host '  FamiliarGIMP setup' -ForegroundColor White
Write-Host '  GIMP, set up to feel like Photoshop' -ForegroundColor DarkGray

# Files downloaded from the internet are marked as blocked; clear that mark.
Get-ChildItem $Root -Recurse -File | Unblock-File -ErrorAction SilentlyContinue

# ---------------------------------------------------------------- 1. Find GIMP
Step 'Looking for GIMP 3'

function Find-Gimp {
    $dirs = @()
    foreach ($key in 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*',
                     'HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*',
                     'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*') {
        Get-ItemProperty $key -ErrorAction SilentlyContinue |
            Where-Object { $_.DisplayName -match '^GIMP 3' -and $_.InstallLocation } |
            ForEach-Object { $dirs += $_.InstallLocation.TrimEnd('\') }
    }
    $dirs += "$env:ProgramFiles\GIMP 3", "$env:LOCALAPPDATA\Programs\GIMP 3"
    foreach ($d in $dirs | Select-Object -Unique) {
        $exe = Get-ChildItem (Join-Path $d 'bin') -Filter 'gimp-3.*.exe' -ErrorAction SilentlyContinue |
               Where-Object { $_.Name -match '^gimp-3\.\d+\.exe$' } | Select-Object -First 1
        if ($exe) { return [pscustomobject]@{ Dir = $d; Exe = $exe.FullName; Series = ($exe.BaseName -replace '^gimp-', '') } }
    }
    return $null
}

$gimp = Find-Gimp
$winget = Join-Path $env:LOCALAPPDATA 'Microsoft\WindowsApps\winget.exe'

if (-not $gimp) {
    Say 'GIMP 3 is not installed. Installing it now from the official package (this can take a few minutes)...' Yellow
    if (-not (Test-Path $winget)) { Stop-Setup 'Windows Package Manager (winget) was not found. Install GIMP from https://www.gimp.org/downloads/ and run this again.' }
    & $winget install --id GIMP.GIMP --exact --silent --accept-package-agreements --accept-source-agreements
    $gimp = Find-Gimp
    if (-not $gimp) { Stop-Setup 'GIMP could not be installed. Install it from https://www.gimp.org/downloads/ and run this again.' }
}
Say "Found GIMP $($gimp.Series) in $($gimp.Dir)" Green

# GIMP keeps its data (themes) in share\gimp\<api version>, for example share\gimp\3.0
$dataDir = Get-ChildItem (Join-Path $gimp.Dir 'share\gimp') -Directory |
           Where-Object { Test-Path (Join-Path $_.FullName 'themes\Default\common-dark.css') } |
           Select-Object -First 1
if (-not $dataDir) { Stop-Setup "GIMP's built-in theme files were not found. Try reinstalling GIMP." }

# ---------------------------------------------------------------- 2. Close GIMP
Step 'Making sure GIMP is closed'
while (Get-Process -Name 'gimp*' -ErrorAction SilentlyContinue) {
    Say 'GIMP is open. Save your work, close GIMP, then press Enter here.' Yellow
    [void](Read-Host)
}
Say 'GIMP is closed.' Green

# ---------------------------------------------------------------- 3. Back up
$target = Join-Path $env:APPDATA "GIMP\$($gimp.Series)"
Step 'Backing up your current GIMP settings'
if (Test-Path $target) {
    $stamp  = Get-Date -Format 'yyyy-MM-dd_HH-mm-ss'
    $backup = "$target-backup-$stamp"
    Copy-Item $target $backup -Recurse
    Say "Saved a copy of your old settings in $backup" Green
} else {
    New-Item -ItemType Directory -Force $target | Out-Null
    Say 'No earlier settings found, nothing to back up.' Green
}

# ---------------------------------------------------------------- 4. Copy settings
Step 'Installing the Photoshop-style settings, theme and autosave'
Copy-Item (Join-Path $ConfigSrc '*') $target -Recurse -Force

# Point the theme at this computer's GIMP folder.
$dataUrl = 'file:///' + ($dataDir.FullName -replace '\\', '/' -replace ' ', '%20')
Get-ChildItem (Join-Path $target 'themes\PhotoshopLike') -Filter '*.css' | ForEach-Object {
    $css = [IO.File]::ReadAllText($_.FullName).Replace('{{GIMP_DATA_URL}}', $dataUrl)
    [IO.File]::WriteAllText($_.FullName, $css, (New-Object Text.UTF8Encoding $false))
}

# The starting tool is also remembered per input device; make it Move there too.
$devicerc = Join-Path $target 'devicerc'
if (Test-Path $devicerc) {
    # The tool and its options type must match, so replace the whole entry.
    $t = [regex]::Replace([IO.File]::ReadAllText($devicerc),
        '\(tool-options "Gimp[A-Za-z]*Options"\s*\(tool "gimp-[a-z-]+-tool"\)\)',
        "(tool-options `"GimpMoveOptions`"`n        (tool `"gimp-move-tool`"))")
    [IO.File]::WriteAllText($devicerc, $t, (New-Object Text.UTF8Encoding $false))
}
Say 'Settings installed.' Green

# ---------------------------------------------------------------- 5. Auto update
Step 'Turning on automatic GIMP updates'
$updDir = Join-Path $env:LOCALAPPDATA 'GIMP-AutoUpdate'
New-Item -ItemType Directory -Force $updDir | Out-Null
Copy-Item (Join-Path $PSScriptRoot 'update-gimp.ps1') $updDir -Force

if ($NoAutoUpdate) {
    Say 'Skipped (-NoAutoUpdate).' Yellow
} elseif (Test-Path $winget) {
    Say 'Windows will ask for permission once. Click Yes.' Yellow
    $user = "$env:USERDOMAIN\$env:USERNAME"
    $reg  = Join-Path $PSScriptRoot 'register-update-task.ps1'
    try {
        $p = Start-Process powershell.exe -Verb RunAs -Wait -PassThru -ArgumentList @(
            '-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', "`"$reg`"",
            '-UserId', "`"$user`"", '-ScriptPath', "`"$updDir\update-gimp.ps1`"")
        if ($p.ExitCode -eq 0) { Say 'Automatic updates are on (checks daily, never while GIMP is open).' Green }
        else { Say 'Automatic updates could not be turned on. Everything else is set up.' Yellow }
    } catch {
        Say 'Permission was not given, so automatic updates are off. Run Install.bat again any time to turn them on.' Yellow
    }
} else {
    Say 'Windows Package Manager (winget) is missing, so automatic updates were skipped.' Yellow
}

# ---------------------------------------------------------------- Done
Write-Host ''
Write-Host '  All done. Open GIMP from the Start menu or desktop.' -ForegroundColor Green
Write-Host '  - Photoshop shortcuts, theme and panel layout are on.' -ForegroundColor Gray
Write-Host '  - Unsaved work is saved every 5 minutes to Documents\GIMP Autosave.' -ForegroundColor Gray
Write-Host '  - GIMP follows the Windows display language.' -ForegroundColor Gray
Write-Host '  To undo everything, double-click Uninstall.bat.' -ForegroundColor DarkGray
Write-Host ''
