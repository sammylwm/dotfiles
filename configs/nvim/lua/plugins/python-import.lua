local function import_symbol()
	local client = vim.lsp.get_clients({ bufnr = 0, name = "ty" })[1]
	if not client then
		vim.notify("ty не запущен", vim.log.levels.WARN)
		return
	end

	local row, col = unpack(vim.api.nvim_win_get_cursor(0))
	for _, diagnostic in ipairs(vim.diagnostic.get(0, { lnum = row - 1 })) do
		if
			(diagnostic.code == "F821" or diagnostic.code == "reportUndefinedVariable")
			and diagnostic.col <= col
			and col < diagnostic.end_col
		then
			local range = vim.lsp.util.make_range_params(0, client.offset_encoding).range
			vim.lsp.buf.code_action({
				context = {
					only = { "quickfix" },
					diagnostics = {
						{ range = range, code = "unresolved-reference", source = "ty", message = diagnostic.message },
					},
				},
				filter = function(action)
					return vim.startswith(action.title, "import ") and not vim.startswith(action.title, "import src.")
				end,
				apply = true,
			})
			return
		end
	end
	vim.notify("Поставь курсор на неопределённое имя")
end

return {
	"neovim/nvim-lspconfig",
	opts = {
		servers = {
			ty = {
				mason = false,
				settings = { ty = { diagnosticMode = "off" } },
				on_init = function(client)
					local caps = client.server_capabilities
					client.server_capabilities = {
						textDocumentSync = caps.textDocumentSync,
						codeActionProvider = caps.codeActionProvider,
					}
				end,
				keys = {
					{ "<leader>i", import_symbol, desc = "Python: import" },
				},
			},
		},
	},
}
