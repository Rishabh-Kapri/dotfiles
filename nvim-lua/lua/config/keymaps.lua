local opts = { noremap = true, silent = true }
local term_opts = { silent = true }
local expr_opts = { noremap = true, expr = true, silent = true }

local keymap = vim.api.nvim_set_keymap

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

-- move highlighted text
keymap("v", "J", ":m '>+1<CR>gv=gv", opts)
keymap("v", "K", ":m '<-2<CR>gv=gv", opts)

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

-- Better indent
keymap("v", "<", "<gv", opts)
keymap("v", ">", ">gv", opts)

-- Navigate buffer using TAB
keymap("n", "<TAB>", ":bnext<CR>", opts)
keymap("n", "<S-TAB>", ":bprevious<CR>", opts)

-- Close buffers
-- keymap("n", "<Leader>w", ":Bwipeout<CR>", opts)
-- keymap("n", "<Leader>W", ";bufdo :Bdelete<CR>", opts)

-- Delete and paste without putting in the register
keymap("v", "<Leader>p", '"_dp', opts)
keymap("n", "x", '"_x', opts) -- don't copy the deleted character

keymap("n", "<Leader>o", "o<Esc>^Da", opts)
keymap("n", "<Leader>O", "O<Esc>^Da", opts)

-- keymap("n", "<Leader>h", "<C-w>s", opts) -- split horizontally
-- keymap("n", "<Leader>se", "<C-w>=", opts) -- make split windows equal width
-- keymap("n", "<Leader>sx", ":close<CR>", opts)  -- close current current split window

-- Plugins keymaps

-- vim-maximizer
-- keymap("n", "<Leader>sm", ":MaximizerToggle<CR>", opts) -- toggles split window maximizer

-- telescope
-- keymap("n", "<Leader>ff", "<cmd>Telescope find_files<CR>", opts)
-- keymap("n", "<Leader>fg", "<cmd>Telescope git_files<CR>", opts)
-- keymap("n", "<Leader>fs", "<cmd>Telescope live_grep<CR>", opts)
-- keymap("n", "<Leader>fc", "<cmd>Telescope grep_string<CR>", opts) -- find text under cursor
-- keymap("n", "<Leader>fb", "<cmd>Telescope buffers<CR>", opts) -- show active buffers
-- keymap("n", "<Leader>fh", "<cmd>Telescope help_tags<CR>", opts)
-- keymap("n", "<Leader>go", "<cmd>Telescope git_status<CR>", opts)
-- keymap("n", "<Leader>gb", "<cmd>Telescope git_branches<CR>", opts)
-- keymap("n", "<Leader>gc", "<cmd>Telescope git_commits<CR>", opts)
-- keymap("n", "<Leader>gC", "<cmd>Telescope git_bcommits<CR>", opts)
-- keymap("n", "<Leader>ld", "<cmd>Telescope diagnostics bufnr=0 theme=get_ivy<CR>", opts)

-- gitblame
-- keymap("n", "<Leader>gb", ":GitBlameToggle<CR>", opts)

-- gitsigns
-- keymap("n", "<Leader>gj", "<cmd>Gitsigns next_hunkCR>", opts)
-- keymap("n", "<Leader>gk", "<cmd>Gitsigns prev_hunk<CR>", opts)
-- keymap("n", "<Leader>gl", "<cmd>Gitsigns blame_lin<CR>", opts)
-- keymap("n", "<Leader>gr", "<cmd>Gitsigns reset_hunk<CR>", opts)
-- keymap("n", "<Leader>gR", "<cmd>Gitsigns reset_buffer<CR>", opts)
-- keymap("n", "<Leader>gs", "<cmd>Gitsigns stage_hunk<CR>", opts)
-- keymap("n", "<Leader>gu", "<cmd>Gitsigns undo_stage_hunk<CR>", opts)
-- keymap("n", "<Leader>gd", "<cmd>Gitsigns diffthis HEAD<CR>", opts)
