local M = {}

function M.setup()
  -- ↓ vim.fn.sign_define is deprecated in 0.10+
  -- Use vim.diagnostic.config signs table instead
  vim.diagnostic.config({
    signs = {
      text = {
        [vim.diagnostic.severity.ERROR] = "󰅚 ",
        [vim.diagnostic.severity.WARN]  = " ",
        [vim.diagnostic.severity.HINT]  = "󰌶 ",
        [vim.diagnostic.severity.INFO]  = " ",
      },
    },
    virtual_text = {
      severity = { min = vim.diagnostic.severity.ERROR },
    },
    underline          = true,
    update_in_insert   = false,
    severity_sort      = true,
    float = {
      focusable = true,
      style     = "minimal",
      border    = "rounded",
      source    = "always",
      header    = "",
      prefix    = "",
    },
  })

  vim.o.winborder = "rounded"
end

return M
