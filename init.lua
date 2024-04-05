vim.g.mapleader = " "

vim.o.number = true

vim.wo.wrap = false

local map = vim.keymap.set
map("n", "<leader>t", "<cmd>ToggleTerm<CR>")
map("n", "<leader>o", "<cmd>Neotree<CR>")
map("n", "<leader>v", "<cmd>vsplit<CR>")
map("n", "<leader>h", "<cmd>split<CR>")
map("n", "<C-s>", "<esc><cmd>w<CR>")
map("n", "<C-f>", "<cmd>Telescope live_grep<CR>")
map("n", "<C-p>", "<cmd>Telescope find_files<CR>")
map("n", "<leader>gg", "<cmd>LazyGit<CR>")
map("n", "<leader>p", "<cmd>BufferPrevious<CR>")
map("n", "<leader>n", "<cmd>BufferNext<CR>")
map("i", "<C-s>", "<esc><cmd>w<CR>")
map("i", "jk", "<esc>")

local set = vim.opt
set.list = true
set.listchars = {
  tab = "→ ",
  eol = "¬",
  extends = ">",
  precedes = "<",
  trail = "~",
  space = "·",
}
set.relativenumber = false
set.tabstop = 4
set.softtabstop = 4
set.shiftwidth = 4
set.expandtab = false
set.autoindent = true
set.copyindent = true
set.whichwrap = "<,>,h,l"

require("pingvim.lazy")
