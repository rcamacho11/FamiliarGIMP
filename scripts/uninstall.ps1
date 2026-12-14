# FamiliarGIMP uninstaller
# Puts back the GIMP settings from before FamiliarGIMP was installed and
# turns off automatic updates. GIMP itself and your autosave copies are kept.

$ErrorActionPreference = 'Stop'
function Say($text, $color = 'Gray') { Write-Host $text -ForegroundColor $color }

Write-Host ''
Write-Host '  FamiliarGIMP uninstall' -ForegroundColor White
Write-Host ''

while (Get-Process -Name 'gimp*' -ErrorAction SilentlyContinue) {
    Say 'GIMP is open. Save your work, close GIMP, then press Enter here.' Yellow
    [void](Read-Host)
}

$gimpRoot = Join-Path $env:APPDATA 'GIMP'
$stamp = Get-Date -Format 'yyyy-MM-dd_HH-mm-ss'

# Restore the oldest backup made by the installer for each GIMP version,
# which holds the settings from before FamiliarGIMP was first installed.
$backups = Get-ChildItem $gimpRoot -Directory -ErrorAction SilentlyContinue |
           Where-Object { $_.Name -match '^(3\.\d+)-backup-\d{4}-\d{2}-\d{2}_\d{2}-\d{2}-\d{2}$' } |
           Sort-Object Name
$done = @{}
foreach ($b in $backups) {
    $series = $b.Name.Split('-')[0]
    if ($done[$series]) { continue }
    $done[$series] = $true
    $current = Join-Path $gimpRoot $series
    if (Test-Path $current) { Rename-Item $current "$series-FamiliarGIMP-removed-$stamp" }
    Copy-Item $b.FullName $current -Recurse
    Say "Restored your GIMP $series settings from $($b.Name)" Green
}

if (-not $done.Count) {
    # No backup: GIMP had never been opened before install. Move the settings aside
    # so GIMP starts fresh with its defaults.
    Get-ChildItem $gimpRoot -Directory -ErrorAction SilentlyContinue |
        Where-Object { $_.Name -match '^3\.\d+$' -and (Test-Path (Join-Path $_.FullName 'themes\PhotoshopLike')) } |
        ForEach-Object {
            Rename-Item $_.FullName "$($_.Name)-FamiliarGIMP-removed-$stamp"
            Say "GIMP $($_.Name) will start with its own default settings." Green
        }
}

# Turn off automatic updates.
if (Get-ScheduledTask -TaskName 'GIMP Auto Update' -ErrorAction SilentlyContinue) {
    Say 'Windows will ask for permission to remove the automatic update task. Click Yes.' Yellow
    try {
        Start-Process powershell.exe -Verb RunAs -Wait -ArgumentList @(
            '-NoProfile', '-Command',
            "Unregister-ScheduledTask -TaskName 'GIMP Auto Update' -Confirm:`$false") | Out-Null
        Say 'Automatic updates are off.' Green
    } catch {
        Say 'Permission was not given, so automatic updates are still on.' Yellow
    }
}
$updDir = Join-Path $env:LOCALAPPDATA 'GIMP-AutoUpdate'
if (Test-Path $updDir) { Remove-Item $updDir -Recurse -Force }

Write-Host ''
Say 'Done. Your autosave copies are still in Documents\GIMP Autosave if you want them.' Gray
Write-Host ''
