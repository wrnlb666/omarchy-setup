-- Keep only your personal keybinding overrides here. Add new bindings or
-- unbind defaults before replacing them.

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

-- Change an existing binding by unbinding it first, then binding the key again.
-- This example changes SUPER+SPACE from the launcher to the Omarchy root menu.
-- hl.unbind("SUPER + SPACE")
-- o.bind("SUPER + SPACE", "Omarchy menu", "omarchy-menu toggle root")

-- Disable a default binding without replacing it.
-- hl.unbind("SUPER + SHIFT + B")

-- Logitech MX Keys examples:
-- o.bind("SUPER + SHIFT + S", nil, "omarchy-capture-screenshot")
-- o.bind("SUPER + H", nil, "voxtype record toggle")
-- o.bind("SUPER + PERIOD", nil, "omarchy-shell shell toggle omarchy.emojis")

hl.unbind("SUPER + J") -- toggle split
hl.unbind("SUPER + L") -- toggle workspace layout
hl.unbind("SUPER + K") -- omarchy-menu-keybindgs
hl.unbind("SUPER + F") -- Force full screen
hl.unbind("SUPER + C") -- copy
hl.unbind("SUPER + V") -- paste
hl.unbind("SUPER + T") -- Toggle floating
hl.unbind("SUPER + I") -- Switch input language
hl.unbind("SUPER + O") -- Float and Pin
hl.unbind("SUPER + A") -- Select all
hl.unbind("SUPER + M") -- Minimize on floating workspace
hl.unbind("SUPER + code:20") -- shrink window
hl.unbind("SUPER + code:21") -- expand window
hl.unbind("SUPER + ALT + L") -- cycle workspace layout back
hl.unbind("SUPER + ALT + K") -- Tmux keybindings
hl.unbind("SUPER + CTRL + K") -- Herdr keybindings
hl.unbind("SUPER + SHIFT + A") -- chatgpt
hl.unbind("SUPER + SHIFT + M") -- Spotify
hl.unbind("SUPER + SHIFT + Y") -- Youtube
hl.unbind("SUPER + SHIFT + E") -- hey email
hl.unbind("SUPER + SHIFT + C") -- hey calendar
hl.unbind("SUPER + SHIFT + G") -- signal-desktop
hl.unbind("SUPER + SHIFT + F") -- nautilus
hl.unbind("SUPER + SHIFT + B") -- browser
hl.unbind("SUPER + SHIFT + X") -- X
hl.unbind("SUPER + SHIFT + S") -- Google Maps
hl.unbind("SUPER + SHIFT + SLASH") -- 1password
hl.unbind("SUPER + SHIFT + ALT + G") -- WhatsApp
hl.unbind("SUPER + SHIFT + ALT + B") -- Private browser
hl.unbind("SUPER + SHIFT + ALT + X") -- X post
hl.unbind("SUPER + ALT + SHIFT + F") -- File manager (cwd)
hl.unbind("SUPER + SHIFT + CTRL + G") -- Google Messages
hl.unbind("SUPER + SHIFT + RETURN") -- Browser

-- my own config
o.bind("SUPER + B", "Browser", { omarchy = "browser" })
o.bind("SUPER + Q", "Close window", hl.dsp.window.close())
o.bind("SUPER + O", "Toggle floating", hl.dsp.window.float({ action = "toggle" }))
o.bind("SUPER + V", "Toggle split", hl.dsp.layout("togglesplit"))
o.bind("SUPER + D", "Launch apps", "omarchy-menu toggle apps")
o.bind("SUPER + M", "Show key bindings", "omarchy-menu-keybindings")
o.bind("SUPER + E", "File manager", "omarchy-launch-files")
o.bind("SUPER + Y", "YouTube", { webapp = "https://youtube.com/" })
o.bind("SUPER + A", "ChatGPT", { webapp = "https://chatgpt.com/" })
o.bind("SUPER + SHIFT + A", "ChatGPT Temporary", { webapp = "https://chatgpt.com/?temporary-chat=true" })
o.bind("SUPER + SHIFT + B", "Browser (private)", { omarchy = "browser --private" })
o.bind("SUPER + SHIFT + Y", "YouTube Music", { webapp = "https://music.youtube.com/" })
o.bind("SUPER + SHIFT + E", "File manager (cwd)", "omarchy-launch-files-cwd")
o.bind("SUPER + SHIFT + RETURN", "Floating terminal", "omarchy launch floating terminal with presentation bash")

