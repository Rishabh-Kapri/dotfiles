return {
  "nvimdev/lspsaga.nvim",
  config = function()
    require("lspsaga").setup({
      lightbulb = {
        enable = false,
      },
      ui = {
        code_action = "",
      },
      symbol_in_winbar = {
        enable = false,
      },
    })
  end,
  enabled = true,
}
