<h1 align="center">🐧 Pingvim</h1>

<p align="center">
  <img alt="Neovim Minimum Version" src="https://img.shields.io/badge/Neovim-0.8.0+-blue.svg?style=flat-square&logo=Neovim&logoColor=white)](https://github.com/neovim/neovim">
</p>

Pingvim is a lightweight configuration for Neovim.

![Logo](screenshot-0.png)

## 🛠 Installation
```bash
mkdir -p ~/.config/nvim
git clone https://github.com/klahr/pingvim ~/.config/nvim
```

## 💥 Plugins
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
* nvim-comment
* nvim-treesitter
* telescope.nvim
* toggleterm.nvim

```bash
# For C++ code completion
sudo pacman -S ccls
```

## 😺 Custom user settings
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
