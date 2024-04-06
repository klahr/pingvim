local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", -- latest stable release
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup("pingvim.plugins")
require("mason").setup()
require("mason-lspconfig").setup()
require("mason-nvim-dap").setup({
  ensure_installed = { "delve" }
})
require("lualine").setup()
require("bufferline").setup()
require("gitsigns").setup()
require("dapui").setup()
require("dap-go").setup()
require("dap.ext.vscode").load_launchjs(nil, {})

local dap, dapui =require("dap"),require("dapui")
dap.listeners.after.event_initialized["dapui_config"]=function()
  dapui.open()
end
dap.listeners.before.event_terminated["dapui_config"]=function()
  dapui.close()
end
dap.listeners.before.event_exited["dapui_config"]=function()
  dapui.close()
end
