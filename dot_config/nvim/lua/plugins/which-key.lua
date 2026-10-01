return {
  "folke/which-key.nvim",
  event = "VimEnter",
  config = function()
    local icons = require("config.icons")
    local wk = require("which-key")

    wk.setup({
      delay = 300,
      icons = {
        breadcrumb = icons.ui.DoubleChevronRight,
        separator = icons.ui.BoldArrowRight,
        group = icons.ui.Plus,
      },
      win = {
        border = "single",
        padding = { 2, 2 },
      },
      layout = {
        width = { min = 20, max = 50 },
        spacing = 3,
        align = "left",
      },
      show_help = true,
    })

    -- ── Normal mode mappings (v2 uses wk.add()) ──────────────────────
    wk.add({
      -- Top-level
      { "<leader>w",  "<cmd>noa w<CR>",          desc = "Save Without Formatting" },
      { "<leader>q",  "<cmd>q!<CR>",             desc = "Quit" },
      { "<leader>v",  "<C-w>v",                  desc = "Split Vertically" },
      { "<leader>h",  "<C-w>s",                  desc = "Split Horizontally" },
      { "<leader>e",  "<cmd>NvimTreeToggle<CR>", desc = "Explorer" },

      -- Buffer
      { "<leader>b",  group = "Buffer" },
      { "<leader>bw", "<cmd>bd!<CR>",            desc = "Close Current Buffer" },
      { "<leader>bW", "<cmd>%bd|e#|bd#<CR>",     desc = "Delete All Buffers" },

      -- Main picker shortcuts are defined in plugins/mini.lua.
      { "<leader>f", group = "Find" },
      {
        "<leader>fw",
        function()
          MiniExtra.pickers.buf_lines({ scope = "current" })
        end,
        desc = "Find In Current Buffer",
      },
      {
        "<leader>f.",
        function()
          require("utils.finder").find_dotfiles()
        end,
        desc = "Dotfiles",
      },

      -- Git
      { "<leader>g",  group = "Git" },
      { "<leader>gs", "<cmd>Neogit<CR>", desc = "Status" },

      -- Harpoon
      { "<leader>n",  group = "Harpoon" },
      {
        "<leader>na",
        function()
          require("harpoon"):list():add()
        end,
        desc = "Add File",
      },
      {
        "<leader>nm",
        function()
          require("harpoon").ui:toggle_quick_menu(require("harpoon"):list())
        end,
        desc = "UI Menu",
      },
      {
        "<leader>1",
        function()
          require("harpoon"):list():select(1)
        end,
        desc = "Harpoon File 1",
      },
      {
        "<leader>2",
        function()
          require("harpoon"):list():select(2)
        end,
        desc = "Harpoon File 2",
      },
      {
        "<leader>3",
        function()
          require("harpoon"):list():select(3)
        end,
        desc = "Harpoon File 3",
      },
      {
        "<leader>4",
        function()
          require("harpoon"):list():select(4)
        end,
        desc = "Harpoon File 4",
      },

      -- Search (misc mini.pick pickers)
      { "<leader>s", group = "Search" },
      {
        "<leader>sb",
        function()
          MiniExtra.pickers.git_branches()
        end,
        desc = "Git Branches",
      },
      {
        "<leader>sc",
        function()
          MiniExtra.pickers.colorschemes()
        end,
        desc = "Colorscheme",
      },
      {
        "<leader>sH",
        function()
          MiniExtra.pickers.hl_groups()
        end,
        desc = "Highlight Groups",
      },
      {
        "<leader>sM",
        function()
          MiniExtra.pickers.manpages()
        end,
        desc = "Man Pages",
      },
      {
        "<leader>sr",
        function()
          MiniExtra.pickers.oldfiles()
        end,
        desc = "Recent Files",
      },
      {
        "<leader>sk",
        function()
          MiniExtra.pickers.keymaps()
        end,
        desc = "Keymaps",
      },
      {
        "<leader>sC",
        function()
          MiniExtra.pickers.commands()
        end,
        desc = "Commands",
      },
      {
        "<leader>sR",
        function()
          MiniExtra.pickers.registers()
        end,
        desc = "Registers",
      },
    })

    -- ── Filetype-specific code runner ────────────────────────────────
    local ft_keymaps = {
      python = {
        r = { "<cmd>update<CR><cmd>exec '!python3' shellescape(@%, 1)<CR>", "Run" },
        m = { "<cmd>TermExec cmd='nodemon -e py %'<CR>", "Monitor" },
      },
      lua = {
        r = { "<cmd>luafile %<CR>", "Run" },
      },
      rust = {
        r = { "<cmd>Cargo run<CR>", "Run" },
      },
      go = {
        r = { "<cmd>GoRun<CR>", "Run" },
      },
      typescript = {
        o = { "<cmd>TSLspOrganize<CR>", "Organize" },
        r = { "<cmd>TSLspRenameFile<CR>", "Rename File" },
        i = { "<cmd>TSLspImportAll<CR>", "Import All" },
      },
      typescriptreact = {
        o = { "<cmd>TSLspOrganize<CR>", "Organize" },
        r = { "<cmd>TSLspRenameFile<CR>", "Rename File" },
        i = { "<cmd>TSLspImportAll<CR>", "Import All" },
      },
    }

    vim.api.nvim_create_autocmd("FileType", {
      callback = function()
        local bufnr = vim.api.nvim_get_current_buf()
        local ft = vim.bo[bufnr].filetype -- ← replaces deprecated nvim_buf_get_option
        local keymap = ft_keymaps[ft]
        if not keymap then
          return
        end

        local entries = {}
        for key, val in pairs(keymap) do
          table.insert(entries, {
            "<leader>c" .. key,
            val[1],
            desc = val[2],
            buffer = bufnr,
          })
        end
        -- group label
        table.insert(entries, { "<leader>c", group = "Code", buffer = bufnr })
        wk.add(entries)
      end,
    })
  end,
}
