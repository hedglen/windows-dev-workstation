-- Example WezTerm config for a Windows workstation.
-- Keep paths relative to wezterm.home_dir where possible.

local wezterm = require 'wezterm'
local act = wezterm.action

local home = wezterm.home_dir
local workstation = home .. '\\workstation'
local projects = workstation .. '\\projects'

return {
  color_scheme = 'Builtin Solarized Dark',
  font = wezterm.font('JetBrainsMono Nerd Font'),
  font_size = 12.0,
  enable_tab_bar = true,
  hide_tab_bar_if_only_one_tab = false,
  use_fancy_tab_bar = false,
  window_padding = {
    left = 8,
    right = 8,
    top = 8,
    bottom = 8,
  },
  keys = {
    { key = 'd', mods = 'ALT|SHIFT', action = act.SplitHorizontal { domain = 'CurrentPaneDomain' } },
    { key = 'D', mods = 'ALT|SHIFT', action = act.SplitVertical { domain = 'CurrentPaneDomain' } },
    { key = 't', mods = 'CTRL', action = act.SpawnTab 'CurrentPaneDomain' },
    { key = 'w', mods = 'CTRL', action = act.CloseCurrentTab { confirm = false } },
  },
  launch_menu = {
    {
      label = 'PowerShell',
      args = { 'pwsh.exe', '-NoLogo' },
    },
    {
      label = 'Windows PowerShell',
      args = { 'powershell.exe', '-NoLogo' },
    },
    {
      label = 'Git Bash',
      args = { 'C:\\Program Files\\Git\\bin\\bash.exe', '-il' },
    },
    {
      label = 'WSL',
      args = { 'wsl.exe', '-d', 'Ubuntu' },
    },
  },
  default_cwd = projects,
}
