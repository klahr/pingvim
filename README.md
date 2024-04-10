![Logo](screenshot-0.png)

# Pingvim Neovim Config
### Plugins
* bufferline.nvim
* Conquer of Completion
* DAP
* Dashboard
* eagle.nvim
* Flog
* git-blame.nvim
* gitsigns.nvim
* lazygit.nvim
* lualine.nvim
* mason.nvim
* Neo-tree.nvim
* Neovim Tasks
* nvim-treesitter
* telescope.nvim
* toggleterm.nvim
* Trouble

## Installation
```bash
mkdir -p ~/.config/nvim
git clone https://git.sr.ht/~klahr/pingvim ~/.config/nvim
```

```bash
# For C++ code completion
sudo pacman -S ccls
```

## Custom user settings
Create a `~/.config/nvim/user.lua` and add your settings.

### Autoformat Go files on save
```lua
-- Format Go files on save.
vim.cmd [[
  augroup GoAutoFmt
    autocmd!
    autocmd BufWritePre *.go lua vim.lsp.buf.format { async = true }
  augroup END
]]
```
