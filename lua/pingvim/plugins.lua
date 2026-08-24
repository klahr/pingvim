return {
  {
    "mcchrish/nnn.vim"
  },
  {
    'stevearc/overseer.nvim',
    opts = {},
  },
  {
    "akinsho/bufferline.nvim",
    config = function()
      require("bufferline").setup {}
    end,
    version = "*",
    dependencies = "nvim-tree/nvim-web-devicons"
  },
  {
    "neoclide/coc.nvim",
    branch = "release",
    build = "npm ci"
  },
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    config = function()
      vim.cmd([[colorscheme catppuccin-mocha]])
    end,
  },
  {
    "leoluz/nvim-dap-go",
    config = function()
      require("dap-go").setup {}
    end,
  },
  {
    "rcarriga/nvim-dap-ui",
    config = function()
      require("dapui").setup {}
    end,
    dependencies = {
      "mfussenegger/nvim-dap",
      "nvim-neotest/nvim-nio"
    }
  },
  {
    "theHamsta/nvim-dap-virtual-text",
    opts = {
      enabled = true,
      enabled_commands = true,
      highlight_changed_variables = true,
      show_stop_reason = true,
    }
  },
  {
    "nvimdev/dashboard-nvim",
    event = "VimEnter",
    config = function()
      require("dashboard").setup {
        config = {
          header = {
"",
"██████╗ ██╗███╗   ██╗ ██████╗ ██╗   ██╗██╗███╗   ███╗",
"██╔══██╗██║████╗  ██║██╔════╝ ██║   ██║██║████╗ ████║",
"██████╔╝██║██╔██╗ ██║██║  ███╗██║   ██║██║██╔████╔██║",
"██╔═══╝ ██║██║╚██╗██║██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║",
"██║     ██║██║ ╚████║╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║",
"╚═╝     ╚═╝╚═╝  ╚═══╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝"
          },
          week_header = {
            enable = false
          }
        }
      }
    end,
    dependencies = { {"nvim-tree/nvim-web-devicons"}}
  },
  {
    "soulis-1256/eagle.nvim",
    config = function()
      require("eagle").setup {}
    end,
  },
  {
    "f-person/git-blame.nvim"
  },
  {
    "lewis6991/gitsigns.nvim",
    config = function()
      require("gitsigns").setup {}
    end,
  },
  {
    "kdheepak/lazygit.nvim",
    cmd = {
      "LazyGit",
      "LazyGitConfig",
      "LazyGitCurrentFile",
      "LazyGitFilter",
      "LazyGitFilterCurrentFile",
    },
    dependencies = {
      "nvim-lua/plenary.nvim"
    }
  },
  {
    "nvim-lualine/lualine.nvim",
    config = function()
      require("lualine").setup {
        sections = {
          lualine_c = {'%f'}
        }
      }
    end,
    dependencies = {
      "nvim-tree/nvim-web-devicons"
    }
  },
  {
    "williamboman/mason.nvim",
    "mfussenegger/nvim-dap",
    "jay-babu/mason-nvim-dap.nvim"
  },
  {
    "williamboman/mason.nvim",
    config = function()
      require("mason").setup {}
    end,
  },
  {
    "williamboman/mason-lspconfig.nvim",
    config = function()
      require("mason-lspconfig").setup {}
    end,
  },
  {
    "neovim/nvim-lspconfig",
  },
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons",
      "MunifTanjim/nui.nvim"
    },
    opts = function()
      local opts = {
        close_if_last_window = true,
        filesystem = {
          use_libuv_file_watcher = true
        }
      }
      return opts
    end
  },
  {
    "Shatur/neovim-tasks"
  },
  {
    "nvim-telescope/telescope.nvim", branch = "master",
    dependencies = {
      "nvim-lua/plenary.nvim"
    }
  },
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    config = true
  },
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    build = ":TSUpdate"
  },
  {
    "rbong/vim-flog",
    lazy = true,
    cmd = {
      "Flog",
      "Flogsplit",
      "Floggit"
    },
    dependencies = {
      "tpope/vim-fugitive",
    },
  },
  {
    "smoka7/hop.nvim",
    branch = "master",
    opts = {
      keys = 'etovxqpdygfblzhckisuran'
    }
  },
  {
    "terrortylor/nvim-comment",
    config = function()
      require("nvim_comment").setup()
    end,
  },
}
