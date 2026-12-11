vim.keymap.set("n", "<C-w>", function()
	Snacks.bufdelete()
end, { desc = "Close current file" })

vim.keymap.del("n", "<C-h>")
vim.keymap.del("n", "<C-j>")
vim.keymap.del("n", "<C-k>")
vim.keymap.del("n", "<C-l>")

vim.keymap.set("i", "jk", "<esc>")
vim.keymap.set("n", "<leader>w", vim.diagnostic.open_float)

vim.keymap.set("n", "<leader>i", function()
	vim.lsp.buf.code_action({
		context = { only = { "quickfix" } },
		apply = true,
	})
end, { desc = "Dart: import / quick fix" })

vim.keymap.set("n", "<C-l>", function()
	-- чистим неймспейс мультикурсоров ядра 0.13
	local ns = vim.api.nvim_create_namespace("nvim.multicursor")
	vim.api.nvim_buf_clear_namespace(0, ns, 0, -1)
	-- сбрасываем подсветку поиска и перерисовываем экран
	vim.cmd("nohlsearch|diffupdate|redraw")
end, { desc = "Clear multicursors and redraw" })

vim.keymap.set("n", "<Esc>", function()
	local ns = vim.api.nvim_create_namespace("nvim.multicursor")
	vim.api.nvim_buf_clear_namespace(0, ns, 0, -1)
	vim.cmd("nohlsearch")
end, { desc = "Clear multicursors and search highlight" })
