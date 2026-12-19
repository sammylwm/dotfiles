local bind = require("conf.functions")

for i = 1, 9 do
	bind.add("super + " .. i, hl.dsp.focus({ workspace = i }), { dont_inhibit = true })
	bind.add("super + SHIFT + " .. i, hl.dsp.window.move({ workspace = i }))
end

bind.add("super + 0", hl.dsp.focus({ workspace = 10 }))
bind.add("super + SHIFT + 0", hl.dsp.window.move({ workspace = 10 }))
-- === Application Launchers ===
bind.add({ "super + T", "super + return" }, hl.dsp.exec_cmd("ghostty"))
bind.add("super + B", hl.dsp.exec_cmd("zen-browser"))
-- bind.add("super + R", hl.dsp.exec_cmd("hyprlauncher"))
bind.add("SUPER + E", hl.dsp.exec_cmd("ghostty -e yazi"), { description = "ghostty -e yazi" })

-- === DMS-Shell ===
-- bind.add("SUPER + O", hl.dsp.exec_cmd("dms ipc call dankdash wallpaper"), { description = "Wallpaper Browser" })
bind.add("SUPER + O", hl.dsp.exec_cmd("skwd-wall-v2"), { description = "Wallpaper Browser" })
bind.add(
	"SUPER + R",
	hl.dsp.exec_cmd("dms ipc call spotlight toggle"),
	{ description = "dms ipc call spotlight toggle" }
)
bind.add("super + V", hl.dsp.exec_cmd("dms ipc clipboard open"))

-- === Window Management ===
bind.add("super + Q", hl.dsp.window.close(), { dont_inhibit = true })
bind.add("super + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }), { dont_inhibit = true })
bind.add("super + SHIFT + F", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }))
bind.add("super + SHIFT + T", hl.dsp.window.float({ action = "toggle" }))
bind.add("super + W", hl.dsp.group.toggle())
for i = 1, 9 do
	bind.add("ctrl + alt + " .. i, hl.dsp.group.active({ index = i }))
end

bind.add("SUPER + P", function()
	hl.dispatch(hl.dsp.window.float({
		action = "set",
	}))

	hl.dispatch(hl.dsp.window.resize({
		x = 720,
		y = 405,
	}))
	hl.dispatch(hl.dsp.window.pin({
		action = "toggle",
	}))

	hl.dispatch(hl.dsp.window.alter_zorder({
		mode = "top",
	}))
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

-- === Move/resize windows with mainMod + LMB/RMB and dragging ===
bind.add("SUPER + mouse:272", hl.dsp.window.drag(), { mouse = true, description = "Move window" })
bind.add("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true, description = "Resize window" })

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
