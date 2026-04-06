return {
  "nvim-mini/mini.nvim",
  version = false,
  dependencies = {
    "echasnovski/mini.extra", -- extra pickers (lsp, git, etc.)
    "echasnovski/mini.icons", -- file icons
  },
  config = function()
    require("mini.extra").setup()
    require("mini.icons").setup()
    require("mini.pick").setup({
      delay = {
        async = 10,
        busy = 50,
      },
      mappings = {
        caret_left = "<Left>",
        caret_right = "<Right>",
        choose = "<CR>",
        choose_in_split = "<C-s>",
        choose_in_vsplit = "<C-v>",
        choose_in_tabpage = "<C-t>",
        choose_marked = "<M-CR>",
        delete_char = "<BS>",
        delete_left = "<C-u>",
        delete_word = "<C-w>",
        mark = "<C-x>",
        mark_all = "<C-a>",
        move_down = "<C-j>",
        move_up = "<C-k>",
        scroll_down = "<C-f>",
        scroll_up = "<C-b>",
        stop = "<Esc>",
        toggle_preview = "<Tab>",
        toggle_info = "<S-Tab>",
        refine = "<C-Space>",
      },
      options = {
        use_cache = true,
      },
      window = {
        config = function()
          local height = math.floor(vim.o.lines * 0.618)
          local width = math.floor(vim.o.columns * 0.8)
          return {
            anchor = "NW",
            height = height,
            width = width,
            row = math.floor((vim.o.lines - height) / 2),
            col = math.floor((vim.o.columns - width) / 2),
            border = "rounded",
          }
        end,
        prompt_caret = "▏",
        prompt_prefix = "   ",
      },
    })
    vim.ui.select = MiniPick.ui_select
    local opts = { noremap = true, silent = true }
    local keymap = vim.api.nvim_set_keymap
    local keymap_lua = vim.keymap.set
    keymap_lua("n", "<C-p>", "<cmd>Pick files tool='git'<cr>", vim.tbl_extend("force", opts, { desc = "Find files" }))
  end,
  keys = {
    {
      "<leader>ff",
      function()
        MiniPick.builtin.files()
      end,
      desc = "Find files",
    },
    {
      "<leader>fg",
      function()
        MiniPick.builtin.grep_live()
      end,
      desc = "Live grep",
    },
    {
      "<leader>fb",
      function()
        MiniPick.builtin.buffers()
      end,
      desc = "Buffers",
    },
    {
      "<leader>fh",
      function()
        MiniPick.builtin.help()
      end,
      desc = "Help tags",
    },
    {
      "<leader>fr",
      function()
        MiniExtra.pickers.oldfiles()
      end,
      desc = "Recent files",
    },
    {
      "<leader>fd",
      function()
        MiniExtra.pickers.diagnostic()
      end,
      desc = "Diagnostics",
    },
    {
      "<leader>fs",
      function()
        MiniExtra.pickers.lsp({ scope = "document_symbol" })
      end,
      desc = "Document symbols",
    },
    {
      "<leader>fS",
      function()
        MiniExtra.pickers.lsp({ scope = "workspace_symbol" })
      end,
      desc = "Workspace symbols",
    },
    {
      "<leader>fc",
      function()
        MiniExtra.pickers.git_commits()
      end,
      desc = "Git commits",
    },
    {
      "<leader>fk",
      function()
        MiniExtra.pickers.keymaps()
      end,
      desc = "Keymaps",
    },
    {
      "<leader>/",
      function()
        MiniPick.builtin.grep_live()
      end,
      desc = "Grep",
    },
  },
}
