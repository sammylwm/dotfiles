local map = vim.keymap
local lm = require("langmapper")

map.set("n", "<leader>w", "<Cmd>write<CR>") 
lm.map("i", "jk", "<Esc>")
