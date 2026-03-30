# Windows Dev Workstation

Build a clean, fast, developer-grade Windows machine without guesswork.

An opinionated guide to building a fast, clean, low-friction Windows setup for developers, power users, and PC gamers.

This is not an "awesome list" of random software. It is a curated system design for people who want Windows to feel intentional: reproducible installs, sane defaults, clean terminals, useful automation, less telemetry, better performance, and a gaming setup that respects stability.

This guide is meant to be the public-facing distillation of a real workstation: package-managed apps, a one-command bootstrap, PowerShell and terminal configs, WSL shell files, maintenance scripts, and a mixed work-plus-gaming machine that has already been lived in.

## Why This Exists

The current Windows setup landscape is fragmented:

- giant app lists help you discover software, but they do not tell you what to choose or why
- debloat and tweak tools are useful, but they rarely explain tradeoffs, rollback strategy, or long-term maintenance
- Microsoft documentation covers WinGet, PowerShell, Windows Terminal, and WSL individually, but not as one coherent workstation design
- many popular Windows setup guides are either outdated, Linux-on-Windows-first, or weak on privacy, maintenance, and gaming

This repo is the missing middle: a current, opinionated, maintained guide for people who actually live on Windows.

## Who This Is For

- developers who want a clean Windows-first setup
- power users who care about automation, maintenance, and reproducibility
- gamers who also use the same machine for serious work
- people who want explicit recommendations instead of endless option paralysis

## Who This Is Not For

- people looking for a one-click "make Windows perfect" script
- enterprise-managed machines where Group Policy controls everything
- minimalists who only want app recommendations and nothing else

## Principles

- `Windows-first, not Windows-apologist.` Use the platform well instead of pretending it is Linux.
- `Opinionated over exhaustive.` Better a strong default than a bloated catalog.
- `Reproducible where possible.` Prefer package manifests, dotfiles, scripts, and documented rollback paths.
- `No snake oil.` Every tweak should have a reason, a downside, and a way back.
- `Gaming counts.` Low-latency, stable, clean gaming setup matters just as much as shells and editors.

## Recommended Stack

These are the defaults this guide is built around:

- `Package management:` WinGet first, Scoop where it is clearly better
- `Shell:` PowerShell 7, with Windows PowerShell 5.1 kept for compatibility
- `Terminal:` Windows Terminal as the mainstream default, WezTerm as the advanced alternative
- `Linux tooling:` WSL 2 when Linux-native tools actually improve the workflow
- `Editor:` VS Code or your editor of choice, managed as part of the setup
- `Dotfiles:` Git-backed config with documented symlinks or copy targets
- `Maintenance:` health checks, safe updates, and documented rebuild flow
- `Tweaks:` privacy, Explorer, taskbar, startup, services, power, and update hygiene
- `Gaming:` GPU driver sanity, overlays, launchers, anti-bloat, frame-time stability, and rollback discipline

## Start Here

1. Read [docs/landscape.md](docs/landscape.md) for the positioning and competitive gap.
2. Read [docs/getting-started.md](docs/getting-started.md) for the intended reader journey.
3. If you want the quickest path, start with the package manifests:
   - [Core WinGet baseline](config/winget/core.json)
   - [Extended package set](config/winget/packages.json)
   - [Gaming package layer](config/winget/gaming.json)
4. Follow the docs in order, or jump straight to the part you care about.

## Quick Pitch

- a Windows-first setup, not a Linux cosplay build
- an opinionated guide, not a giant app catalog
- real config examples, not abstract advice
- privacy and performance tweaks with rollback discipline
- a serious gaming layer that does not devolve into placebo optimization

## Guide Map

- [Getting Started](docs/getting-started.md)
- [Philosophy](docs/philosophy.md)
- [Package Management](docs/package-management.md)
- [Terminal and Shell](docs/terminal-shell.md)
- [Dotfiles and Sync](docs/dotfiles.md)
- [Privacy and Security](docs/privacy-security.md)
- [Performance Tuning](docs/performance.md)
- [Windows Gaming](docs/gaming.md)
- [Maintenance and Recovery](docs/maintenance.md)
- [Safe Tweaks Checklist](docs/safe-tweaks.md)
- [Post-Windows-Update Checklist](docs/post-update-checklist.md)
- [Troubleshooting](docs/troubleshooting.md)

## Repo Structure

```text
windows-dev-workstation/
├── README.md
├── docs/
│   ├── landscape.md
│   ├── getting-started.md
│   ├── philosophy.md
│   ├── package-management.md
│   ├── terminal-shell.md
│   ├── dotfiles.md
│   ├── privacy-security.md
│   ├── performance.md
│   ├── gaming.md
│   ├── maintenance.md
│   ├── safe-tweaks.md
│   ├── post-update-checklist.md
│   └── troubleshooting.md
├── config/
│   ├── git/
│   ├── powershell/
│   ├── terminal/
│   ├── wsl/
│   ├── wezterm/
│   └── winget/
├── scripts/
│   ├── bootstrap.ps1
│   ├── apply-tweaks.ps1
│   ├── health-check.ps1
│   └── update.ps1
└── assets/
```

## What Makes This Different

- It makes actual choices.
- It treats package management, shell setup, privacy, performance, and gaming as one system.
- It documents tradeoffs instead of hand-waving them away.
- It is designed to evolve from guide-first into setup-as-code.

## Launch Notes

This repo is ready to publish as an initial public release.

What is already here:

- a clear positioning angle
- a complete first-pass documentation structure
- public-safe WinGet manifests
- example PowerShell, Git, Terminal, WezTerm, and WSL configs
- bootstrap, tweak, update, and health-check scripts

What still needs depth over time:

- more real config examples copied over from the live setup
- a fuller troubleshooting section
- more detailed gaming and modding appendices
- optional Scoop coverage for tools where it genuinely helps

## Early Roadmap

- fill out each guide section with your real stack and rationale
- publish a WinGet baseline manifest and optional Scoop layer
- add example PowerShell, Terminal, Git, WezTerm, and WSL shell configs
- add a clearly labeled "safe tweaks" list versus "advanced tweaks" list
- add a workstation health-check script and maintenance checklist
- add a gaming appendix for GPU settings, overlays, launchers, mods, and rollback checks

## Contributing

Contributions are welcome, but this repo is intentionally opinionated. Better alternatives should come with reasoning, not just more options. See [CONTRIBUTING.md](CONTRIBUTING.md).

## License

MIT. See [LICENSE](LICENSE).

## Status

Initial public release candidate. The repo has enough structure, examples, and scripts to launch and improve in public.
