param(
    [switch]$WhatIf
)

if (-not ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole(
    [Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Write-Host "Run this script as Administrator." -ForegroundColor Red
    exit 1
}

function Set-Reg {
    param($Path, $Name, $Value, $Type = 'DWord')
    if ($WhatIf) {
        Write-Host "  [WHATIF] $Path\$Name = $Value" -ForegroundColor DarkGray
        return
    }
    if (-not (Test-Path $Path)) { New-Item -Path $Path -Force | Out-Null }
    Set-ItemProperty -Path $Path -Name $Name -Value $Value -Type $Type -Force
}

function Disable-Svc {
    param($Name, $Label)
    $svc = Get-Service -Name $Name -ErrorAction SilentlyContinue
    if (-not $svc) {
        Write-Host "  skip $Label (not found)" -ForegroundColor DarkGray
        return
    }
    if ($WhatIf) {
        Write-Host "  [WHATIF] Disable service: $Label" -ForegroundColor DarkGray
        return
    }
    Stop-Service -Name $Name -Force -ErrorAction SilentlyContinue
    Set-Service -Name $Name -StartupType Disabled -ErrorAction SilentlyContinue
    Write-Host "  OK $Label disabled" -ForegroundColor Green
}

function Write-Section { param($Title) Write-Host "`n[ $Title ]" -ForegroundColor Cyan }
function Write-OK { param($Msg) Write-Host "  OK $Msg" -ForegroundColor Green }

if ($WhatIf) {
    Write-Host "`n  DRY RUN -- no changes will be made`n" -ForegroundColor Yellow
}

Write-Section "Power"

$hp = Get-CimInstance -Namespace root\cimv2\power -ClassName Win32_PowerPlan |
      Where-Object { $_.ElementName -eq 'High performance' }
if ($hp) {
    $guid = $hp.InstanceID -replace '.*\{([^}]+)\}.*', '$1'
    if (-not $WhatIf) { powercfg /setactive $guid }
    Write-OK "High Performance power plan activated"
}

Set-Reg 'HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager\Power' 'HiberbootEnabled' 0
Write-OK "Fast startup disabled"

Write-Section "Privacy"

Set-Reg 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\DataCollection' 'AllowTelemetry' 0
Set-Reg 'HKCU:\Software\Microsoft\Windows\CurrentVersion\AdvertisingInfo' 'Enabled' 0
Set-Reg 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Privacy' 'TailoredExperiencesWithDiagnosticDataEnabled' 0
Set-Reg 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\System' 'EnableActivityFeed' 0
Set-Reg 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\System' 'PublishUserActivities' 0
Set-Reg 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\System' 'UploadUserActivities' 0
Disable-Svc 'DiagTrack' 'Connected User Experiences & Telemetry'
Disable-Svc 'dmwappushservice' 'WAP Push Message Routing'
Write-OK "Privacy defaults applied"

Write-Section "Game DVR"

Set-Reg 'HKCU:\Software\Microsoft\Windows\CurrentVersion\GameDVR' 'AppCaptureEnabled' 0
Set-Reg 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\GameDVR' 'AllowGameDVR' 0
Set-Reg 'HKCU:\System\GameConfigStore' 'GameDVR_Enabled' 0
Write-OK "Game DVR disabled"

Write-Section "Explorer"

$explorerAdv = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced'
$explorerKey = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer'
Set-Reg $explorerAdv 'HideFileExt' 0
Set-Reg $explorerAdv 'Hidden' 1
Set-Reg $explorerAdv 'LaunchTo' 1
Set-Reg $explorerKey 'ShowRecent' 0
Set-Reg $explorerKey 'ShowFrequent' 0
Write-OK "Explorer defaults applied"

Write-Section "Start / Search"

$search = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Search'
$cdm = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager'
$feeds = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\Windows Feeds'

Set-Reg $search 'BingSearchEnabled' 0
Set-Reg $search 'CortanaConsent' 0
Set-Reg $feeds 'EnableFeeds' 0
Set-Reg $cdm 'ContentDeliveryAllowed' 0
Set-Reg $cdm 'PreInstalledAppsEnabled' 0
Set-Reg $cdm 'SilentInstalledAppsEnabled' 0
Set-Reg $cdm 'SystemPaneSuggestionsEnabled' 0
Write-OK "Search and shell clutter reduced"

Write-Section "Low-value services"

Disable-Svc 'MapsBroker' 'Downloaded Maps Manager'
Disable-Svc 'RetailDemo' 'Retail Demo Service'

if (-not $WhatIf) {
    Write-Section "Applying"
    Stop-Process -Name explorer -Force -ErrorAction SilentlyContinue
    Start-Sleep -Milliseconds 800
    Start-Process explorer
    Write-OK "Explorer restarted"
}

Write-Host ""
Write-Host "  Safe tweaks applied." -ForegroundColor Magenta
Write-Host "  Review docs/safe-tweaks.md for rationale and rollback expectations." -ForegroundColor Yellow
Write-Host ""
