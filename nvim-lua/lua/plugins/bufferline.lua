local M = {}

function M.setup()
  require("bufferline").setup({
    options = {
      numbers = "none",
      diagnostics = "nvim_lsp",
      separator_style = "thick",
      show_tab_indicators = true,
      show_buffer_close_icons = false,
      show_close_icons = false,
      color_icons = true,
      enforce_regular_tabs = false,
    },
  })
end

return M
