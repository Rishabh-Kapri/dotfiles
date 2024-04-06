local M = {}

local function one_dark_pro_setup()
	local onedarkpro = require("onedarkpro")
	local helpers = require("onedarkpro.helpers")
	local colors = helpers.get_colors("onedark")
	colors = {
		bg = "#1f2329",
		fg = "#a0a8b7",
		red = "#e55561",
		orange = "#cc9057",
		yellow = "#e2b86b",
		green = "#8ebd6b",
		purple = "#bf68d9",
		blue = "#4fa6ed",
		cyan = "#48b0bd",
		gray = "#535965",
	}
	local hlgroups = {
		-- onedarkpro -> treesitter.lua plugin
		TSInclude = { fg = colors.purple, style = "NONE" },
		TSTypeBuiltin = { fg = colors.yellow },
		TSConstBuiltin = { fg = colors.purple },
		TSConstructor = { fg = colors.yellow },
		TSRepeat = { style = "NONE" },
		TSFuncMacro = { fg = colors.blue },
		TSParameterReference = { fg = colors.red },

		-- onedarkpro -> theme.lua
		Include = { fg = colors.purple },
		Function = { fg = colors.blue },
		Operator = { fg = colors.fg },
		Macro = { fg = colors.blue },
		Special = { fg = colors.fg },
		Structure = { fg = colors.purple },
		Identifier = { fg = colors.red },
		Typedef = { fg = colors.purple },
		Constant = { fg = colors.orange },
	}

	onedarkpro.setup({
		colors = colors,
		highlights = hlgroups,
	})
	vim.cmd("colorscheme onedark")
end

local function one_dark_setup()
	local onedark = require("onedark")
	local highlights = {
		-- TelescopeBorder = {
		-- 	fg = "#1f2228",
		-- 	bg = "#1f2228",
		-- },
		TelescopePromptBorder = {
			fg = "#262a31",
			bg = "#262a31",
		},
		TelescopePromptCounter = { fg = "#abb2bf" },
		TelescopePromptNormal = { fg = "#abb2bf", bg = "#262a31" },
		TelescopePromptPrefix = {
			fg = "#c678dd",
			bg = "#262a31",
		},
		TelescopePromptTitle = {
			fg = "#262a31",
			bg = "#c678dd",
		},
		TelescopePreviewTitle = {
			fg = "#1f2228",
			bg = "#98c379",
		},
		TelescopeResultsTitle = {
			fg = "#1f2228",
			bg = "#1f2228",
		},
		TelescopeMatching = { fg = "#61afef" },
		TelescopeNormal = { bg = "#1f2228" },
		TelescopeSelection = { bg = "#16181d" },
		TelescopePreviewNormal = { bg = "#1a1d22" },
		TelescopePreviewBorder = { fg = "#1a1d22", bg = "#1a1d22" },
		TelescopeResultsBorder = { fg = "#1f2228" },
		TelescopeSelectionCaret = { fg = "Yellow" },

		-- onedarkpro -> treesitter.lua plugin
		-- TSInclude = { fg = "$purple", style = "NONE" },
		-- TSTypeBuiltin = { fg = "$yellow" },
		-- TSConstBuiltin = { fg = "$purple" },
		-- TSConstructor = { fg = "$yellow" },
		-- TSRepeat = { style = "NONE" },
		-- TSFuncMacro = { fg = "$blue" },
		-- TSParameterReference = { fg = "$red" },
		--
		-- -- onedarkpro -> theme.lua
		-- Include = { fg = "$purple" },
		-- Function = { fg = "$blue" },
		-- Operator = { fg = "$fg" },
		-- Macro = { fg = "$blue" },
		-- Special = { fg = "$fg" },
		-- Structure = { fg = "$purple" },
		-- Identifier = { fg = "$red" },
		-- Typedef = { fg = "$purple" },
		-- Constant = { fg = "$orange" },
		Operator = { fg = "$purple" },
		TSOperator = { fg = "$purple" },
		["@operator"] = "$purple",
	}
	onedark.setup({
		style = "warmer",
		transparent = false,
		term_colors = true,
		toggle_style_key = "<leader>t",
		-- colors = {},
		-- highlights = highlights
	})
	onedark.load()
end

local function sonokai_setup()
	vim.g.sonokai_better_performance = 1
	vim.g.sonokai_transparent_background = 0
	vim.cmd([[
    let g:sonokai_colors_override = {'fg': ['#d2d2d2', 255], 'yellow': ['#ffd85b', 220], 'green': ['#a9dc76', 148], 'blue': ['#78dce8', 81]} 
  ]])
	vim.cmd.colorscheme([[sonokai]])
end

local function nordic_setup()
  require("nordic").load()
end
-- theme should match the setup function names
function M.setup(theme)
	if theme == "one_dark_pro" then
		one_dark_pro_setup()
	elseif theme == "one_dark" then
		one_dark_setup()
	elseif theme == "sonokai" then
		sonokai_setup()
  elseif theme == "nordic" then
    nordic_setup()
	end
end

return M
