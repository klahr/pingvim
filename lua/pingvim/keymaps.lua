local map = vim.keymap.set
map("n", "<leader>v", "<cmd>vsplit<CR>")
map("n", "<leader>h", "<cmd>split<CR>")
map("n", "<leader>c", "<cmd>enew | bd # | bprevious | bd #<CR>")
map("n", "<leader>n", "<cmd>enew<CR>")
map("n", "<leader>cwd", "<cmd>cd %:p:h<CR>")
map("n", "<C-s>", "<esc><cmd>w<CR>")
map("i", "<C-s>", "<esc><cmd>w<CR>")
map("i", "jk", "<esc>")
map("n", "<C-h>", "<C-w>h", {silent = true, noremap = true})
map("n", "<C-j>", "<C-w>j", {silent = true, noremap = true})
map("n", "<C-k>", "<C-w>k", {silent = true, noremap = true})
map("n", "<C-l>", "<C-w>l", {silent = true, noremap = true})
map("n", "<C-Up>", ":resize +2<CR>", {silent = true, noremap = true})
map("n", "<C-Down>", ":resize -2<CR>", {silent = true, noremap = true})
map("n", "<C-Left>", ":vertical resize -2<CR>", {silent = true, noremap = true})
map("n", "<C-Right>", ":vertical resize +2<CR>", {silent = true, noremap = true})
map("v", "<C-S-p>", ":sort<CR>", {silent = true, noremap = true})
map("n", "<C-S-l>", ":vsplit<CR>", {silent = true, noremap = true})
map("n", "gh", "^", {silent = true, noremap = true})
map("n", "gl", "g_", {silent = true, noremap = true})

-- Bufferline
map("n", "<leader>h", "<cmd>BufferLineCyclePrev<CR>")
map("n", "<leader>l", "<cmd>BufferLineCycleNext<CR>")

-- coc
function _G.check_back_space()
  local col = vim.fn.col('.') - 1
  return col == 0 or vim.fn.getline('.'):sub(col, col):match('%s') ~= nil
end

local opts = {silent = true, noremap = true, expr = true, replace_keycodes = false}
map("i", "<TAB>", 'coc#pum#visible() ? coc#pum#next(1) : v:lua.check_back_space() ? "<TAB>" : coc#refresh()', opts)
map("i", "<S-TAB>", [[coc#pum#visible() ? coc#pum#prev(1) : "\<C-h>"]], opts)
map("i", "<cr>", [[coc#pum#visible() ? coc#pum#confirm() : "\<C-g>u\<CR>\<c-r>=coc#on_enter()\<CR>"]], opts)
map("i", "<c-space>", "coc#refresh()", {silent = true, expr = true})
map("n", "gd", "<Plug>(coc-definition)", {silent = true})
map("n", "gy", "<Plug>(coc-type-definition)", {silent = true})
map("n", "gi", "<Plug>(coc-implementation)", {silent = true})
map("n", "gr", "<Plug>(coc-references)", {silent = true})
map("n", "<leader>r", "<Plug>(coc-rename)", {silent = true})

-- Dap
map("n", "<F5>", "<cmd>DapContinue<CR>")
map("n", "<S-F5>", "<cmd>DapTerminate<CR>")
map("n", "<F9>", "<cmd>DapToggleBreakpoint<CR>")
map("n", "<F10>", "<cmd>DapStepOver<CR>")
map("n", "<F11>", "<cmd>DapStepInto<CR>")
map("n", "<S-F11>", "<cmd>DapStepOut<CR>")

-- Hop
map("n", "<leader>jj", "<cmd>HopWord<CR>")

-- Flog
map("n", "<leader>gf", "<cmd>Flog<CR>")

-- Lazygit
map("n", "<leader>gg", "<cmd>LazyGit<CR>")

-- Neotree
map("n", "<leader>o", "<cmd>Neotree<CR>")

-- Nnn
map("n", "<leader>ff", "<cmd>NnnPicker<CR>")

-- Telescope
map("n", "<C-f>", "<cmd>Telescope live_grep<CR>")
map("n", "<C-p>", "<cmd>Telescope find_files<CR>")
map("n", "<leader>i", "<cmd>Telescope diagnostics<CR>")

-- ToggleTerm
map("n", "<leader>t", "<cmd>ToggleTerm<CR>")
map("t", "<Esc><Esc>", [[<C-\><C-n>]], { noremap = true, silent = true })
