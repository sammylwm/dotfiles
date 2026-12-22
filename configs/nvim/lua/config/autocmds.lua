vim.api.nvim_create_autocmd("BufWritePost", {
	group = vim.api.nvim_create_augroup("RestartPythonLsp", { clear = true }),
	callback = function(event)
		if vim.bo[event.buf].filetype == "python" and #vim.lsp.get_clients({ bufnr = event.buf }) > 0 then
			vim.api.nvim_buf_call(event.buf, function()
				vim.cmd("lsp restart")
			end)
		end
	end,
})
