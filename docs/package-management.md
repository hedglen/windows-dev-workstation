# Package Management

Package management is the foundation of the whole setup. If installs are messy, everything after that becomes harder to rebuild, audit, or maintain.

## Default Stance

- Use `winget` as the primary package manager.
- Use `Scoop` only when it is clearly the better fit for a specific tool.
- Keep the baseline reproducible enough that a new machine can be stood up from a manifest.
- Do not mix installers, portable zips, and package managers randomly.

## Why WinGet Is The Baseline

For a modern Windows-first workstation, `winget` is the best default because:

- it is the package manager Microsoft ships and documents
- it covers the mainstream Windows app ecosystem well
- it supports machine bootstrap cleanly through import/configuration workflows
- it maps well to how normal Windows users actually install software

For this setup, that matters more than ideological purity. The goal is not to prove that Windows can mimic Linux package management. The goal is to rebuild a real machine with minimal friction.

Microsoft docs:

- Windows Package Manager overview: https://learn.microsoft.com/en-us/windows/package-manager/winget/

## The Practical Split: WinGet First, Scoop Selectively

### Use WinGet For

Use `winget` for:

- developer tooling with stable manifests
- mainstream desktop apps
- utilities that ship good installers
- first-pass machine bootstrap

This matches the existing stack already in your dotfiles installer:

- Git
- PowerShell
- VS Code
- GitHub CLI
- AutoHotkey
- ripgrep, fzf, fd, bat, jq, delta, fastfetch
- Windows Terminal and WezTerm
- PowerToys
- ShareX
- Everything
- Obsidian
- EarTrumpet
- Steam
- HWiNFO, Afterburner, FanControl

### Use Scoop When It Actually Helps

Use `Scoop` only when it gives one of these wins:

- cleaner portable installs
- better control over developer CLI tools
- easier side-by-side versions
- less installer noise for tools that are awkward in WinGet

If a tool installs cleanly with `winget` and behaves normally, prefer `winget`. Avoid adding Scoop just because it feels more "dev-like."

## Recommended Baseline

The most defensible default for this repo is:

1. `winget` provides the main machine baseline.
2. optional `Scoop` comes later for niche CLI or portable needs.
3. truly portable tools live in a clearly documented `tools/` directory, not scattered around the machine.

That gives you three clean buckets:

- `winget` for mainstream installed software
- `Scoop` for selected dev/portable packages
- `tools/` for manual portable utilities that should not pretend to be package-managed

## What Your Current Setup Already Does Right

Your existing installer and manifest establish a strong public example:

- one-command bootstrap through `install.ps1`
- a WinGet manifest with a broad but coherent machine baseline
- installation of core dev tools, shell tools, desktop apps, utilities, and gaming-related apps
- config linking after installs, not before

That sequence is correct. Keep it in the public guide.

## Bootstrap Order

The install order should stay explicit:

1. verify `winget`
2. install Git if it is missing
3. clone the repo
4. import apps through `winget`
5. apply Windows tweaks only after the machine baseline exists
6. link configs and shell/editor settings
7. install optional extras

This is better than "run one mystery script and hope."

## Example Baseline Commands

### Verify WinGet

```powershell
winget --version
```

### Install Git First

```powershell
winget install -e --id Git.Git --accept-package-agreements --accept-source-agreements
```

### Import A Baseline Package Set

```powershell
winget import -i .\config\winget\packages.json --accept-package-agreements --accept-source-agreements --ignore-versions
```

## Package Categories That Matter

Organize the public manifest by role, not just by install order:

- core development tools
- shell and terminal tooling
- file and search utilities
- productivity tools
- media and capture tools
- system monitoring and maintenance
- gaming launchers and hardware utilities

That makes the repo readable even for people who are not going to run the whole setup.

## Good Defaults From Your Current Stack

The existing package list suggests a strong opinionated baseline:

- `Git.Git`
- `Microsoft.PowerShell`
- `Microsoft.WindowsTerminal`
- `wez.wezterm`
- `GitHub.cli`
- `BurntSushi.ripgrep.MSVC`
- `sharkdp.fd`
- `junegunn.fzf`
- `sharkdp.bat`
- `ajeetdsouza.zoxide`
- `JanDeDobbeleer.OhMyPosh`
- `jqlang.jq`
- `dandavison.delta`
- `Microsoft.PowerToys`
- `voidtools.Everything`
- `ShareX.ShareX`
- `Obsidian.Obsidian`
- `REALiX.HWiNFO`
- `Guru3D.Afterburner`
- `Rem0o.FanControl`
- `Valve.Steam`

This is exactly the kind of list that should power the repo: practical, lived-in, and clearly useful.

## What To Avoid

- using `winget`, `Scoop`, manual installers, and Store apps without documenting why
- silently pinning old versions without a reason
- treating every installed app as part of the core baseline
- turning the manifest into a dumping ground for every app you like

## Public Repo Recommendation

Ship two layers:

### Layer 1: Core Baseline

The safe default most readers should install:

- Git
- PowerShell
- Windows Terminal
- VS Code
- GitHub CLI
- ripgrep, fd, fzf, bat, jq
- zoxide
- Oh My Posh
- PowerToys
- Everything
- ShareX

### Layer 2: Personal Extensions

Optional categories:

- media
- creator tools
- privacy tools
- hardware utilities
- gaming tools

That keeps the public guide opinionated without making it too personal too early.

## Next Files To Add

- `config/winget/packages.json`
- optional `config/winget/core.json`
- optional `config/winget/gaming.json`
- a short note on when to add Scoop and when not to
