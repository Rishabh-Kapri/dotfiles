return {
  -- Load only when require
  "nvim-lua/plenary.nvim",

  -- Notification
  -- {
  --   "rcarriga/nvim-notify",
  --   event = "VimEnter",
  --   config = function()
  --     vim.notify = require("notify")
  --   end,
  -- },

  -- Colorscheme
  -- {
  --   "olimorris/onedarkpro.nvim",
  --   config = function()
  --     require("plugins.colorscheme").setup("one_dark_pro")
  --   end,
  --   disable = true,
  -- },
  -- {
  --   "rebelot/kanagawa.nvim",
  --   config = function()
  --     require("plugins.colorscheme").setup()
  --   end,
  --   disable = true,
  -- },
  -- {
  --   "sainnhe/sonokai",
  --   config = function()
  --     require("plugins.colorscheme").setup("sonokai")
  --   end,
  --   disable = true,
  -- },
  -- {
  --   "sainnhe/everforest",
  --   config = function()
  --     vim.g.everforest_better_performance = 1
  --     vim.cmd.colorscheme([[everforest]])
  --   end,
  --   disable = true,
  -- },
  -- {
  --   "AlexvZyl/nordic.nvim",
  --   config = function()
  --     require("plugins.colorscheme").setup("nordic")
  --   end,
  --   disable = true,
  -- },

  -- Colorizer
  {
    "norcalli/nvim-colorizer.lua",
    config = function()
      require("colorizer").setup()
    end,
  },

  -- Better icons
  {
    "nvim-tree/nvim-web-devicons",
    config = function()
      require("nvim-web-devicons").setup({ default = true })
    end,
  },

  -- Vim tmux navigator
  "christoomey/vim-tmux-navigator",

  -- Git
  {
    "tpope/vim-fugitive",
    lazy = true,
    cmd = { "Git", "GBrowse", "Gdiffsplit", "Gvdiffsplit" },
    dependencies = {
      "tpope/vim-rhubarb",
      "idanarye/vim-merginal",
    },
  },

  -- Semantic highlighting
  -- {
  --   "m-demare/hlargs.nvim",
  --   config = function()
  --     require("plugins.hlargs").setup()
  --   end,
  --   disable = false,
  -- },

  -- Better Comment
  {
    "numToStr/Comment.nvim",
    keys = { { "gc", mode = { "n", "v" } }, { "gb", mode = { "n", "v" } } },
    config = function()
      local context_comment = require("ts_context_commentstring.integrations.comment_nvim").create_pre_hook()
      require("Comment").setup({
        pre_hook = function(ctx)
          -- .env has no parser. Comment.nvim's parser fallback fails on Nvim 0.12.
          if vim.bo.filetype == "env" then
            return "#%s"
          end
          return context_comment(ctx)
        end,
      })
    end,
    lazy = false,
    dependencies = { "JoosepAlviste/nvim-ts-context-commentstring" },
  },

  -- Better surround
  { "tpope/vim-surround", event = "InsertEnter" },

  -- Better vim motions
  { "folke/flash.nvim",   event = "VeryLazy",   opts = {} },

  -- Auto tag
  -- {
  --   "windwp/nvim-ts-autotag",
  --   dependencies = {
  --     "nvim-treesitter/nvim-treesitter",
  --   },
  --   event = "InsertEnter",
  --   config = function()
  --     require("nvim-ts-autotag").setup({ enable = true })
  --   end,
  -- },

  -- Trouble
  {
    "folke/trouble.nvim",
    cmd = { "TroubleToggle", "Trouble" },
    config = function()
      require("trouble").setup({
        modes = { diagnostics = { auto_close = true } },
      })
    end,
  },

  -- Rust
  -- {
  --   "simrat39/rust-tools.nvim",
  --   dependencies = { "nvim-lua/plenary.nvim", "rust-lang/rust.vim" },
  --   ft = { "rust" },
  --   config = function()
  --     require("rust-tools").setup({})
  --   end,
  -- },
  {
    "mrcjkb/rustaceanvim",
    version = "^4", -- Recommended
    ft = { "rust" },
  },

  -- Go
  {
    "ray-x/go.nvim",
    ft = { "go" },
    config = function()
      require("go").setup()
    end,
  },

  -- Debugging
  -- {
  --   "mfussenegger/nvim-dap",
  --   lazy = true,
  --   dependencies = {
  --     { "theHamsta/nvim-dap-virtual-text", module = { "nvim-dap-virtual-text" } },
  --     { "rcarriga/nvim-dap-ui",            module = { "dapui" } },
  --     { "mfussenegger/nvim-dap-python",    module = { "dap-python" } },
  --     "nvim-telescope/telescope-dap.nvim",
  --     { "leoluz/nvim-dap-go",                module = "dap-go" },
  --     { "jbyuki/one-small-step-for-vimkind", module = "osv" },
  --     { "mxsdev/nvim-dap-vscode-js",         module = { "dap-vscode-js" } },
  --     {
  --       "microsoft/vscode-js-debug",
  --       lazy = true,
  --       build = "npm install --legacy-peer-deps && npx gulp vsDebugServerBundle && mv dist out",
  --       enabled = true,
  --     },
  --   },
  --   config = function()
  --     require("plugins.dap").setup()
  --   end,
  --   enabled = true,
  -- },

  -- Code folding
  {
    "kevinhwang91/nvim-ufo",
    lazy = true,
    event = { "BufReadPre" },
    dependencies = {
      "kevinhwang91/promise-async",
      "promise-async",
    },
    config = function()
      require("ufo").setup({})
      vim.keymap.set("n", "zR", require("ufo").openAllFolds)
      vim.keymap.set("n", "zM", require("ufo").closeAllFolds)
    end,
  },

  -- Vimwiki
  "vimwiki/vimwiki",
  enabled = false,
  -- if is_bootstrap then
  -- 	print("Restart Neovim required after installation!")
  -- 	require("packer").sync()
  -- end
  -- -- Vim APM
  -- use({
  --   "ThePrimeagen/vim-apm",
  --   config = function()
  --     local apm = require("vim-apm")
  --     apm:setup({})
  --   end,
  -- })
  {
    "folke/todo-comments.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {},
  },
}
