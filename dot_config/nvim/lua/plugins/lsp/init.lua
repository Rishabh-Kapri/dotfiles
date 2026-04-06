return {
  "neovim/nvim-lspconfig",
  dependencies = {
    "williamboman/mason.nvim",
    "williamboman/mason-lspconfig.nvim",
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    "jay-babu/mason-null-ls.nvim",
    {
      "folke/lazydev.nvim",
      ft = "lua",
      opts = {},
    },
    "RRethy/vim-illuminate",
    "nvimtools/none-ls.nvim",
    "b0o/schemastore.nvim",
    -- ↓ typescript.nvim is abandoned, replaced with typescript-tools
    { "pmizio/typescript-tools.nvim", dependencies = { "nvim-lua/plenary.nvim" } },
    "zbirenbaum/neodim",
    "ray-x/lsp_signature.nvim",
  },
  config = function()
    local M = {}

    local servers = {
      gopls = {
        settings = {
          gopls = {
            gofumpt = true,
            usePlaceholders = false,
            semanticTokens = false,
            ["ui.inlayhint.hints"] = {
              assignVariableTypes = true,
              compositeLiteralFields = true,
              compositeLiteralTypes = false,
              constantValues = true,
              functionTypeParameters = true,
              parameterNames = true,
              rangeVariableTypes = true,
            },
          },
        },
      },
      html = {},
      jsonls = {
        settings = {
          json = { schemas = require("schemastore").json.schemas() },
        },
      },
      rust_analyzer = {
        settings = {
          ["rust-analyzer"] = {
            cargo = { allFeatures = true },
            checkOnSave = {
              command = "clippy",
              extraArgs = { "--no-deps" },
            },
          },
        },
      },
      lua_ls = {
        -- lazydev.nvim handles workspace/runtime config — keep this minimal
        settings = {
          Lua = {
            diagnostics = { globals = { "vim" } },
            workspace = { checkThirdParty = false },
            completion = { callSnippet = "Replace" },
            telemetry = { enable = false },
            hint = { enable = true },
          },
        },
      },
      vimls = {},
      dockerls = {},
      yamlls = {
        settings = {
          yaml = {
            hover = true,
            completion = true,
            validate = true,
            schemas = require("schemastore").yaml.schemas(), -- use yaml schemas, not json
          },
        },
      },
      bashls = {},
      angularls = {},
      eslint = {},
      ts_ls = {},
      pyright = {
        settings = {
          python = {
            analysis = {
              autoImportCompletions = true,
              typeCheckingMode = "off",
              autoSearchPaths = true,
              useLibraryCodeForTypes = true,
              diagnosticMode = "openFilesOnly",
            },
          },
        },
      },
      clojure_lsp = {},
    }

    function M.on_attach(client, bufnr)
      local caps = client.server_capabilities

      -- ↓ typo fixed: documentFormatttingProvider → documentFormattingProvider
      if caps.documentFormattingProvider then
        vim.bo[bufnr].omnifunc = "v:lua.vim.lsp.omnifunc"
        vim.bo[bufnr].formatexpr = "v:lua.vim.lsp.formatexpr()"
      end

      -- illuminate: highlight references of word under cursor
      require("illuminate").on_attach(client)

      require("plugins.lsp.keymaps").setup(client, bufnr)
      require("plugins.lsp.null-ls.formatters").setup(client, bufnr)
    end

    local capabilities = vim.lsp.protocol.make_client_capabilities()
    capabilities.textDocument.completion.completionItem.snippetSupport = true
    capabilities.textDocument.foldingRange = {
      dynamicRegistration = false,
      lineFoldingOnly = true,
    }
    M.capabilities = require("cmp_nvim_lsp").default_capabilities(capabilities)

    local opts = {
      on_attach = M.on_attach,
      capabilities = M.capabilities,
      -- ↓ flags.debounce_text_changes is deprecated in nvim 0.10+
    }

    require("plugins.lsp.handlers").setup()

    local diagnostics_active = true
    function M.toggle_diagnostics()
      diagnostics_active = not diagnostics_active
      if diagnostics_active then
        vim.diagnostic.show()
      else
        vim.diagnostic.hide()
      end
    end

    require("plugins.lsp.null-ls").setup(opts)
    require("plugins.lsp.mason").setup(servers, opts)
  end,
}
