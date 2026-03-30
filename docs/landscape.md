# Landscape and Gap

This repo exists because the current Windows setup landscape is useful but incomplete.

## What Already Exists

### 1. General Windows software lists

The classic example is `awesome-windows`: broad discovery, lots of software categories, weak guidance on how to turn Windows into a coherent workstation.

What these repos do well:

- help people discover tools
- prove long-running demand for Windows curation on GitHub

What they usually miss:

- setup order
- package manager strategy
- terminal and shell standards
- dotfile sync
- privacy/performance tradeoffs
- maintenance discipline
- gaming-specific guidance

### 2. Tweak and debloat utilities

Repos and tools in this lane include projects like Chris Titus Tech's `winutil`, `Win11Debloat`, and similar debloat/tuning tools.

What they do well:

- automate painful Windows cleanup
- gather many common tweaks in one place
- attract demand from users who want more control

What they usually miss:

- durable workstation philosophy
- clear "default" versus "advanced" separation
- explanation of why a tweak exists
- rollback-first documentation
- integration with dev tooling and dotfiles
- a stable Windows gaming workflow instead of just debloat

### 3. Official Microsoft guidance

Microsoft's docs for WinGet, PowerShell, Windows Terminal, and WSL are good, but they are component docs, not a workstation blueprint.

What they do well:

- authoritative installation and usage guidance
- current platform behavior
- reproducible commands and supported workflows

What they usually miss:

- strong opinions
- cross-tool workflow design
- what to skip
- privacy and decluttering strategy
- practical "real machine" maintenance

### 4. Narrow setup guides

There are narrower guides focused on one angle, such as Windows development from a Linux-user perspective, a terminal setup, a WSL workflow, or a dotfiles repo.

What they do well:

- depth in one slice of the problem
- concrete examples

What they usually miss:

- end-to-end system design
- non-dev power-user concerns
- gaming and tinkering
- maintaining the machine after day one

## The Positioning Gap

The gap is:

`A current, opinionated, well-maintained Windows workstation guide for developers and power users, with privacy/performance discipline and a serious gaming section.`

That means:

- not another giant app catalog
- not another tweak script
- not Windows-as-a-second-class Linux host
- not a vague "productivity setup"

It should feel more like:

- a field manual
- a workstation blueprint
- a living README with sane defaults and real-world tradeoffs

## Recommended Positioning

Lead with this framing:

`Build a clean, fast, developer-grade Windows machine without guesswork.`

Then reinforce these differentiators:

- `Opinionated:` strong defaults, not 40 equal choices
- `Current:` maintained against modern Windows 11 workflows
- `Practical:` based on lived use, not theory
- `Reproducible:` package manifests, config files, scripts
- `Balanced:` dev setup plus gaming setup on the same machine

## What To Avoid

- calling it "ultimate" everywhere without showing concrete standards
- pretending every tweak is universally correct
- turning the repo into a software dump
- giving gaming advice that is really placebo optimization
- burying the best path under too many alternatives

## Source Pointers

These are the main reference points that shaped the positioning:

- `awesome-windows` and similar Windows curation repos on GitHub
- `windows-dev-guide` as an example of a narrower setup guide
- `Win11Debloat` and similar debloat/tweak utilities
- Microsoft docs for WinGet, PowerShell, Windows Terminal, and WSL

Use the README as the entrypoint and keep this file as the strategy note behind it.
