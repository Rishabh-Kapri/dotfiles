local M = {}

function M.setup()
	-- Diagnostic signs
	local diagnostic_signs = {
		{ name = "DiagnosticSignError", text = "󰅚 " },
		{ name = "DiagnosticSignWarn", text = " " },
		{ name = "DiagnosticSignHint", text = "󰌶 " },
		{ name = "DiagnosticSignInfo", text = " " },
	}
	for _, sign in ipairs(diagnostic_signs) do
		vim.fn.sign_define(sign.name, { texthl = sign.name, text = sign.text, numhl = sign.name })
	end

  -- vim.cmd [[autocmd! ColorScheme * highlight NormalFloat guibg=#1f2335]]
  -- vim.cmd [[autocmd! ColorScheme * highlight FloatBorder guifg=white guibg=#1f2335]]

	-- LSP handlers configuration
	local lsp = {
		float = {
			focusable = true,
			style = "minimal",
			border = "rounded",
			silent = true, -- See: https://github.com/neovim/neovim/blob/master/runtime/lua/vim/lsp/handlers.lua#L358
		},
		diagnostic = {
			-- virtual_text = true,
			-- virtual_text = { spacing = 4, prefix = "●" },
			virtual_text = {
				severity = {
					min = vim.diagnostic.severity.ERROR,
				},
			},
			signs = {
				active = diagnostic_signs,
			},
			underline = true,
			update_in_insert = false,
			severity_sort = true,
			float = {
				focusable = true,
				style = "minimal",
				border = "rounded",
				source = "always",
				header = "",
				prefix = "",
			},
		},
	}

	-- Diagnostic configuration
	vim.diagnostic.config(lsp.diagnostic)

	-- Hover configuration
	vim.lsp.handlers["textDocument/hover"] = vim.lsp.with(vim.lsp.handlers.hover, lsp.float)

	-- Signature help configuration
	vim.lsp.handlers["textDocument/signatureHelp"] = vim.lsp.with(vim.lsp.handlers.signature_help, lsp.float)
end

return M
