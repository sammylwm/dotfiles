return {
	"greggh/claude-code.nvim",
	dependencies = {
		"nvim-lua/plenary.nvim", -- Required for git operations
	},
	-- keys = {
	-- 	{ "<A-c>", "<cmd>ClaudeCode<CR>", desc = "Toggle Claude Code", mode = { "n", "t" } },
	-- 	{ "<A-с>", "<cmd>ClaudeCode<CR>", desc = "Toggle Claude Code (Russian layout)", mode = { "n", "t" } },
	-- },
	opts = {
		window = {
			position = "float",
			enter_insert = true,
			float = {
				width = "80%",
				height = "80%",
				row = "center",
				col = "center",
				relative = "editor",
				border = "rounded",
			},
		},
	},
}
