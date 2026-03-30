return {
  "neovim/nvim-lspconfig",
  dependencies = {
    --"williamboman/nvim-lsp-installer",
    "williamboman/mason.nvim",
    "williamboman/mason-lspconfig.nvim",
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    "jay-babu/mason-null-ls.nvim",
    {
      "folke/lazydev.nvim",
      ft = "lua", -- only load on lua files
      opts = {},
    },
    "RRethy/vim-illuminate",
    "nvimtools/none-ls.nvim",
    -- {
    --   "j-hui/fidget.nvim",
    --   config = function()
    --     require("fidget").setup({})
    --   end,
    -- },
    "b0o/schemastore.nvim",
    "jose-elias-alvarez/typescript.nvim",
    "zbirenbaum/neodim",
    "joechrisellis/lsp-format-modifications.nvim",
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
          json = {
            schemas = require("schemastore").json.schemas(),
          },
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
        settings = {
          Lua = {
            runtime = {
              -- Tell the language server which version of Lua you're using (most likely LuaJIT in the case of Neovim)
              version = "LuaJIT",
              -- Setup your lua path
              path = vim.split(package.path, ";"),
            },
            diagnostics = {
              -- Get the language server to recognize the 'vim' global
              globals = { "vim", "packer_plugins" },
            },
            workspace = {
              checkThirdParty = false,
            },
            completion = { callSnippet = "Replace" },
            telemetry = { enable = false },
            hint = { enable = false },
          },
        },
      },
      -- tsserver = {
      --   disable_formatting = true,
      --   settings = {
      --     javascript = {
      --       inlayHints = {
      --         includeInlayEnumMemberValueHints = true,
      --         includeInlayFunctionLikeReturnTypeHints = true,
      --         includeInlayFunctionParameterTypeHints = true,
      --         includeInlayParameterNameHints = "all", -- 'none' | 'literals' | 'all';
      --         includeInlayParameterNameHintsWhenArgumentMatchesName = true,
      --         includeInlayPropertyDeclarationTypeHints = true,
      --         includeInlayVariableTypeHints = true,
      --       },
      --     },
      --     typescript = {
      --       inlayHints = {
      --         includeInlayEnumMemberValueHints = true,
      --         includeInlayFunctionLikeReturnTypeHints = true,
      --         includeInlayFunctionParameterTypeHints = true,
      --         includeInlayParameterNameHints = "all", -- 'none' | 'literals' | 'all';
      --         includeInlayParameterNameHintsWhenArgumentMatchesName = true,
      --         includeInlayPropertyDeclarationTypeHints = true,
      --         includeInlayVariableTypeHints = true,
      --       },
      --     },
      --   },
      -- },
      vimls = {},
      dockerls = {},
      yamlls = {
        schemastore = {
          enable = true,
        },
        settings = {
          yaml = {
            hover = true,
            completion = true,
            validate = true,
            schemas = require("schemastore").json.schemas(),
          },
        },
      },
      bashls = {},
      angularls = {},
      eslint = {},
      ts_ls = {},
      -- pylsp = {},
      pyright = {
        settings = {
          python = {
            analysis = {
              autoImportCompletions = true,
              typeCheckingMode = "off",
              autoSearchPaths = true,
              useLibraryCodeForTypes = true,
              diagnosticMode = "openFilesOnly",
              stubPath = vim.fn.stdpath("data") .. "/lazy/python-type-stubs/stubs",
            },
          },
        },
      },
      clojure_lsp = {},
    }

    --[[
local lsp_signature = require("lsp_signature")
lsp_signature.setup {
  bind = true,
  handler_opts = {
    border = "rounded",
  },
}
--]]
    function M.on_attach(client, bufnr)
      local caps = client.server_capabilities
      -- if client.name == "gopls" and not caps.semanticTokensProvider then
      --   local semantic = client.config.capabilities.textDocument.semanticTokens
      --   client.server_capabilities.semanticTokensProvider = {
      --     full = true,
      --     legend = {
      --       tokenTypes = semantic.tokenTypes,
      --       tokenModifiers = semantic.tokenModifiers,
      --     },
      --     range = true,
      --   }
      -- end

      -- Enable completion triggered by <C-X><C-O>
      -- See `:help omnifunc` and `:help ins-completion` for more information.
      if caps.documentFormatttingProvider then
        vim.bo[bufnr].omnifunc = "v:lua.vim.lsp.omnifunc"
      end

      -- Use LSP as the handler for formatexpr.
      -- See `:help formatexpr` for more information.
      if caps.documentFormatttingProvider then
        vim.bo[bufnr].formatexpr = "v:lua.vim.lsp.formatexpr()"
      end

      -- Configure key mappings
      require("plugins.lsp.keymaps").setup(client, bufnr)

      -- Configure formatting
      require("plugins.lsp.null-ls.formatters").setup(client, bufnr)

      -- local lsp_format_modifications = require("lsp-format-modifications")
      -- lsp_format_modifications.attach(client, bufnr, { format_on_save = true })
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
      flags = {
        debounce_text_changes = 150,
      },
    }

    -- Setup LSP handler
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

    -- require("utils").info(opts, "OPTS")
    -- null-ls
    require("plugins.lsp.null-ls").setup(opts)

    -- Installer
    require("plugins.lsp.mason").setup(servers, opts)
  end,
}
