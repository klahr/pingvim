require("pingvim.settings")
require("pingvim.keymaps")
require("pingvim.lazy")
pcall(require, "user.keymaps")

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

local user_config_path = vim.fn.stdpath('config') .. '/lua/user/init.lua'
if vim.fn.filereadable(user_config_path) == 1 then
    dofile(user_config_path)
end
