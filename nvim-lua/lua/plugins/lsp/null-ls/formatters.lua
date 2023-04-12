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
    local buf = vim.api.nvim_get_current_buf()
    local ft = vim.bo[buf].filetype
    local have_nls = #require("null-ls.sources").get_available(ft, "NULL_LS_FORMATTING") > 0

    local view = vim.fn.winsaveview()
    vim.lsp.buf.format({
      async = true,
      filter = function(client)
        if have_nls then
          return client.name == "null-ls"
        end
        return client.name ~= "null-ls"
      end,
    })
    vim.fn.winrestview(view)
	end
end

function M.setup(client, buf)
	local filetype = vim.api.nvim_buf_get_option(buf, "filetype")
  -- disable semantic token
  -- client.server_capabilities.semanticTokensProvider = nil

	local enable = false
	if M.has_formatter(filetype) then
		enable = client.name == "null-ls"
	else
		enable = not (client.name == "null-ls")
	end

  if not enable then
    return
  end
  -- client.server_capabilities.documentFormattingProvider = enable
  -- client.server_capabilities.documentRangeFormattingProvider = enable
  -- if client.server_capabilities.documentFormattingProvider then
  -- 	local lsp_format_grp = vim.api.nvim_create_augroup("LspFormat", { clear = true })
  -- 	vim.api.nvim_create_autocmd("BufWritePre", {
  -- 		callback = function()
  -- 			vim.schedule(M.format)
  -- 		end,
  -- 		group = lsp_format_grp,
  -- 		buffer = buf,
  -- 	})
  -- end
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
