local M = {}

local utils = require("utils")
local null_ls_utils = require("plugins.lsp.null-ls.utils")
local null_ls_sources = require("null-ls.sources")

local method = require("null-ls").methods.FORMATTING

M.autoformat = true

function M.toggle()
	M.autoformat = not M.autoformat
	if M.autoformat then
		utils.info("Enabled format on save", "Formatting")
	else
		utils.warn("Disabled format on save", "Formatting")
	end
end

function M.format()
	if M.autoformat then
		vim.lsp.buf.format()
	end
end

function M.setup(client, buf)
	local filetype = vim.api.nvim_buf_get_option(buf, "filetype")

	local enable = false
	if M.has_formatter(filetype) then
		enable = client.name == "null-ls"
	else
		enable = not (client.name == "null-ls")
	end

	client.server_capabilities.documentFormattingProvider = enable
	client.server_capabilities.documentRangeFormattingProvider = enable
	if client.server_capabilities.documentFormattingProvider then
		vim.cmd([[
      augroup LspFormat
        autocmd! * <buffer>
        autocmd BufWritePre <buffer> lua require("plugins.lsp.null-ls.formatters").format()
      augroup END
    ]])
	end
end

function M.has_formatter(filetype)
	local available = null_ls_sources.get_available(filetype, method)
	return #available > 0
end

function M.list_registered(filetype)
	local registered_providers = null_ls_utils.list_registered_providers_names(filetype)
	return registered_providers[method] or {}
end

function M.list_supported(filetype)
	local supported_formatters = null_ls_sources.get_supported(filetype, "formatting")
	table.sort(supported_formatters)
	return supported_formatters
end

return M

--[[
{
  codeActionProvider = {
    resolveProvider = false
  },
  completionProvider = {
    allCommitCharacters = {},
    completionItem = {
      labelDetailsSupport = true
    },
    resolveProvider = false,
    triggerCharacters = { ".", ":", "-" }
  },
  documentFormattingProvider = true,
  documentRangeFormattingProvider = true,
  executeCommandProvider = true,
  hoverProvider = true,
  textDocumentSync = {
    change = 1,
    openClose = true,
    save = {
      includeText = true
    }
  }
}
--]]
