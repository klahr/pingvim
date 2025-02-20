vim.g.mapleader = " "
vim.o.clipboard = "unnamedplus"
vim.o.mousemoveevent = true
vim.o.number = true
vim.opt.conceallevel = 0
vim.opt.ignorecase = true
vim.opt.termguicolors = true
vim.wo.wrap = false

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

-- coc
vim.opt.backup = false
vim.opt.writebackup = false
vim.opt.updatetime = 300
vim.opt.signcolumn = "yes"

-- Dap
vim.fn.sign_define("DapBreakpoint", {text="", texthl="Error", linehl="", numhl=""})
vim.fn.sign_define('DapStopped', {text = '', texthl = "", linehl = 'CursorLine', numhl = ''})
