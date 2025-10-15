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

local function safe_require(module_name)
  local ok, module = pcall(require, module_name)
  if ok then
    return module
  else
    return {}
  end
end

local default_plugins = safe_require("pingvim.plugins")
local user_plugins = safe_require("user.plugins")

local plugins = {}
for _, plugin in ipairs(default_plugins) do
  table.insert(plugins, plugin)
end
for _, plugin in ipairs(user_plugins) do
  table.insert(plugins, plugin)
end

require("lazy").setup(plugins)
require("mason-nvim-dap").setup({
  ensure_installed = { "delve" }
})
require("dap.ext.vscode").load_launchjs(nil, {})
vim.lsp.config.clangd = {
  cmd = { 'clangd' },
  filetypes = { 'c', 'cpp', 'objc', 'objcpp' },
  root_markers = { 'compile_commands.json', '.git' },
}
vim.lsp.enable('clangd')

vim.lsp.config.gopls = {
  cmd = { 'gopls' },
  filetypes = { 'go', 'gomod', 'gowork', 'gotmpl' },
  root_markers = { 'go.work', 'go.mod', '.git' },
  on_attach = function(client, bufnr)
    vim.api.nvim_buf_set_option(bufnr, 'omnifunc', 'v:lua.vim.lsp.omnifunc')
    vim.api.nvim_command [[autocmd BufWritePre *.go lua vim.lsp.buf.format()]]
  end,
}
vim.lsp.enable('gopls')

local dap, dapui = require("dap"), require("dapui")
dap.listeners.after.event_initialized["dapui_config"]=function()
  dapui.open()
end
dap.listeners.before.event_terminated["dapui_config"]=function()
  dapui.close()
end
dap.listeners.before.event_exited["dapui_config"]=function()
  dapui.close()
end

require("dap").adapters.codelldb = {
  type = "server",
  port = "${port}",
    executable = {
      command = "codelldb",
      args = { "--port", "${port}" },
  },
}

require("nvim-dap-virtual-text").setup {
  virt_text_pos = vim.fn.has 'nvim-0.10' == 1 and 'eol',
}
