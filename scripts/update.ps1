param(
    [switch]$SkipApps,
    [switch]$SkipConfigs,
    [switch]$DryRun
)

$ErrorActionPreference = "Stop"
$RepoRoot = Split-Path $PSScriptRoot -Parent

function Write-Step { param([string]$Msg) Write-Host "`n>> $Msg" -ForegroundColor Cyan }
function Write-OK   { param([string]$Msg) Write-Host "   OK  $Msg" -ForegroundColor Green }
function Write-Skip { param([string]$Msg) Write-Host "   --  $Msg" -ForegroundColor DarkGray }
function Write-Warn { param([string]$Msg) Write-Host "   !!  $Msg" -ForegroundColor Yellow }

Write-Host ""
Write-Host "============================================" -ForegroundColor Magenta
Write-Host "   windows-dev-workstation updater" -ForegroundColor Magenta
Write-Host "============================================" -ForegroundColor Magenta
if ($DryRun) { Write-Host "   DRY RUN -- no changes will be made" -ForegroundColor Yellow }
Write-Host ""

Write-Step "Checking repo state"
Push-Location $RepoRoot
try {
    $gitDir = Join-Path $RepoRoot ".git"
    if (Test-Path $gitDir) {
        $dirty = git status --porcelain
        if ($dirty) {
            Write-Warn "Uncommitted changes detected -- skipping git pull"
        } elseif ($DryRun) {
            Write-Skip "Would run: git pull"
        } else {
            git pull
            Write-OK "Repo updated"
        }
    } else {
        Write-Skip "No git repo detected at project root"
    }
} finally {
    Pop-Location
}

if (-not $SkipConfigs) {
    Write-Step "Refreshing configs"
    if ($DryRun) {
        Write-Skip "Would run: .\\bootstrap.ps1 -SkipApps"
    } else {
        & (Join-Path $PSScriptRoot "bootstrap.ps1") -SkipApps
        Write-OK "Config refresh completed"
    }
}

if (-not $SkipApps) {
    Write-Step "Upgrading core packages"
    $manifest = Join-Path $RepoRoot "config\winget\core.json"
    if (-not (Test-Path $manifest)) {
        Write-Warn "WinGet core manifest not found"
    } else {
        $packages = (Get-Content $manifest | ConvertFrom-Json).Sources.Packages.PackageIdentifier
        foreach ($id in $packages) {
            if ($DryRun) {
                Write-Skip "Would upgrade: $id"
            } else {
                $result = winget upgrade --id $id --accept-package-agreements --accept-source-agreements 2>&1
                if ($result -match 'No applicable upgrade') {
                    Write-Skip "$id (up to date)"
                } else {
                    Write-OK "$id"
                }
            }
        }
    }
}

Write-Host ""
Write-Host "============================================" -ForegroundColor Magenta
Write-Host "   Update complete" -ForegroundColor Magenta
Write-Host "============================================" -ForegroundColor Magenta
