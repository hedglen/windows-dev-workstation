# Post-Windows-Update Checklist

Major Windows updates are where small setup regressions creep in. Run this checklist after any meaningful feature update or when the machine starts feeling "off" after updates.

## Terminal and Shell

- Open PowerShell 7 and confirm the profile loads cleanly.
- Open Windows Terminal and confirm the right default profile, font, and keybindings still apply.
- Open WezTerm if you use it and verify tabs, helpers, and WSL integration still behave correctly.
- If you use WSL, open a fresh shell and confirm your tracked shell files are still in sync.

## Config Files

- Confirm linked or copied config files still exist in their live locations.
- Check that Terminal, VS Code, Cursor, and WezTerm configs were not silently overwritten.
- Review recent changes in your dotfiles repo before accepting drift as normal.

## Windows Behavior

- Confirm Explorer still shows file extensions and hidden files.
- Confirm Start search is still local-first and not cluttered with web noise.
- Confirm widgets, promoted content, and shell clutter did not come back.
- Check startup apps for anything re-enabled by updates or installers.

## Privacy and Security

- Confirm your privacy tweaks still hold.
- Confirm Defender and SmartScreen are still behaving as expected.
- Review browser extensions and sign-in state if anything changed unexpectedly.

## Gaming and Hardware

- Confirm GPU behavior still looks normal.
- Check HWiNFO, Afterburner, or FanControl if thermals or fan behavior seem different.
- Verify overlays and launchers did not re-enable unwanted background behavior.
- If a driver was updated, test one known-good game before changing anything else.

## Maintenance

- Run a health check if your setup has one.
- Review `winget upgrade` output before upgrading everything blindly.
- Check key repos for uncommitted changes or drift.

## If Something Broke

- roll back the most recent risky change first
- do not start applying random tweak packs
- compare live configs against tracked configs
- isolate whether the problem is Windows, a driver, a launcher, or your own config
