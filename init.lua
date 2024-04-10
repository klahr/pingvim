require("pingvim.settings")
require("pingvim.keymaps")
require("pingvim.lazy")

local user_config_path = vim.fn.stdpath('config') .. '/user.lua'
if vim.fn.filereadable(user_config_path) == 1 then
    dofile(user_config_path)
end
