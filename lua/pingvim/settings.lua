vim.g.mapleader = " "
vim.o.clipboard = "unnamedplus"
vim.o.mousemoveevent = true
vim.o.number = true
vim.o.exrc = true
vim.o.secure = true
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
set.autoindent = true
set.conceallevel = 0
set.copyindent = true
set.expandtab = false
set.ignorecase = true
set.relativenumber = false
set.shiftwidth = 4
set.softtabstop = 4
set.tabstop = 4
set.termguicolors = true
set.whichwrap = "<,>,h,l"

vim.api.nvim_create_autocmd({ "BufWinEnter", "FileType" }, {
  pattern = "*",
  callback = function()
    vim.wo.conceallevel = 0
  end,
})

-- coc
vim.opt.backup = false
vim.opt.writebackup = false
vim.opt.updatetime = 300
vim.opt.signcolumn = "yes"

-- Dap
vim.fn.sign_define("DapBreakpoint", {text="", texthl="Error", linehl="", numhl=""})
vim.fn.sign_define('DapStopped', {text = '', texthl = "", linehl = 'CursorLine', numhl = ''})

vim.api.nvim_create_autocmd("TermOpen", {
  pattern = "*lazygit*",
  callback = function()
    vim.keymap.set('t', '<Esc>', '<C-\\><C-n>:q<CR>', { buffer = true })
  end
})
