local M = {}

function M.setup(servers, opts)
  local lspconfig = require("lspconfig")
  local icons = require("config.icons")

  require("mason").setup({
    ui = {
      icons = {
        package_installed = "✓",
        package_pending = "➜",
        package_uninstalled = "✗",
      },
    },
  })

  require("mason-null-ls").setup({
    automatic_setup = true,
  })
  require("mason-tool-installer").setup({
    ensure_installed = {
      "black",
      "codelldb",
      -- "eslint_d",
      "gopls",
      "gofumpt",
      "goimports",
      "golangci-lint-langserver",
      "golangci-lint",
      "html",
      "isort",
      "prettierd",
      "pyright",
      "stylua",
      "shfmt",
      "shellcheck",
      "ts_ls",
    },
    auto_update = false,
    run_on_start = true,
  })

  require("mason-lspconfig").setup({
    automatic_enable = vim.tbl_keys(servers),
    ensure_installed = vim.tbl_keys(servers),
    automatic_installation = false,
  })
  local lsp_signature = require("lsp_signature")

  vim.lsp.config("*", {
    capabilities = opts.capabilities,
    on_attach = opts.on_attach,
  })

  vim.lsp.config.gopls = vim.tbl_deep_extend("force", opts, servers["gopls"] or {})
  vim.lsp.config.lua_ls = vim.tbl_deep_extend("force", opts, servers["lua_ls"] or {})
  vim.lsp.config.angularls = {
    filetypes = { "typescript", "html", "htmlangular" },
  }
  vim.lsp.config.ts_ls = {}

  local on_attach = function(client, bufnr)
    vim.bo[bufnr].omnifunc = "v:lua.vim.lsp.omnifunc"
    if client.server_capabilities.inlayHintProvider then
      vim.lsp.inlay_hint.enable(true)
    end
    lsp_signature.on_attach({}, bufnr)

    local map = require("utils.map")("lsp")
    map({
      desc = "Rename",
      key = "<leader>rn",
      action = vim.lsp.buf.rename,
    })
    map({
      desc = "Code action",
      key = "<leader>ca",
      action = vim.lsp.buf.code_action,
    })
    map({
      desc = "Go to definition",
      key = "gd",
      action = vim.lsp.buf.definition,
    })
    map({
      desc = "Find references",
      key = "gj",
      action = function()
        MiniExtra.pickers.lsp({ scope = "references" })
      end,
    })
    map({
      desc = "Go to implementation",
      key = "gi",
      action = function()
        MiniExtra.pickers.lsp({ scope = "implementation" })
      end,
    })
  end

  -- Package installation folder
  local install_root_dir = vim.fn.stdpath("data") .. "/mason"
  -- require("mason-lspconfig").setup_handlers({
  --   function(server_name)
  --     local opts = vim.tbl_deep_extend("force", options, servers[server_name] or {})
  --     lspconfig[server_name].setup({ opts })
  --   end,
  --   ["lua_ls"] = function()
  --     local opts = vim.tbl_deep_extend("force", options, servers["lua_ls"] or {})
  --     lspconfig.lua_ls.setup(opts)
  --   end,
  --   ["rust_analyzer"] = function()
  --     local opts = vim.tbl_deep_extend("force", options, servers["rust_analyzer"] or {})
  --
  --     -- DAP settings - https://github.com/simrat39/rust-tools.nvim#a-better-debugging-experience
  --     local extension_path = install_root_dir .. "/packages/codelldb/extension/"
  --     local codelldb_path = extension_path .. "adapter/codelldb"
  --     local liblldb_path = extension_path .. "lldb/lib/liblldb.so"
  --     -- require("rust-tools").setup({
  --     --   tools = {
  --     --     -- autoSetHints = false,
  --     --     -- executor = require("rust-tools/executors").toggleterm,
  --     --     hover_actions = { border = "solid" },
  --     --     on_initialized = function()
  --     --       vim.api.nvim_create_autocmd({ "BufWritePost", "BufEnter", "CursorHold", "InsertLeave" }, {
  --     --         pattern = { "*.rs" },
  --     --         callback = function()
  --     --           vim.lsp.codelens.refresh()
  --     --         end,
  --     --       })
  --     --     end,
  --     --   },
  --     --   server = opts,
  --     --   dap = {
  --     --     adapter = require("rust-tools.dap").get_codelldb_adapter(codelldb_path, liblldb_path),
  --     --   },
  --     -- })
  --   end,
  --   ["tsserver"] = function()
  --     local opts = vim.tbl_deep_extend("force", options, servers["tsserver"] or {})
  --     require("typescript").setup({
  --       disable_commands = false,
  --       debug = false,
  --       server = opts,
  --     })
  --   end,
  -- })
end

return M
