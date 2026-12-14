# Updates GIMP silently via winget, but never while GIMP is open.
$log = Join-Path $PSScriptRoot 'update-log.txt'
function Write-Log($m){ "$(Get-Date -Format 'yyyy-MM-dd HH:mm')  $m" | Out-File $log -Append -Encoding utf8 }
if (Get-Process -Name 'gimp*' -ErrorAction SilentlyContinue) { Write-Log 'GIMP is open - skipped, will try again next time.'; exit 0 }
$winget = Join-Path $env:LOCALAPPDATA 'Microsoft\WindowsApps\winget.exe'
if (-not (Test-Path $winget)) { Write-Log 'winget not found.'; exit 1 }
$out = & $winget upgrade --id GIMP.GIMP --exact --silent --accept-package-agreements --accept-source-agreements --disable-interactivity 2>&1 | Out-String
Write-Log ("winget exit {0}: {1}" -f $LASTEXITCODE, (($out -split "`n" | Where-Object { $_ -match '\w' -and $_ -notmatch '^[\s\-\\|/]+$' } | Select-Object -Last 3) -join ' / '))
# keep the log small
if ((Get-Item $log).Length -gt 200KB) { Get-Content $log -Tail 200 | Set-Content $log -Encoding utf8 }