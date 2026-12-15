local config_home = vim.env.XDG_CONFIG_HOME
if not config_home or config_home == "" then
	config_home = vim.fs.joinpath(vim.env.HOME, ".config")
end
local is_server = vim.fn.filereadable(vim.fs.joinpath(config_home, "nvim-server")) == 1
local dms_settings = vim.fs.joinpath(config_home, "DankMaterialShell", "settings.json")
local use_dms = not is_server and vim.fn.executable("dms") == 1 and vim.fn.filereadable(dms_settings) == 1

local lazy_opts = {
	spec = {
		{ "lazyvimx/nvim", name = "lazyvimx", import = "lazyvimx.boot" },
		{ import = "lazyvimx.extras.motions.langmapper" },
		{ import = "lazyvimx.extras.motions.better-move-between-words" },
		{ import = "lazyvimx.extras.motions.langmapper" },
		{ import = "lazyvimx.extras.motions.sibling-swap" },
		{ import = "lazyvimx.extras.motions.sibling-move" },
		is_server and {
			{ "neovim/nvim-lspconfig", enabled = false },
			{ "mason-org/mason.nvim", enabled = false },
			{ "mason-org/mason-lspconfig.nvim", enabled = false },
			{ "stevearc/conform.nvim", enabled = false },
			{ "folke/lazydev.nvim", enabled = false },
			{ "mfussenegger/nvim-lint", enabled = false },
		} or {
			{ import = "lazyvimx.extras.lang.qml" },
			{ import = "lazyvim.plugins.extras.lang.python" },
			{ import = "lazyvim.plugins.extras.lang.clangd" },
			{ import = "lazyvim.plugins.extras.lang.dart" },
			{ import = "lazyvim.plugins.extras.lang.json" },
			{ import = "lazyvim.plugins.extras.lang.vue" },
		},
		{ "duxlabs-dev/base46", lazy = true, opts = {} },
		{ "LazyVim/LazyVim", opts = { colorscheme = use_dms and "dms" or "tokyonight" } },
	},
	install = { colorscheme = { "catppuccin", "tokyonight" } },
	checker = { enabled = true, notify = false },
	change_detection = { enabled = false },
	diff = { cmd = "diffview.nvim" },

	ui = {
		backdrop = 100,
		border = "rounded",
		icons = { keys = "󰥻" },
	},
}

-- Bootstrap lazy.nvim
local lazy_path = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
local lazy_url = "https://github.com/folke/lazy.nvim.git"

if not vim.loop.fs_stat(lazy_path) then
	vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazy_url, lazy_path })
end

vim.opt.rtp:prepend(lazy_path)

require("lazy").setup(lazy_opts)
vim.opt.clipboard = "unnamedplus"
vim.lsp.semantic_tokens.enable(false)
require("config.functions")
