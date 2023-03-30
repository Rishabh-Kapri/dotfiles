local M = {}

local servers = {
	gopls = {},
	html = {},
	jsonls = {},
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
	tsserver = {
		disable_formatting = true,
		settings = {
			javascript = {
				inlayHints = {
					includeInlayEnumMemberValueHints = true,
					includeInlayFunctionLikeReturnTypeHints = true,
					includeInlayFunctionParameterTypeHints = true,
					includeInlayParameterNameHints = "all", -- 'none' | 'literals' | 'all';
					includeInlayParameterNameHintsWhenArgumentMatchesName = true,
					includeInlayPropertyDeclarationTypeHints = true,
					includeInlayVariableTypeHints = true,
				},
			},
			typescript = {
				inlayHints = {
					includeInlayEnumMemberValueHints = true,
					includeInlayFunctionLikeReturnTypeHints = true,
					includeInlayFunctionParameterTypeHints = true,
					includeInlayParameterNameHints = "all", -- 'none' | 'literals' | 'all';
					includeInlayParameterNameHintsWhenArgumentMatchesName = true,
					includeInlayPropertyDeclarationTypeHints = true,
					includeInlayVariableTypeHints = true,
				},
			},
		},
	},
	vimls = {},
	dockerls = {},
	yamlls = {},
	bashls = {},
	angularls = {},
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
	-- Enable completion triggered by <C-X><C-O>
	-- See `:help omnifunc` and `:help ins-completion` for more information.
	vim.api.nvim_buf_set_option(bufnr, "omnifunc", "v:lua.vim.lsp.omnifunc")

	-- Use LSP as the handler for formatexpr.
	-- See `:help formatexpr` for more information.
	vim.api.nvim_buf_set_option(0, "formatexpr", "v:lua.vim.lsp.formatexpr()")

	-- Configure key mappings
	require("plugins.lsp.keymaps").setup(client, bufnr)

	-- Configure formatting
	require("plugins.lsp.null-ls.formatters").setup(client, bufnr)

	local lsp_format_modifications = require("lsp-format-modifications")
	-- lsp_format_modifications.attach(client, bufnr, { format_on_save = false })

	-- Configure for typescript
	--if client.name == "tsserver" then
	--require("plugins.lsp.typescript").setup(client)
	--end
end

local capabilities = vim.lsp.protocol.make_client_capabilities()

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

function M.setup()
	-- require("utils").info(opts, "OPTS")
	-- null-ls
	require("plugins.lsp.null-ls").setup(opts)

	-- Installer
	require("plugins.lsp.mason").setup(servers, opts)
end

return M
