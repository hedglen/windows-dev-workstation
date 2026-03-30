param(
    [switch]$Verbose
)

$ErrorActionPreference = "Stop"
$RepoRoot = Split-Path $PSScriptRoot -Parent
$errors = @()

function Step  { param([string]$Msg) Write-Host "`n>> $Msg" -ForegroundColor Cyan }
function OK    { param([string]$Msg) Write-Host "   OK  $Msg" -ForegroundColor Green }
function Warn  { param([string]$Msg) Write-Host "   !!  $Msg" -ForegroundColor Yellow }
function Fail  { param([string]$Msg) Write-Host "   XX  $Msg" -ForegroundColor Red }

Write-Host ""
Write-Host "============================================" -ForegroundColor Magenta
Write-Host "   windows-dev-workstation health check" -ForegroundColor Magenta
Write-Host "============================================" -ForegroundColor Magenta
Write-Host ""

Step "Validating repo layout"

$expected = @(
    "README.md",
    "docs",
    "config",
    "scripts"
)

foreach ($item in $expected) {
    $path = Join-Path $RepoRoot $item
    if (Test-Path $path) {
        OK "$item present"
    } else {
        Fail "$item missing"
        $errors += "Missing:$item"
    }
}

Step "Checking core commands"

foreach ($cmd in @("git", "winget", "pwsh")) {
    if (Get-Command $cmd -ErrorAction SilentlyContinue) {
        OK "$cmd found"
    } else {
        Warn "$cmd not found"
        $errors += "MissingCmd:$cmd"
    }
}

Step "Checking example config files"

$configChecks = @(
    "config\git\.gitconfig",
    "config\powershell\profile.ps1",
    "config\terminal\settings.json",
    "config\wezterm\wezterm.lua",
    "config\wsl\.zshrc",
    "config\winget\core.json"
)

foreach ($rel in $configChecks) {
    $full = Join-Path $RepoRoot $rel
    if (Test-Path $full) {
        OK $rel
    } else {
        Warn "$rel missing"
        $errors += "MissingConfig:$rel"
    }
}

Step "Checking scripts"

$scriptChecks = @(
    "scripts\bootstrap.ps1",
    "scripts\apply-tweaks.ps1",
    "scripts\health-check.ps1",
    "scripts\update.ps1"
)

foreach ($rel in $scriptChecks) {
    $full = Join-Path $RepoRoot $rel
    if (Test-Path $full) {
        OK $rel
    } else {
        Warn "$rel missing"
        $errors += "MissingScript:$rel"
    }
}

Step "Dry-run bootstrap"

try {
    Push-Location $PSScriptRoot
    if ($Verbose) {
        .\bootstrap.ps1 -CoreOnly -DryRun
    } else {
        .\bootstrap.ps1 -CoreOnly -DryRun | Out-Null
    }
    OK "bootstrap.ps1 -CoreOnly -DryRun completed"
} catch {
    Fail "bootstrap.ps1 dry-run failed: $_"
    $errors += "BootstrapDryRunFailed"
} finally {
    Pop-Location
}

Write-Host ""
if ($errors.Count -eq 0) {
    Write-Host "============================================" -ForegroundColor Green
    Write-Host "   Health check PASSED" -ForegroundColor Green
    Write-Host "============================================" -ForegroundColor Green
    exit 0
} else {
    Write-Host "============================================" -ForegroundColor Red
    Write-Host "   Health check completed with issues" -ForegroundColor Red
    Write-Host "   Details: $($errors -join ', ')" -ForegroundColor Red
    Write-Host "============================================" -ForegroundColor Red
    exit 1
}