-- Move focus with SUPER + vi mode keys
o.bind("SUPER + H", "Move focus left", hl.dsp.focus({ direction = "l" }))
o.bind("SUPER + L", "Move focus right", hl.dsp.focus({ direction = "r" }))
o.bind("SUPER + K", "Move focus up", hl.dsp.focus({ direction = "u" }))
o.bind("SUPER + J", "Move focus down", hl.dsp.focus({ direction = "d" }))

-- Swap active window with the one next to it with SUPER + SHIFT + vi mode keys
o.bind("SUPER + SHIFT + H", "Swap window to the left", hl.dsp.window.swap({ direction = "l" }))
o.bind("SUPER + SHIFT + L", "Swap window to the right", hl.dsp.window.swap({ direction = "r" }))
o.bind("SUPER + SHIFT + K", "Swap window up", hl.dsp.window.swap({ direction = "u" }))
o.bind("SUPER + SHIFT + J", "Swap window down", hl.dsp.window.swap({ direction = "d" }))

-- Join groups with vi mode keys
o.bind("SUPER + ALT + H", "Move window to group on left", hl.dsp.window.move({ into_group = "l" }))
o.bind("SUPER + ALT + L", "Move window to group on right", hl.dsp.window.move({ into_group = "r" }))
o.bind("SUPER + ALT + K", "Move window to group on top", hl.dsp.window.move({ into_group = "u" }))
o.bind("SUPER + ALT + J", "Move window to group on bottom", hl.dsp.window.move({ into_group = "d" }))

-- Navigate a single set of grouped windows with vi mode keys
o.bind("ALT + L", "Next window in group", hl.dsp.group.next())
o.bind("ALT + H", "Previous window in group", hl.dsp.group.prev())

-- Navigate a single set of grouped windows with scroll
o.bind("ALT + mouse_up", "Previous window in group", hl.dsp.group.next())
o.bind("ALT + mouse_down", "Next window in group", hl.dsp.group.prev())

-- Activate window in a group by more numbers
for index = 1, 10 do
	local key = index == 10 and "0" or tostring(index)
	o.bind("ALT + " .. key, "Switch to group window " .. index, hl.dsp.group.active({ index = index }))
end

-- SUPER + scroll to swap workspace
-- hl.unbind("SUPER + mouse_up")
-- hl.unbind("SUPER + mouse_down")
-- o.bind("SUPER + mouse_up", "Scroll active workspace backward", hl.dsp.focus({ workspace = "e-1" }))
-- o.bind("SUPER + mouse_down", "Scroll active workspace forward", hl.dsp.focus({ workspace = "e+1" }))

-- SUPER + SHIFT + scroll to swap workspace
o.bind("SUPER + SHIFT + mouse_up", "Scroll active window backward", hl.dsp.layout("focus l"))
o.bind("SUPER + SHIFT + mouse_down", "Scroll active window forward", hl.dsp.layout("focus r"))

-- SUPER + F to maximize window
o.bind("SUPER + F", "Full width", hl.dsp.window.fullscreen({ mode = "maximized" }))
o.bind("SUPER + SHIFT + F", "Force full screen", hl.dsp.window.fullscreen({ mode = "fullscreen" }))

-- scrolling layout related key bindings
o.bind("SUPER + I", "Toggle workspace layout", "omarchy-hyprland-workspace-layout-toggle")
local function by_layout(scrolling, dwindle)
	return function()
		local ws = hl.get_active_special_workspace() or hl.get_active_workspace()
		hl.dispatch(ws and ws.tiled_layout == "scrolling" and scrolling or dwindle)
	end
end
o.bind(
	"SUPER + code:20",
	"Expand",
	by_layout(hl.dsp.layout("colresize -conf"), hl.dsp.window.resize({ x = -100, y = 0, relative = true }))
)
o.bind(
	"SUPER + code:21",
	"Shrink",
	by_layout(hl.dsp.layout("colresize +conf"), hl.dsp.window.resize({ x = 100, y = 0, relative = true }))
)

-- scratchpad
o.bind(
	"SUPER + SHIFT + S",
	"Move window to scratchpad",
	hl.dsp.window.move({ workspace = "special:scratchpad", follow = false })
)

-- https://github.com/sanjyay/Mirador
o.bind("SUPER + R", "Workspace overview", "omarchy-shell shell toggle mirador '{}'")

-- https://github.com/mtolhuys/fathom
do
	local fathom = os.getenv("HOME") .. "/.config/omarchy/plugins/io.github.mtolhuys.fathom/hypr/fathom.lua"
	local file = io.open(fathom, "r")
	if file then
		file:close()
		pcall(dofile, fathom)
	end
end
