vim.api.nvim_create_user_command("Repl", function(opts)
	if not vim.bo.modifiable then
		print("Buffer is not modifiable")
		return
	end

	local old = opts.fargs[1]
	local new = opts.fargs[2]

	if not old or not new then
		print('Usage: :Repl "old text" "new text"')
		return
	end

	if old == "" then
		print("Old text cannot be empty")
		return
	end

	local first = opts.range == 0 and 0 or opts.line1 - 1
	local last = opts.range == 0 and vim.api.nvim_buf_line_count(0) or opts.line2
	local lines = vim.api.nvim_buf_get_lines(0, first, last, false)
	local text = table.concat(lines, "\n")
	local parts = {}
	local position = 1
	local count = 0

	while true do
		local start_pos, end_pos = text:find(old, position, true)
		if not start_pos then
			parts[#parts + 1] = text:sub(position)
			break
		end

		parts[#parts + 1] = text:sub(position, start_pos - 1)
		parts[#parts + 1] = new
		position = end_pos + 1
		count = count + 1
	end

	if count > 0 then
		local result = table.concat(parts)
		local result_lines = vim.split(result, "\n", { plain = true })
		vim.api.nvim_buf_set_lines(0, first, last, false, result_lines)
	end

	print("Replaced " .. count .. " occurrence(s)")
end, {
	nargs = 2,
	range = true,
})
