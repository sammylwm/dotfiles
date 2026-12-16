ps.sub("cd", function()
	local home = Url(os.getenv("HOME"))
	ya.emit("hidden", { cx.active.current.cwd == home and "hide" or "show" })
end)
