local M = {}

function M.add(keys, action, opts)
	if type(keys) == "string" then
		keys = string.gsub(keys, "super", "SUPER")
		hl.bind(keys, action, opts)
	elseif type(keys) == "table" then
		for _, key in ipairs(keys) do
			key = string.gsub(key, "super", "SUPER")
			hl.bind(key, action, opts)
		end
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
