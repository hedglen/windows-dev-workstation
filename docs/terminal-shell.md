# Terminal and Shell

The terminal is where a Windows workstation either starts to feel sharp or stays clumsy forever. The goal here is not maximal customization. It is to build a shell experience that is clean, fast, legible, and useful every day.

## Default Stance

- Use `PowerShell 7` as the daily shell.
- Keep `Windows PowerShell 5.1` installed for compatibility.
- Use `Windows Terminal` as the default recommendation.
- Use `WezTerm` as the advanced terminal when you want more control and better workflow orchestration.
- Use `WSL 2` selectively for Linux-native tasks, not as an excuse to avoid learning native Windows workflows.

## Why PowerShell 7

For a Windows-first machine, PowerShell 7 is the best primary shell because:

- it is cross-platform without abandoning Windows-native tooling
- it can handle Windows administration, filesystem work, and process inspection cleanly
- it interoperates well with native executables
- it gives you one shell story across Terminal, WezTerm, and editor terminals

Official docs:

- Install PowerShell on Windows: https://learn.microsoft.com/en-us/powershell/scripting/install/install-powershell?view=powershell-7.6

## Keep Windows PowerShell 5.1

Do not remove Windows PowerShell just because PowerShell 7 is better.

Keep 5.1 around for:

- older modules
- legacy scripts
- compatibility edge cases

The right public stance is:

- `PowerShell 7 for daily work`
- `Windows PowerShell when old Windows tooling demands it`

## Windows Terminal: The Mainstream Default

Windows Terminal is still the best general recommendation because it is:

- native
- actively maintained
- easy to install with `winget`
- good enough for most people without a huge learning curve

Official docs:

- Windows Terminal docs: https://learn.microsoft.com/en-us/windows/terminal/

## A Sensible Windows Terminal Baseline

Your current config is a strong public model:

- PowerShell 7 as the default profile
- Windows PowerShell retained as a visible fallback
- hidden legacy profiles that do not need UI clutter
- consistent Nerd Font usage
- a clean dark color scheme
- custom keybindings for tabs and splits
- no acrylic gimmicks
- hidden scrollbar

That is the right tone for this repo. It feels tuned, but not theatrical.

## Recommended Windows Terminal Defaults

- default profile: `PowerShell`
- font: a Nerd Font you actually use consistently
- font size: readable by default, not "tiny because hacker aesthetic"
- copy/paste shortcuts that behave normally
- split-pane shortcuts that are easy to remember
- hidden unused profiles
- one primary scheme, with one or two alternates at most

## Prompt and Shell Behavior

Your existing PowerShell profile points to a good public pattern:

- `oh-my-posh` for a clean prompt
- `zoxide` for better navigation
- `PSReadLine` history predictions for faster command recall
- small helper functions that solve real daily problems

This is better than shipping a giant alias graveyard.

## What A Good PowerShell Profile Should Include

- a readable prompt
- a few navigation helpers
- process/system inspection helpers
- startup/task inspection commands
- a `reload` function
- a few project shortcuts that reflect actual workflows

## What It Should Not Include

- dozens of novelty aliases
- loud startup art that slows every shell launch
- fragile dependencies with no fallback behavior
- secrets committed into the profile

## Example Philosophy For Helpers

Helpers should earn their place. Good examples from your current setup:

- `drives`
- `uptime`
- `sysinfo`
- `users`
- `admins`
- `startup-list`
- `startup-find`
- `tasks-user`
- `pkillf`
- `reload`
- `save-dots`
- `sync-dots`

These are real workstation commands, not decorative shell sugar.

## WezTerm: The Advanced Layer

WezTerm is not required, but it becomes valuable when you want the terminal to act more like a command center than a tabbed shell window.

In your current config, WezTerm is doing exactly the kind of thing worth documenting publicly:

- structured startup behavior
- tab layouts for different workflows
- helper dashboards
- WSL-aware tabs
- Git-aware panes
- coding-focused panes tied to the workspace

That is a strong differentiator because most Windows setup guides stop at "install Windows Terminal."

## When To Recommend WezTerm

Recommend WezTerm when the reader wants:

- richer terminal automation
- better startup layouts
- workspace-aware tabs
- more opinionated keyboard-driven workflows

Do not recommend it as mandatory for everyone.

## WSL: Use It On Purpose

WSL is useful, but it should not dominate the whole setup.

Use WSL for:

- Linux-native CLI tooling
- shell environments you want to keep Linux-like
- package ecosystems that are cleaner on Linux
- local workflows that benefit from `gh`, `uv`, `zsh`, `tmux`, `fzf`, `ripgrep`, and similar tools in a Linux environment

Do not use WSL for:

- basic Windows file management
- native Windows tooling you already use well in PowerShell
- pretending Windows itself does not exist

Official docs:

- WSL install docs: https://learn.microsoft.com/en-us/windows/wsl/install

## Your Current WSL Model Is Public-Guide Worthy

Your WSL shell setup already encodes a strong pattern:

- `oh-my-zsh`
- `powerlevel10k`
- `zoxide`
- a browser bridge through `wslview`
- explicit sync between tracked dotfiles and live WSL files
- workstation path helpers from Linux into the Windows-side workspace

That is the right public message:

- keep the config tracked
- keep the live shell synced
- make the Windows/WSL boundary explicit

## Recommended WSL Setup Notes

- install `wslu` so browser-based auth flows from WSL behave correctly
- make `wslview` the browser bridge when available
- track `.zshrc` and prompt config in dotfiles
- document the exact copy/sync commands
- prefer WSL for larger CLI workflows when Windows terminal behavior gets messy

## GitHub CLI In WSL

If you want to use `gh auth login` from WSL, install `wslu` first so the browser handoff works cleanly. Your current docs already capture the right guidance.

That belongs in the public repo because it solves a real paper cut instead of repeating generic CLI advice.

## Recommended Reader Path

For most readers, the setup path should be:

1. install PowerShell 7
2. install Windows Terminal
3. apply a clean prompt, font, and keybindings
4. add useful helpers
5. optionally adopt WezTerm
6. optionally add WSL shell integration

That ordering keeps the base setup solid even if the reader never touches WezTerm or WSL.

## Public Repo Recommendation

Ship examples for:

- `config/powershell/profile.ps1`
- `config/terminal/settings.json`
- `config/wezterm/wezterm.lua`
- `config/wsl/.zshrc`
- `config/wsl/.p10k.zsh`

Then explain which one is the default path and which ones are advanced layers.
