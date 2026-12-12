local opt = vim.opt
opt.number = true
opt.relativenumber = true
opt.fillchars = { eob = " " }
opt.termguicolors = true
opt.clipboard = "unnamedplus"

local en = [[`qwertyuiop[]asdfghjkl;'zxcvbnm,.]]
local ru = [[ёйцукенгшщзхъфывапролджэячсмитьбю]]
local en_shift = [[~QWERTYUIOP{}ASDFGHJKL:"ZXCVBNM<>]]
local ru_shift = [[ЁЙЦУКЕНГШЩЗХЪФЫВАПРОЛДЖЭЯЧСМИТЬБЮ]]

local function langmap_pair(from, to)
  local special = [[;,\]]
  return vim.fn.escape(from, special) .. ";" .. vim.fn.escape(to, special)
end

vim.opt.langmap = table.concat({
  langmap_pair(ru, en),
  langmap_pair(ru_shift, en_shift),
}, ",")

