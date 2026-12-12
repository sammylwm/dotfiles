vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.pack.add({ "https://github.com/Wansmer/langmapper.nvim" })

local lm = require("langmapper")
lm.setup({
  use_layouts = { "ru" },
  hack_keymap = true,
})

require("core.options")
require("core.keymaps")
