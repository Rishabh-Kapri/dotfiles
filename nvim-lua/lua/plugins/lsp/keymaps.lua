local M = {}

local status, whichkey = pcall(require, "which-key")
if not status then
	return
end

local keymap = vim.api.nvim_set_keymap
local buf_keymap = vim.api.nvim_buf_set_keymap

local function keymappings(client, bufnr)
	local opts = { noremap = true, silent = true }

	-- Key mappings
	-- buf_keymap(bufnr, "n", "K", "<cmd>Lspsaga hover_doc<CR>", opts)
	buf_keymap(bufnr, "n", "K", "<cmd>lua vim.lsp.buf.hover()<CR>", opts)
	keymap("n", "gd", "<cmd>lua vim.lsp.buf.definition()<CR>", opts)
	-- keymap("n", "gD", "<cmd>Lspsaga peek_definition<CR>", opts)
	keymap("n", "gi", "<cmd>Telescope lsp_implementations<CR>", opts)
	keymap("n", "gt", "<cmd>lua vim.lsp.buf.type_definition()<CR>", opts)
	keymap("n", "[d", "<cmd>lua vim.diagnostic.goto_prev()<CR>", opts)
	keymap("n", "]d", "<cmd>lua vim.diagnostic.goto_next()<CR>", opts)
	keymap("n", "[e", "<cmd>lua vim.diagnostic.goto_prev({severity = vim.diagnostic.severity.ERROR})<CR>", opts)
	keymap("n", "]e", "<cmd>lua vim.diagnostic.goto_next({severity = vim.diagnostic.severity.ERROR})<CR>", opts)

	-- Whichkey
	local keymap_l = {
		l = {
			name = "LSP",
			a = { "<cmd>lua vim.lsp.buf.code_action()<CR>", "Code Action" },
			-- a = { "<cmd>Lspsaga code_action<CR>", "Code Action" },
			d = { "<cmd>lua require('telescope.builtin').diagnostics()<CR>", "Diagnostics" },
			D = { "<cmd>lua require('plugins.lsp').toggle_diagnostics()<CR>", "Toggle Inline Diagnostics" },
			h = { "<cmd>Lspsaga lsp_finder<CR>" },
			i = { "<cmd>LspInfo<CR>", "Lsp Info" },
			l = { "<cmd>lua vim.lsp.codelens.run()<CR>", "CodeLens Action" },
			n = { "<cmd>lua vim.lsp.buf.rename()<CR>", "Rename" },
			q = { "<cmd>lua vim.diagnostic.open_float()<CR>", "Show Line Diagnostics" },
			r = { "<cmd>lua require('telescope.builtin').lsp_references()<CR>", "References" },
			R = { "<cmd>Trouble lsp_references<cr>", "Trouble References" },
			s = { "<cmd>lua require('telescope.builtin').lsp_document_symbols()<CR>", "Document Symbols" },
			t = { "<cmd>TroubleToggle document_diagnostics<CR>", "Trouble" },
		},
	}
	if client.server_capabilities.documentFormattingProvider then
		keymap_l.l.f = { "<cmd>lua vim.lsp.buf.format()<CR>", "Format Document" }
	end

	-- local keymap_g = {
	--  name = "Goto",
	--  d = { "<Cmd>lua vim.lsp.buf.definition()<CR>", "Definition" },
	--  D = { "<Cmd>lua vim.lsp.buf.declaration()<CR>", "Declaration" },
	--  s = { "<cmd>lua vim.lsp.buf.signature_help()<CR>", "Signature Help" },
	--  I = { "<cmd>lua vim.lsp.buf.implementation()<CR>", "Goto Implementation" },
	--  t = { "<cmd>lua vim.lsp.buf.type_definition()<CR>", "Goto Type Definition" },
	-- }
	whichkey.register(keymap_l, { buffer = bufnr, prefix = "<leader>" })
	-- whichkey.register(keymap_g, { buffer = bufnr, prefix = "g" })
end

function M.setup(client, bufnr)
	keymappings(client, bufnr)
end

return M
