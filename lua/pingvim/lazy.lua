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

dap.adapters.unity = function(clbk, config)
  -- options passed to unity-debug-adapter.exe

  -- when connecting to a running Unity Editor, the TCP address of the listening
  -- connection is localhost
  -- on Linux, use: ss -tlp | grep 'Unity' to find the debugger connection
  vim.ui.input(
    { prompt = "address [127.0.0.1]: ", default = "127.0.0.1" },
    function(result)
      config.address = result
    end
  )
  -- then prompt the user for which port the DA should connect to
  vim.ui.input({ prompt = "port: " }, function(result)
    config.port = tonumber(result)
  end)
  clbk({
    type = "executable",
    -- adjust mono path - do NOT use Unity's integrated MonoBleedingEdge
    command = "mono",
    -- adjust unity-debug-adapter.exe path
    args = {
      -- get and install Unity debug adapter from:
      -- https://github.com/walcht/unity-dap
      -- then adjust the following path to where the installed executable is
      "<unity_debug_adapter_exe_path>",
      -- optional log level argument: trace | debug | info | warn | error | critical | none
      "--log-level=error",
      -- optional path to log file (logs to stderr in case this is not provided)
      -- "--log-file=<path_to_log_file_txt>",
    },
  })
end

-- make sure NOT to override other C# DAP configurations
if dap.configurations.cs == nil then
  dap.configurations.cs = {}
end

table.insert(dap.configurations.cs, {
  name = "Unity Editor/Player Instance [Mono]",
  type = "unity",
  request = "attach",
})
