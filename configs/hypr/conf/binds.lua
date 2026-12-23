local bind = require("conf.functions")

bind.numbers("SUPER", 10, function(i)
	return hl.dsp.focus({ workspace = i }), i < 10 and { dont_inhibit = true } or nil
end)

bind.numbers("SUPER + SHIFT", 10, function(i)
	return hl.dsp.window.move({ workspace = i })
end)

-- === Application Launchers ===
bind.mod("SUPER", {
	{ { "T", "return" }, "ghostty" },
	{ "B", "zen-browser" },
	-- { "R", "hyprlauncher" },
	{ "E", "ghostty -e yazi", { description = "ghostty -e yazi" } },
})

-- === DMS-Shell ===
bind.mod("SUPER", {
	-- { "O", "dms ipc call dankdash wallpaper", { description = "Wallpaper Browser" } },
	{ "O", "skwd-wall-v2", { description = "Wallpaper Browser" } },
	{ "R", "dms ipc call spotlight toggle", { description = "dms ipc call spotlight toggle" } },
	{ "V", "dms ipc clipboard open" },
})

-- === Window Management ===
local scrolling_rules = {}

local function toggle_scrolling()
	local workspace = hl.get_active_workspace()
	if not workspace or workspace.special then
		return
	end

	local name = workspace.addressable_name
	local rule = scrolling_rules[name]
	if rule then
		rule:set_enabled(not rule:is_enabled())
	else
		scrolling_rules[name] = hl.workspace_rule({ workspace = name, layout = "scrolling" })
	end
end

bind.mod("SUPER", {
	{ "I", toggle_scrolling, { description = "Toggle scrolling layout" } },
	{ "U", hl.dsp.layout("colresize +conf"), { description = "Cycle scrolling column width" } },
	{ "left", hl.dsp.layout("focus l"), { repeating = true } },
	{ "right", hl.dsp.layout("focus r"), { repeating = true } },
	{ "mouse_up", hl.dsp.layout("focus l") },
	{ "mouse_down", hl.dsp.layout("focus r") },
	{ "Q", hl.dsp.window.close(), { dont_inhibit = true } },
	{ "F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }), { dont_inhibit = true } },
	{ "up", hl.dsp.layout("colresize +0.05"), { repeating = true } },
	{ "down", hl.dsp.layout("colresize -0.05"), { repeating = true } },
	{ "W", hl.dsp.group.toggle() },
	{
		"P",
		bind.sequence({
			hl.dsp.window.float({ action = "set" }),
			hl.dsp.window.resize({ x = 720, y = 405 }),
			hl.dsp.window.pin({ action = "toggle" }),
			hl.dsp.window.alter_zorder({ mode = "top" }),
		}),
	},
})

bind.mod("SUPER + SHIFT", {
	{ "left", hl.dsp.layout("swapcol l") },
	{ "right", hl.dsp.layout("swapcol r") },
	{ "F", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }) },
	{ "T", hl.dsp.window.float({ action = "toggle" }) },
})

bind.numbers("CTRL + ALT", 9, function(i)
	return hl.dsp.group.active({ index = i })
end)

-- === Audio Controls ===
bind.group("wpctl", { locked = true }, {
	{ "XF86AudioRaiseVolume", "set-volume @DEFAULT_AUDIO_SINK@ 5%+ -l 1", { repeating = true } },
	{ "XF86AudioLowerVolume", "set-volume @DEFAULT_AUDIO_SINK@ 5%-", { repeating = true } },
	{ "XF86AudioMute", "set-mute @DEFAULT_AUDIO_SINK@ toggle" },
	{ "XF86AudioMicMute", "set-mute @DEFAULT_AUDIO_SOURCE@ toggle" },
})

bind.group("playerctl -p ymusic", { locked = true }, {
	{ { "XF86AudioPlay", "KP_Add" }, "play-pause" },
	{ { "XF86AudioNext", "KP_Subtract" }, "next" },
	{ { "XF86AudioPrev", "KP_Multiply" }, "previous" },
})

-- === Brightness Controls ===
bind.group("brightnessctl set", { locked = true, repeating = true }, {
	{ "XF86MonBrightnessUp", "5%+" },
	{ "XF86MonBrightnessDown", "5%-" },
})

-- === Touchpad Gestures ===
hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })
hl.gesture({ fingers = 4, direction = "horizontal", action = "scroll_move" })

-- === Move/resize windows with mainMod + LMB/RMB and dragging ===
bind.mod("SUPER", {
	{ "mouse:272", hl.dsp.window.drag(), { mouse = true, description = "Move window" } },
	{ "mouse:273", hl.dsp.window.resize(), { mouse = true, description = "Resize window" } },
})

-- === Screenshots ===
bind.add("Print", hl.dsp.exec_cmd("HYPRSHOT_DIR=$HOME/Pictures/Screenshots hyprshot -m region"))
bind.add("CTRL + Print", hl.dsp.exec_cmd("HYPRSHOT_DIR=$HOME/Pictures/Screenshots hyprshot -m active -m window"))

-- === Mouse ===
bind.add("ALT + mouse:273", hl.dsp.window.resize(), { mouse = true })
if hl.plugin.hyprexpo then
	for _, direction in ipairs({ "up", "down" }) do
		hl.plugin.hyprexpo.gesture({
			fingers = 3,
			direction = direction,
			action = "expo",
		})
	end
end
