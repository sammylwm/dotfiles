local cwd = ya.sync(function() return cx.active.current.cwd end)

local excluded = {
	[".git"] = true,
	[".venv"] = true,
	[".tox"] = true,
	[".mypy_cache"] = true,
	[".pytest_cache"] = true,
	[".ruff_cache"] = true,
	__pycache__ = true,
	venv = true,
	node_modules = true,
	docs = true,
	static = true,
	templates = true,
}

local function python_project(dir)
	while dir do
		if excluded[tostring(dir.name)] then return false end
		for _, marker in ipairs({ "pyproject.toml", "setup.py", "requirements.txt" }) do
			local cha = fs.cha(dir:join(marker), true)
			if cha and not cha.is_dir then return true end
		end
		dir = dir.parent
	end
	return false
end

local function report(url, err)
	ya.notify({ title = "Create", content = tostring(url) .. ": " .. tostring(err), level = "error", timeout = 5 })
end

local function entry()
	local dir = cwd()
	if not dir.spec.is_regular or not python_project(dir) then return ya.emit("create", {}) end

	local name, event = ya.input({ title = "Create:", pos = { "top-center", y = 2, w = 50 } })
	if event ~= 1 or name == "" then return end

	local target = dir:join(name)
	if not target.parent then return report(target, "Cannot create at root") end
	local folder = name:sub(-1) == "/"
	if folder and fs.cha(target) then return report(target, "Already exists") end
	local parent = folder and target or target.parent
	local missing = {}
	while parent and not fs.cha(parent) do
		table.insert(missing, parent)
		parent = parent.parent
	end

	local package_dir = folder and parent and python_project(parent)
	for i = #missing, 1, -1 do
		local path = missing[i]
		local ok, err = fs.create("dir", path)
		if not ok then return report(path, err) end
		package_dir = package_dir and not excluded[tostring(path.name)]
		if package_dir then
			local init = path:join("__init__.py")
			ok, err = fs.write(init, "")
			if not ok then return report(init, err) end
		end
	end

	if not folder then
		if
			fs.cha(target, false)
			and not ya.confirm({
				title = "Create",
				body = "Overwrite " .. tostring(target.name) .. "?",
				pos = { "center", w = 50, h = 7 },
			})
		then
			return
		end
		local ok, err = fs.write(target, "")
		if not ok then return report(target, err) end
	end
	ya.emit("reveal", { target })
end

return { entry = entry }
