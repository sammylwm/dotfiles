local function parse_args(s)
	local args, i, n = {}, 1, #s
	while i <= n do
		while i <= n and s:sub(i, i):match("%s") do
			i = i + 1
		end
		if i > n then
			break
		end
		local buf = {}
		if s:sub(i, i) == '"' or s:sub(i, i) == "'" then
			local q = s:sub(i, i)
			i = i + 1
			while i <= n and s:sub(i, i) ~= q do
				buf[#buf + 1] = s:sub(i, i)
				i = i + 1
			end
			i = i + 1
		else
			while i <= n and not s:sub(i, i):match("%s") do
				local c = s:sub(i, i)
				if c == "\\" and i < n then
					i = i + 1
					c = s:sub(i, i)
				end
				buf[#buf + 1] = c
				i = i + 1
			end
		end
		args[#args + 1] = table.concat(buf)
	end
	return args
end

vim.api.nvim_create_user_command("Repl", function(opts)
	if not vim.bo.modifiable then
		vim.notify("Buffer is not modifiable", vim.log.levels.WARN)
		return
	end

	local args = parse_args(opts.args)
	local old, new = args[1], args[2]
	if not old or new == nil then
		vim.notify('Usage: :Repl "old text" "new text" ("" to delete)', vim.log.levels.WARN)
		return
	end
	if old == "" then
		vim.notify("Old text cannot be empty", vim.log.levels.WARN)
		return
	end

	local whole = opts.range == 0
	local first = whole and 0 or (opts.line1 - 1)
	local last = whole and vim.api.nvim_buf_line_count(0) or opts.line2
	local text = table.concat(vim.api.nvim_buf_get_lines(0, first, last, false), "\n")

	local parts, pos, count = {}, 1, 0
	while true do
		local sp, ep = text:find(old, pos, true)
		if not sp then
			parts[#parts + 1] = text:sub(pos)
			break
		end
		parts[#parts + 1] = text:sub(pos, sp - 1)
		parts[#parts + 1] = new
		pos = ep + 1
		count = count + 1
	end

	if count > 0 then
		local result = table.concat(parts)
		if result ~= text then
			vim.api.nvim_buf_set_lines(0, first, last, false, vim.split(result, "\n", { plain = true }))
		end
	end

	vim.notify(("Replaced %d occurrence(s)"):format(count))
end, {
	nargs = "*",
	range = true,
	desc = "Replace old text with new text (no range = whole buffer)",
})
