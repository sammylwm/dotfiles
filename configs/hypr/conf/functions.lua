local M = {}

local function register(keys, action, opts, prefix)
	if type(keys) == "string" then
		keys = { keys }
	end

	for _, key in ipairs(keys) do
		local combo = (prefix .. key):gsub("super", "SUPER")
		hl.bind(combo, action, opts)
	end
end

function M.add(keys, action, opts)
	register(keys, action, opts, "")
end

function M.mod(mod, bindings)
	for _, binding in ipairs(bindings) do
		local keys, action, opts = binding[1], binding[2], binding[3]
		if type(action) == "string" then
			action = hl.dsp.exec_cmd(action)
		end
		register(keys, action, opts, mod .. " + ")
	end
end

function M.sequence(actions)
	return function()
		for _, action in ipairs(actions) do
			hl.dispatch(action)
		end
	end
end

function M.numbers(mod, count, make_action, opts)
	assert(count >= 1 and count <= 10 and count % 1 == 0, "count must be an integer from 1 to 10")
	for i = 1, count do
		local action, options = make_action(i)
		M.add(mod .. " + " .. (i % 10), action, options or opts)
	end
end

function M.group(command, opts, bindings)
	for _, binding in ipairs(bindings) do
		local keys, args, overrides = binding[1], binding[2], binding[3]
		local options = {}

		for k, v in pairs(opts or {}) do
			options[k] = v
		end

		for k, v in pairs(overrides or {}) do
			options[k] = v
		end

		M.add(keys, hl.dsp.exec_cmd(command .. " " .. args), options)
	end
end

return M
