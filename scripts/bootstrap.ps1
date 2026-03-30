param(
    [switch]$CoreOnly,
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

function Ensure-Dir {
    param([string]$Path)
    if (Test-Path $Path) { return }
    if ($DryRun) {
        Write-Skip "Would create directory: $Path"
        return
    }
    New-Item -ItemType Directory -Path $Path -Force | Out-Null
}

function Sync-Config {
    param(
        [string]$Source,
        [string]$Destination,
        [string]$Description
    )

    $src = Join-Path $RepoRoot $Source
    $dst = $Destination

    if (-not (Test-Path $src)) {
        Write-Warn "$Description: source not found ($src)"
        return
    }

    if ($DryRun) {
        Write-Skip "$Description: would link $src -> $dst"
        return
    }

    $dstDir = Split-Path $dst -Parent
    if ($dstDir) { Ensure-Dir $dstDir }

    $existing = Get-Item $dst -Force -ErrorAction SilentlyContinue
    if ($existing) {
        if ($existing.LinkType -eq 'SymbolicLink' -and $existing.Target -eq $src) {
            Write-Skip "$Description already linked"
            return
        }

        if ($existing.LinkType -eq 'SymbolicLink') {
            Remove-Item $dst -Force
        } else {
            Copy-Item $dst "$dst.backup" -Force
            Remove-Item $dst -Force
            Write-Skip "$Description: backed up existing file to $dst.backup"
        }
    }

    try {
        New-Item -ItemType SymbolicLink -Path $dst -Target $src -Force | Out-Null
        Write-OK "$Description (symlinked)"
    } catch {
        Copy-Item $src $dst -Force
        Write-Warn "$Description (copied; symlink failed)"
    }
}

Write-Host ""
Write-Host "============================================" -ForegroundColor Magenta
Write-Host "   windows-dev-workstation bootstrap" -ForegroundColor Magenta
Write-Host "============================================" -ForegroundColor Magenta
if ($DryRun) { Write-Host "   DRY RUN -- no changes will be made" -ForegroundColor Yellow }
Write-Host ""

Write-Step "Checking prerequisites"

foreach ($cmd in @("git", "winget")) {
    if (Get-Command $cmd -ErrorAction SilentlyContinue) {
        Write-OK "$cmd found"
    } else {
        Write-Warn "$cmd not found"
    }
}

$workspaceRoot = Join-Path $HOME "workstation"
$expectedDirs = @(
    $workspaceRoot,
    (Join-Path $workspaceRoot "dotfiles"),
    (Join-Path $workspaceRoot "tools"),
    (Join-Path $workspaceRoot "projects")
)

Write-Step "Ensuring workspace directories"
foreach ($dir in $expectedDirs) {
    Ensure-Dir $dir
    if (Test-Path $dir) { Write-OK $dir }
}

if (-not $SkipApps) {
    Write-Step "Installing packages via winget"
    $manifest = if ($CoreOnly) {
        Join-Path $RepoRoot "config\winget\core.json"
    } else {
        Join-Path $RepoRoot "config\winget\packages.json"
    }

    if (-not (Test-Path $manifest)) {
        Write-Warn "WinGet manifest not found: $manifest"
    } elseif ($DryRun) {
        Write-Skip "Would run: winget import -i $manifest"
    } else {
        try {
            winget import -i $manifest --accept-package-agreements --accept-source-agreements --ignore-versions
            Write-OK "Packages imported"
        } catch {
            Write-Warn "winget import completed with errors: $_"
        }
    }
}

if (-not $SkipConfigs) {
    Write-Step "Linking example configs"

    $targets = @(
        @{
            src  = "config\powershell\profile.ps1"
            dst  = $PROFILE.CurrentUserCurrentHost
            desc = "PowerShell profile"
        },
        @{
            src  = "config\git\.gitconfig"
            dst  = "$HOME\.gitconfig"
            desc = "Git config"
        },
        @{
            src  = "config\terminal\settings.json"
            dst  = "$HOME\AppData\Local\Packages\Microsoft.WindowsTerminal_8wekyb3d8bbwe\LocalState\settings.json"
            desc = "Windows Terminal settings"
        },
        @{
            src  = "config\wezterm\wezterm.lua"
            dst  = "$HOME\.wezterm.lua"
            desc = "WezTerm config"
        }
    )

    foreach ($target in $targets) {
        Sync-Config -Source $target.src -Destination $target.dst -Description $target.desc
    }
}

Write-Host ""
Write-Host "============================================" -ForegroundColor Magenta
Write-Host "   Bootstrap complete" -ForegroundColor Magenta
Write-Host "============================================" -ForegroundColor Magenta
