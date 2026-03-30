# Dotfiles and Sync

Dotfiles are where a setup stops being a one-time install and becomes a repeatable system. On Windows, this matters even more because configuration tends to get scattered across user profile folders, app-specific paths, and a mix of native and cross-platform tools.

The goal is simple:

- keep the important configuration in Git
- know where each live file belongs
- restore or relink configs without guesswork
- avoid turning the repo into a dump of machine-specific junk

## What Belongs In Dotfiles

Track files that are:

- edited by hand
- hard to reconstruct from memory
- central to the workstation experience
- worth carrying to a new machine

Good candidates from your current setup:

- PowerShell profile
- Git config
- Windows Terminal settings
- WezTerm config
- VS Code settings
- WSL shell files
- AutoHotkey scripts
- Windows tweak scripts
- app/package manifests

## What Does Not Belong In Dotfiles

Do not track:

- secrets
- caches
- generated state
- giant app data directories
- logs
- machine-specific noise that adds no value on another machine

Your current PowerShell profile already models this correctly by sourcing a local `$HOME\.secrets.ps1` file if it exists instead of committing secrets into Git.

## Recommended Repo Shape

The current public repo should present dotfiles as a set of clear config domains:

- `config/powershell/`
- `config/git/`
- `config/terminal/`
- `config/wezterm/`
- `config/wsl/`
- `config/winget/`

That structure is good because readers can understand the setup without reading the whole repo top to bottom.

## The Right Windows Dotfiles Philosophy

Windows dotfiles work best when you treat the machine like a mapped system, not an abstract Unix home directory.

That means documenting:

- the tracked file path in the repo
- the live path on disk
- whether the file is symlinked, copied, or manually synced
- what to do when the target app rewrites the file

Your existing installer already captures that model well.

## Symlink First, Copy If Needed

For Windows configs, the most practical approach is:

- try symlinks first
- fall back to copying if elevation or filesystem constraints get in the way

That is what your current installer does, and it is the right public stance. It gives advanced users proper linkage while keeping the setup usable for people who are not running with ideal permissions.

## Recommended Config Targets

These are the kinds of mappings worth showing publicly:

- PowerShell profile -> user PowerShell profile path
- Git config -> `%USERPROFILE%\.gitconfig`
- Windows Terminal settings -> Terminal `LocalState\settings.json`
- VS Code settings -> `%APPDATA%\Code\User\settings.json`
- WezTerm config -> `%USERPROFILE%\.wezterm.lua`
- WSL shell files -> `~/.zshrc` and `~/.p10k.zsh` inside WSL

## Keep Windows and WSL Explicit

One of the stronger parts of your current setup is that the Windows and WSL sides are connected, but not blurred together.

That should stay a core rule:

- Windows-side dotfiles live in the Windows repo
- WSL shell files are tracked there too
- the sync step into the live Linux home is documented explicitly

This is better than pretending the Windows and WSL environments are magically one thing.

## WSL Sync Model

Your existing WSL README already encodes a good public pattern:

- track `.zshrc`
- track `.p10k.zsh`
- document the live WSL paths
- provide explicit copy commands
- tell the user to restart the shell after syncing

That is exactly the level of detail the public guide should keep.

## Machine-Specific Overrides

Not every setting should be universal.

Use a simple rule:

- shared defaults go in Git
- personal secrets stay local
- machine-specific overrides should be isolated and documented

Examples:

- secrets in a local file
- hardware-specific fan or peripheral settings kept separate
- optional tool paths behind helper logic instead of hard failures

## Dotfiles Should Support The Bootstrap, Not Fight It

The install flow should always reflect this order:

1. install apps
2. create target directories as needed
3. link or copy configs
4. verify the live files exist

That keeps the setup comprehensible and recoverable.

## Backup and Migration Strategy

The public guidance should emphasize that dotfiles are only one layer of resilience.

Readers should also have:

- package manifests
- a rebuild runbook
- a health-check script
- backup awareness for data that is not configuration

Dotfiles are not a backup of the whole machine. They are a backup of the machine's logic.

## What Makes A Dotfiles Repo Good

A good dotfiles repo is:

- selective
- documented
- easy to reapply
- explicit about live paths
- honest about which parts are Windows-specific

A bad one is:

- a giant home-directory export
- full of stale configs
- tied to one username with no explanation
- impossible to understand without reading the install script line by line

## Public Repo Recommendation

For launch, ship a minimal but real example set:

- `config/powershell/profile.ps1`
- `config/git/.gitconfig`
- `config/terminal/settings.json`
- `config/wezterm/wezterm.lua`
- `config/wsl/.zshrc`
- `config/wsl/.p10k.zsh`
- `config/winget/packages.json`

Then add a short mapping table in the README or this doc showing each tracked file and its live target.
