return {
  "navarasu/onedark.nvim",
  config = function()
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
}
