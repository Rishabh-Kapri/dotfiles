return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false,
  build = ":TSUpdate",
  dependencies = {
    {
      "nvim-treesitter/nvim-treesitter-textobjects",
      branch = "main",
      opts = {
        select = { lookahead = true },
        move = { set_jumps = true },
      },
    },
    { "windwp/nvim-ts-autotag", opts = {} },
    {
      "JoosepAlviste/nvim-ts-context-commentstring",
      init = function()
        vim.g.skip_ts_context_commentstring_module = true
      end,
      opts = { enable_autocmd = false },
    },
    { "nvim-treesitter/nvim-treesitter-context", opts = {} },
    -- This plugin still imports APIs removed from nvim-treesitter main.
    { "RRethy/nvim-treesitter-textsubjects", enabled = false },
    -- Angular support is now included upstream.
    { "nvim-treesitter/nvim-treesitter-angular", enabled = false },
  },
  config = function()
    local treesitter = require("nvim-treesitter")
    treesitter.setup({})
    vim.treesitter.language.register("bash", { "sh", "bash" })
    vim.treesitter.language.register("javascript", "javascriptreact")
    vim.treesitter.language.register("tsx", "typescriptreact")
    vim.treesitter.language.register("angular", "htmlangular")
    treesitter.install({
      "bash", "clojure", "dockerfile", "go", "html", "angular",
      "javascript", "json", "lua", "markdown", "markdown_inline",
      "ninja", "python", "query", "regex", "tsx", "typescript",
      "vim", "vimdoc", "yaml",
    })

    local function attach(bufnr)
      if not vim.api.nvim_buf_is_loaded(bufnr) or vim.bo[bufnr].buftype ~= "" then
        return
      end
      local lang = vim.treesitter.language.get_lang(vim.bo[bufnr].filetype)
      -- Installation is asynchronous; retry on buffer entry if not installed yet.
      if not lang or not vim.treesitter.language.add(lang) then
        return
      end
      vim.treesitter.start(bufnr, lang)
      vim.bo[bufnr].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
      if vim.bo[bufnr].filetype == "markdown" then
        vim.bo[bufnr].syntax = "markdown"
      end
    end
    vim.api.nvim_create_autocmd({ "FileType", "BufWinEnter" }, {
      group = vim.api.nvim_create_augroup("TreesitterFeatures", { clear = true }),
      callback = function(event)
        attach(event.buf)
      end,
    })
    attach(vim.api.nvim_get_current_buf())

    local selections = {
      aa = "@parameter.outer", ia = "@parameter.inner",
      af = "@function.outer", ["if"] = "@function.inner",
      ac = "@class.outer", ic = "@class.inner",
    }
    for key, capture in pairs(selections) do
      vim.keymap.set({ "x", "o" }, key, function()
        require("nvim-treesitter-textobjects.select").select_textobject(capture, "textobjects")
      end, { desc = "Select " .. capture })
    end

    local motions = {
      goto_next_start = { ["]m"] = "@function.outer", ["]]"] = "@class.outer" },
      goto_next_end = { ["]M"] = "@function.outer", ["]["] = "@class.outer" },
      goto_previous_start = { ["[m"] = "@function.outer", ["[["] = "@class.outer" },
      goto_previous_end = { ["[M"] = "@function.outer", ["[]"] = "@class.outer" },
    }
    -- Buffer-local maps take precedence over built-in filetype motions.
    local function map_motions(bufnr)
      for method, mappings in pairs(motions) do
        for key, capture in pairs(mappings) do
          vim.keymap.set({ "n", "x", "o" }, key, function()
            require("nvim-treesitter-textobjects.move")[method](capture, "textobjects")
          end, { buffer = bufnr, desc = method .. " " .. capture })
        end
      end
    end
    vim.api.nvim_create_autocmd("FileType", {
      group = "TreesitterFeatures",
      callback = function(event)
        map_motions(event.buf)
      end,
    })
    map_motions(vim.api.nvim_get_current_buf())

    for key, capture in pairs({ p = "@parameter.inner", f = "@function.outer", c = "@class.outer" }) do
      vim.keymap.set("n", "<leader>cx" .. key, function()
        require("nvim-treesitter-textobjects.swap").swap_next(capture)
      end, { desc = "Swap next " .. capture })
      vim.keymap.set("n", "<leader>cX" .. key, function()
        require("nvim-treesitter-textobjects.swap").swap_previous(capture)
      end, { desc = "Swap previous " .. capture })
    end

    -- Incremental selection was removed upstream. Flash provides node selection
    -- instead; its labels select ancestors directly rather than stepping scopes.
    vim.keymap.set({ "n", "x", "o" }, "gnn", function()
      require("flash").treesitter()
    end, { desc = "Select Tree-sitter node (Flash)" })
    -- Legacy grn/grc/grm and Textsubjects ./;/i;/, have no identical replacement.
    -- Folding remains managed by the existing nvim-ufo configuration.
  end,
}
