local opts = { noremap = true, silent = true }
local term_opts = { silent = true }
local expr_opts = { noremap = true, expr = true, silent = true }

local function FormatSelected()
  vim.lsp.buf.format({
    async = false,
    range = {
      ["start"] = vim.api.nvim_buf_get_mark(0, "<"),
      ["end"] = vim.api.nvim_buf_get_mark(0, ">"),
    },
  })
end

-- local apm = require("vim-apm")
-- local function ToggleAPMMonitor()
--   apm:toggle_monitor()
-- end

local keymap = vim.api.nvim_set_keymap
local keymap_lua = vim.keymap.set

-- Remap space as leader key
keymap("", "<Space", "<Nop>", opts)
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Remap jj for escape
keymap("i", "jj", "<ESC>", opts)
keymap("t", "jj", "<C-\\><C-n>", opts)

-- Save
keymap("n", "<C-s>", ":w<CR>", opts)

-- Better window navigation
keymap("n", "<C-h>", "<C-w-h>", opts)
keymap("n", "<C-j>", "<C-w-j>", opts)
keymap("n", "<C-k>", "<C-w-k>", opts)
keymap("n", "<C-l>", "<C-w-l>", opts)

-- Use alt + hjkl to resize windows
keymap("n", "<M-j>", ":resize -2<CR>", opts)
keymap("n", "<M-k>", ":resize +2<CR>", opts)
keymap("n", "<M-h>", ":vertical resize -2<CR>", opts)
keymap("n", "<M-l>", ":vertical resize +2<CR>", opts)

-- Remove search highlight on enter or ESC
keymap("", "<CR>", ":noh<CR><CR>", opts)
keymap("n", "<ESC>", ":nohlsearch<Bar>:echo<CR>", opts)

keymap("n", "J", "mzJ`zz", opts)

-- Cursor stays in the middle
keymap("n", "<C-d>", "<C-d>zz", opts)
keymap("n", "<C-u>", "<C-u>zz", opts)

-- Search terms stays in the middle
keymap("n", "n", "nzzzv", opts)
keymap("n", "N", "Nzzzv", opts)

-- switch between tmux sessions
keymap("n", "<C-f>", "<cmd>silent !tmux neww tmux-sessionizer<CR>", opts)

-- Quickfix
keymap("n", "<C-j>", "<cmd>cprev<CR>zz", opts)
keymap("n", "<C-k>", "<cmd>cnext<CR>zz", opts)
keymap("n", "<Leader>j", "<cmd>lprev<CR>zz", opts)
keymap("n", "<Leader>k", "<cmd>lnext<CR>zz", opts)

-- Visual line wraps
keymap("n", "k", "v:count == 0 ? 'gk' : 'k'", expr_opts)
keymap("n", "j", "v:count == 0 ? 'gj' : 'j'", expr_opts)

-- Navigate buffer using TAB
keymap("n", "<TAB>", ":bnext<CR>", opts)
keymap("n", "<S-TAB>", ":bprevious<CR>", opts)

-- don't copy the deleted character
keymap("n", "x", '"_x', opts)

-- keymap("n", "<Leader>o", "o<Esc>^Da", opts)
-- keymap("n", "<Leader>O", "O<Esc>^Da", opts)

keymap("n", "Q", "<nop>", opts)
keymap("n", "<leader>S", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]], opts)

-- Enter new line without entering insert mode
keymap("n", "<Leader>o", ":<C-u>call append(line('.'), repeat([''], v:count1))<CR>", opts)
keymap("n", "<Leader>O", ":<C-u>call append(line('.')-1, repeat([''], v:count1))<CR>", opts)
-- keymap("n", "<Leader>se", "<C-w>=", opts) -- make split windows equal width

-- Use H and L to go to start and end of the line(^/_ and $ are annoying to use)
keymap("n", "H", "_", opts)
keymap("n", "L", "$", opts)

-- run the tmux-sessionizer
keymap("n", "<C-f>", ":silent !tmux neww tmux-sessionizer<CR>", opts)
-- VISUAL KEYBINDS
-- move highlighted text
keymap("v", "J", ":m '>+1<CR>gv=gv", opts)
keymap("v", "K", ":m '<-2<CR>gv=gv", opts)

-- Better indent
keymap("v", "<", "<gv", opts)
keymap("v", ">", ">gv", opts)

-- Delete and paste without putting in the register
keymap("v", "<Leader>p", '"_dp', opts)

-- Format selected
-- local minifiles = require("mini.files")
keymap_lua("v", "<Leader>lf", FormatSelected, vim.tbl_extend("force", opts, { desc = "Format Selected" }))
-- keymap_lua("n", "<C-p>", "<cmd>Telescope find_files<cr>", vim.tbl_extend("force", opts, { desc = "Find files" }))

-- keymap_lua("n", "K", function() vim.lsp.buf.hover() end, vim.tbl_extend("force", opts, { desc = "Hover Definition" }))
-- keymap_lua("n", "<leader>lf", function() vim.lsp.buf.format({ async = true }) end,
  -- vim.tbl_extend("force", opts, { desc = "Format" }))

-- keymap("n", "<Leader>apm", "<Esc><cmd>lua ToggleAPMMonitor()<CR>", opts)
