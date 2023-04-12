
local M = {}

local null_ls_utils = require("plugins.lsp.null-ls.utils")

local method = require("null-ls").methods.DIAGNOSTICS

function M.list_registered(filetype)
	local registered_providers = null_ls_utils.list_registered_providers_names(filetype)
	return registered_providers[method] or {}
end

return M
