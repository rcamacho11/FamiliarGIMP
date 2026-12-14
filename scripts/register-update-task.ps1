# Registers the "GIMP Auto Update" scheduled task. Run elevated (install.ps1 does this).
param(
    [Parameter(Mandatory)] [string] $UserId,
    [Parameter(Mandatory)] [string] $ScriptPath
)
$ErrorActionPreference = 'Stop'

$action    = New-ScheduledTaskAction -Execute 'powershell.exe' `
             -Argument "-NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File `"$ScriptPath`""
$trigger   = New-ScheduledTaskTrigger -Daily -At 12:00pm
$settings  = New-ScheduledTaskSettingsSet -StartWhenAvailable -AllowStartIfOnBatteries `
             -DontStopIfGoingOnBatteries -RunOnlyIfNetworkAvailable `
             -ExecutionTimeLimit (New-TimeSpan -Hours 1)
$principal = New-ScheduledTaskPrincipal -UserId $UserId -LogonType Interactive -RunLevel Highest

Register-ScheduledTask -TaskName 'GIMP Auto Update' `
    -Description 'Keeps GIMP up to date automatically (skips when GIMP is open). Installed by FamiliarGIMP.' `
    -Action $action -Trigger $trigger -Settings $settings -Principal $principal -Force | Out-Null
exit 0
