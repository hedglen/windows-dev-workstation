# Example PowerShell profile for a Windows-first workstation.
# Keep secrets in a separate local file such as $HOME\.secrets.ps1.

if (Test-Path "$HOME\.secrets.ps1") { . "$HOME\.secrets.ps1" }

$script:IsInteractiveTerminal = $false
try {
    $script:IsInteractiveTerminal = ($Host.Name -eq 'ConsoleHost' -or $Host.Name -eq 'Visual Studio Code Host') `
        -and -not [Console]::IsInputRedirected `
        -and -not [Console]::IsOutputRedirected
} catch {
    $script:IsInteractiveTerminal = $false
}

if ($script:IsInteractiveTerminal -and (Get-Command oh-my-posh -ErrorAction SilentlyContinue)) {
    oh-my-posh init pwsh --config "$HOME\workstation\dotfiles\oh-my-posh\hedglab.omp.json" | Invoke-Expression
}

if (Get-Command zoxide -ErrorAction SilentlyContinue) {
    Invoke-Expression (& { (zoxide init powershell | Out-String) })
}

function home { Set-Location $HOME }
function dots { Set-Location "$HOME\workstation\dotfiles" }
function tools { Set-Location "$HOME\workstation\tools" }

function drives {
    Get-Volume |
    Where-Object DriveLetter |
    Select-Object `
    @{n = 'Drive'; e = { "{0}:" -f $_.DriveLetter } },
    FileSystemLabel,
    FileSystem,
    @{n = 'SizeGB'; e = { [math]::Round($_.Size / 1GB, 1) } },
    @{n = 'FreeGB'; e = { [math]::Round($_.SizeRemaining / 1GB, 1) } } |
    Sort-Object Drive |
    Format-Table -AutoSize
}

function Get-Uptime {
    $os = Get-CimInstance Win32_OperatingSystem
    $span = (Get-Date) - $os.LastBootUpTime
    "{0}d {1}h {2}m" -f $span.Days, $span.Hours, $span.Minutes
}

function sysinfo {
    $os = Get-CimInstance Win32_OperatingSystem
    $cs = Get-CimInstance Win32_ComputerSystem
    $cpu = Get-CimInstance Win32_Processor | Select-Object -First 1
    [PSCustomObject]@{
        OS       = $os.Caption
        Uptime   = Get-Uptime
        RAM_GB   = [math]::Round($cs.TotalPhysicalMemory / 1GB, 1)
        CPU      = $cpu.Name
        User     = "$env:USERDOMAIN\$env:USERNAME"
        Hostname = $env:COMPUTERNAME
    } | Format-List
}

function reload { . $PROFILE; Write-Host "Profile reloaded." -ForegroundColor Green }

Set-Alias ll Get-ChildItem
Set-Alias la Get-ChildItem
Set-Alias open Invoke-Item
Set-Alias uptime Get-Uptime

if ($script:IsInteractiveTerminal -and (Get-Module -ListAvailable -Name PSReadLine)) {
    try {
        Set-PSReadLineOption -PredictionSource History
        Set-PSReadLineOption -Colors @{ InlinePrediction = "#64B5FF" }
    } catch {
        Write-Verbose "PSReadLine setup skipped: $_"
    }
}

if ($PSStyle) {
    $PSStyle.FileInfo.Directory = "`e[38;5;81m"
    $PSStyle.FileInfo.Executable = "`e[38;5;220m"
}
