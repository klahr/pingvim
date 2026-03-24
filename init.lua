require("pingvim.settings")
require("pingvim.keymaps")
require("pingvim.lazy")
pcall(require, "user.keymaps")

-- Configure Quadrate LSP with development library path
pcall(function()
  require('quadrate').setup({
    libdir = '/home/klarre/dev/sourcehut/~klahr/quadrate-language/quadrate/dist/share/quadrate'
  })
end)

vim.api.nvim_create_autocmd({"BufRead", "BufNewFile"}, {
  pattern = "Jenkinsfile",
  command = "set filetype=groovy"
})

vim.api.nvim_create_autocmd({"BufRead", "BufNewFile"}, {
  pattern = "*.ax",
  command = "set filetype=axiom"
})

vim.api.nvim_create_autocmd({"BufRead", "BufNewFile"}, {
  pattern = "*.qd",
  command = "set filetype=quadrate"
})

vim.api.nvim_create_autocmd({"BufRead", "BufNewFile"}, {
  pattern = "*.tf",
  command = "set filetype=tf"
})

vim.api.nvim_create_augroup("QuadrateFmt", { clear = true })
vim.api.nvim_create_autocmd("BufWritePost", {
  group = "QuadrateFmt",
  pattern = "*.qd",
  callback = function()
    local file = vim.fn.expand("%:p")
    vim.fn.system("quadfmt " .. vim.fn.shellescape(file))
    vim.cmd("edit!")
  end,
})

local user_config_path = vim.fn.stdpath('config') .. '/lua/user/init.lua'
if vim.fn.filereadable(user_config_path) == 1 then
    dofile(user_config_path)
end
