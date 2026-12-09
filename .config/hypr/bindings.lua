-- Keep only your personal keybinding overrides here. Add new bindings with
-- o.bind or replace defaults with o.rebind.

-- See current bindings and descriptions:
--   omarchy menu keybindings --print

-- To disable every Omarchy default binding, set this in
-- ~/.config/hypr/hyprland.lua before require("default.hypr.omarchy"), then add
-- only the bindings you want below:
--   omarchy_default_bindings = false

-- To disable all preinstalled app/webapp bindings, set:
--   omarchy_preinstalled_bindings = false

-- Add a new binding.
-- o.bind("SUPER + SHIFT + R", "SSH", "alacritty -e ssh your-server")

-- Change an existing binding. o.rebind takes the same arguments as o.bind.
-- This example replaces the default file manager with Flea.
-- o.rebind("SUPER + SHIFT + F", "File manager", { launch = "flea" })

-- Disable a default binding without replacing it.
-- hl.unbind("SUPER + SHIFT + B")

-- Logitech MX Keys examples:
-- o.bind("SUPER + H", nil, "voxtype record toggle")
-- o.bind("SUPER + PERIOD", nil, { panel = "omarchy.emojis" })

-- Tiling on Alt (the Option position on my Mac), matching my AeroSpace config.
-- Super (the Windows key) plays the part of Command.
hl.unbind("ALT + SHIFT + L") -- was: Copy URL from Web App
hl.unbind("ALT + TAB")       -- was: cycle windows

for _, d in ipairs({ { "H", "l", "left" }, { "J", "d", "down" }, { "K", "u", "up" }, { "L", "r", "right" } }) do
  local key, dir, name = d[1], d[2], d[3]
  o.bind("ALT + " .. key, "Focus window " .. name, hl.dsp.focus({ direction = dir }))
  o.bind("ALT + SHIFT + " .. key, "Swap window " .. name, hl.dsp.window.swap({ direction = dir }))
end

-- Key codes 10-18 are the number row 1-9
for workspace = 1, 9 do
  local key = "code:" .. (workspace + 9)
  o.bind("ALT + " .. key, "Switch to workspace " .. workspace, o.workspaces.focus(workspace))
  o.bind("ALT + SHIFT + " .. key, "Move window to workspace " .. workspace, o.workspaces.move_window(workspace))
end

o.bind("ALT + TAB", "Former workspace", hl.dsp.focus({ workspace = "previous_per_monitor" }))
o.bind("ALT + SLASH", "Toggle window split", hl.dsp.layout("togglesplit"))

-- Mac-style screenshot (code:13 is the number row 4). Moving a window to
-- workspace 4 stays on ALT + SHIFT + 4.
o.rebind("SUPER + SHIFT + code:13", "Screenshot", "omarchy-capture-screenshot")

-- Too easy to hit by accident and lose transparency
hl.unbind("SUPER + BACKSPACE") -- was: Toggle transparency on a window
