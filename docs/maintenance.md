# Maintenance and Recovery

The real test of a setup is not whether it looks good on day one. It is whether the machine is still clean, understandable, and recoverable six months later.

This section should feel operational. Less "productivity tips," more "how to keep the workstation from drifting into garbage."

## Default Stance

- maintain the machine on a cadence
- update with intent
- verify the setup regularly
- keep rollback paths for anything invasive
- make rebuilds boring

## The Four Layers Of Maintenance

Think about maintenance in four layers:

1. apps and packages
2. configuration and dotfiles
3. system health and startup clutter
4. recovery and rebuild readiness

If any one of these is ignored, drift creeps in.

## Update Cadence

The public guide should recommend a boring, sustainable rhythm:

- small routine updates regularly
- bigger review after major Windows updates
- avoid compulsive reinstalling and constant driver churn

The right cadence for most people is not "update everything instantly" and not "never touch anything."

## Package Upgrades

Package maintenance should be explicit:

- use `winget upgrade` or a documented update script
- know which tools are safe to update aggressively
- be more conservative with drivers, hardware utilities, and workflow-critical apps

If the public repo ships a bootstrap, it should also ship a documented update path.

## Health Checks Matter

One of the strongest parts of your current workstation design is the existence of a health-check script.

That is a better maintenance pattern than vague advice because it turns "I think my setup is fine" into "I can verify the baseline."

Your current health check covers exactly the right kind of things:

- canonical workstation layout
- compatibility junction checks
- core tools on `PATH`
- dry-run safety for installers
- presence of key config files
- dirty git repos across the main workspace repos

That should be elevated in the public guide, not treated as an internal detail.

## What A Public Health Check Should Verify

- expected repo and folder layout
- required commands exist
- key configs are present
- bootstrap and update scripts can dry-run
- linked files still point where they should
- important repos are not silently diverging

This is one of the best differentiators for the whole project.

## Dotfile Maintenance

Dotfiles need regular hygiene too:

- commit changes intentionally
- keep tracked configs in sync with live configs
- remove stale or abandoned settings
- avoid letting one-off experiments live forever

Your current `save-dots` and `sync-dots` pattern is a good public model because it turns maintenance into named habits instead of memory work.

## After Major Windows Updates

Large Windows updates are where drift and breakage often enter.

The public guide should recommend checking:

- shell profile still loads cleanly
- Terminal settings still apply
- file associations and startup behavior did not regress
- privacy/search/taskbar tweaks still hold
- GPU, audio, and gaming-related behavior still feel normal
- linked config files were not overwritten

This section should probably become a checklist in the public repo.

## Backup Versus Rebuild

Readers need both:

- backups for personal data
- rebuild instructions for environment logic

Dotfiles and manifests are not a substitute for backups. They are what make a rebuild fast once the important data is safe.

## Restore Points and Rollback

Anything that changes the machine aggressively should have a rollback story.

That includes:

- Windows tweaks
- major shell rewrites
- hardware utility changes
- driver experiments
- advanced gaming or modding tweaks

The repo should normalize rollback planning instead of treating it as optional paranoia.

## Reinstall Checklist

This repo should eventually include a short reinstall sequence:

1. verify `winget`
2. install Git
3. clone the repo
4. run bootstrap
5. relink configs
6. run health check
7. verify terminal, editor, and key tools
8. restore optional layers like gaming tools and modding utilities

That checklist is part of the product.

## What To Avoid

- undocumented one-off fixes
- tweaking the machine without updating the docs
- updating everything blindly before important work
- letting startup apps and tray tools accumulate forever
- assuming the machine is reproducible just because the main repo exists

## Public Repo Recommendation

Ship these maintenance assets early:

- `scripts/update.ps1`
- `scripts/health-check.ps1`
- a short update checklist
- a post-Windows-update verification checklist
- a reinstall checklist

That turns the repo from a guide into an operating manual, which is exactly where the long-term value is.
