return {
  "nvim-mini/mini.nvim",
  version = false,
  config = function()
    require("mini.pick").setup()
    local opts = { noremap = true, silent = true }
    local keymap = vim.api.nvim_set_keymap
    local keymap_lua = vim.keymap.set
    keymap_lua("n", "<C-p>", "<cmd>Pick files tool='git'<cr>", vim.tbl_extend("force", opts, { desc = "Find files" }))
  end,
}
