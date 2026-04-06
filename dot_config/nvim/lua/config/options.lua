local options = {
  backup = false,                          -- creates a backup file
  clipboard = "unnamedplus",               -- allows neovim to access the system clipboard
  cmdheight = 1,                           -- more space in the neovim command line for displaying messages
  completeopt = { "menuone", "noselect" }, -- mostly just for cmp
  conceallevel = 0,                        -- so that `` is visible in markdown files
  fileencoding = "utf-8",                  -- the encoding written to a file
  hlsearch = false,                        -- highlight all matches on previous search pattern
  hidden = true,                           -- required to keep multiple buffers and open multiple buffers
  ignorecase = true,                       -- ignore case in search patterns
  incsearch = true,
  mouse = "a",                             -- allow the mouse to be used in neovim
  pumheight = 10,                          -- pop up menu height
  showmode = false,                        -- we don't need to see things like -- INSERT -- anymore
  showtabline = 2,                         -- always show tabs
  smartcase = true,                        -- smart case
  smartindent = true,                      -- make indenting smarter again
  autoindent = true,
  splitbelow = true,                       -- force all horizontal splits to go below current window
  splitright = true,                       -- force all vertical splits to go to the right of current window
  swapfile = false,                        -- creates a swapfile
  termguicolors = true,                    -- set term gui colors (most terminals support this)
  timeoutlen = 300,                        -- time to wait for a mapped sequence to complete (in milliseconds)
  undofile = true,                         -- enable persistent undo
  updatetime = 50,                         -- faster completion (4000ms default)
  writebackup = false,                     -- if a file is being edited by another program (or was written to file while editing with another program), it is not allowed to be edited
  expandtab = true,                        -- convert tabs to spaces
  shiftwidth = 2,                          -- the number of spaces inserted for each indentation
  tabstop = 2,                             -- insert 2 spaces for a tab
  softtabstop = 2,                         -- insert 2 spaces for a tab (when pressed <BS>)
  textwidth = 120,                         -- maximum width of text that is being inserted
  cursorline = true,                       -- highlight the current line
  number = true,                           -- set numbered lines
  relativenumber = true,                   -- set relative numbered lines
  numberwidth = 2,                         -- set number column width to 2 {default 4}

  -- Treesitter based folding
  -- foldlevel = 20,
  -- foldmethod = "expr",
  -- foldexpr = "nvim_tresiter#foldexpr()",

  -- nvim-ufo folding
  foldcolumn = "1",
  foldlevel = 99,
  foldlevelstart = -1,
  foldenable = true,

  signcolumn = "yes",     -- always show the sign column, otherwise it would shift the text each time
  wrap = false,           -- display lines as one long line
  linebreak = true,       -- companion to wrap, don't split words
  scrolloff = 8,          -- minimal number of screen lines to keep above and below the cursor
  sidescrolloff = 8,      -- minimal number of screen columns either side of cursor if wrap is `false`
  whichwrap = "bs<>[]hl", -- which "horizontal" keys are allowed to travel to prev/next line
  ruler = false,
  laststatus = 3,
  backspace = "indent,eol,start",
  undodir = os.getenv("HOME") .. "/.vim/undodir",
  background = "dark",
}

for k, v in pairs(options) do
  vim.opt[k] = v
end
vim.opt.listchars:append({
  space = ".",
  tab = ">>",
  trail = ".",
  lead = ".",
  leadmultispace = ".",
})

-- Current buffer settings
-- vim.bo.shiftwidth = 2
-- vim.bo.tabstop = 2
-- vim.bo.softtabstop = 2
-- vim.bo.textwidth = 120

vim.g.mapleader = " "
vim.g.maplocalleader = ","
vim.keymap.set({ "n", "v" }, "<Space>", "<Nop>", { silent = true })

vim.g.clipboard = {
  name = "OSC52",
  copy = {
    ["+"] = require("vim.ui.clipboard.osc52").copy("+"),
    ["*"] = require("vim.ui.clipboard.osc52").copy("*"),
  },
  paste = {
    ["+"] = require("vim.ui.clipboard.osc52").paste("+"),
    ["*"] = require("vim.ui.clipboard.osc52").paste("*"),
  },
}
