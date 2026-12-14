-- Workaround: windows shift one workspace up after the PC wakes from sleep.
--
-- During suspend the monitor drops off (DP-3 "disconnected"), Hyprland parks
-- every workspace on its FALLBACK output, and Omarchy's monitor-workspaces.lua
-- renumbers them into FALLBACK's block (1 -> 11, 2 -> 12, ...) and remembers the
-- originals in ~/.local/state/omarchy/monitors/workspaces-merged.
--
-- On wake, Hyprland gives the returning monitor an empty workspace on the
-- lowest free number, which is 1. Omarchy's restore step then finds 1 "taken",
-- so it puts 11 on 2, 12 on 3, and so on: everything shifts up by one.
--
-- This moves that empty placeholder out of the way before Omarchy restores,
-- so each workspace gets its old number back, then shows a real workspace
-- instead of the placeholder. Remove this file (and its require in
-- hyprland.lua) once Omarchy fixes monitor-workspaces.lua upstream.

local ws = o.workspaces
if not ws or ws._wake_fix then
  return
end
ws._wake_fix = true

local SLOTS = ws.slots or 10
local MERGED_FILE = require("default.hypr.paths").state_home .. "/omarchy/monitors/workspaces-merged"

-- Remembered workspaces: current id -> original id.
local function remembered()
  local entries = {}
  local file = io.open(MERGED_FILE, "r")
  if not file then
    return entries
  end

  for line in file:lines() do
    local id, original = line:match("^(%d+)\t(%d+)\t")
    if id then
      entries[tonumber(id)] = tonumber(original)
    end
  end

  file:close()
  return entries
end

local reconcile = ws.reconcile

ws.reconcile = function(added, gone)
  if not added then
    return reconcile(added, gone)
  end

  local entries = remembered()
  local wanted = {}
  for _, original in pairs(entries) do
    wanted[original] = true
  end

  -- The workspace that was on screen before sleep, to show again afterwards.
  local visible = nil
  for _, monitor in ipairs(hl.get_monitors()) do
    local active = monitor.active_workspace
    if active and entries[active.id] then
      visible = entries[active.id]
    end
  end

  -- Move any empty workspace squatting on a number that's about to be restored
  -- to a free number in the same block that nothing needs.
  local placeholders = {}
  for original in pairs(wanted) do
    local workspace = hl.get_workspace(original)
    if workspace and not workspace.special and (workspace.windows or 0) == 0 then
      local base = ((original - 1) // SLOTS) * SLOTS
      for candidate = base + SLOTS, base + 1, -1 do
        if not wanted[candidate] and not hl.get_workspace(candidate) then
          hl.dispatch(hl.dsp.workspace.change_id({ workspace = tostring(original), id = candidate }))
          placeholders[candidate] = true
          break
        end
      end
    end
  end

  local result = reconcile(added, gone)

  -- If the monitor is still showing the empty placeholder, show the workspace
  -- that was up before sleep (or the lowest restored one) instead.
  local monitor = hl.get_monitor(added)
  local active = monitor and monitor.active_workspace
  if active and placeholders[active.id] and (active.windows or 0) == 0 then
    local target = visible
    if not target or not hl.get_workspace(target) then
      target = nil
      for original in pairs(wanted) do
        if hl.get_workspace(original) and (not target or original < target) then
          target = original
        end
      end
    end

    local workspace = target and hl.get_workspace(target)
    if workspace then
      monitor:set_workspace({ workspace = workspace.name })
    end
  end

  return result
end
