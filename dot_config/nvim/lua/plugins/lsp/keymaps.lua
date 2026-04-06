local M = {}

local function keymappings(client, bufnr)
  local wk = require("which-key")
  local map = vim.keymap.set -- ↓ use vim.keymap.set consistently
  local opts = { noremap = true, silent = true, buffer = bufnr }

  -- Navigation (no picker needed)
  map("n", "K", "<cmd>Lspsaga hover_doc<CR>", vim.tbl_extend("force", opts, { desc = "Hover Doc" }))
  map("n", "gd", vim.lsp.buf.definition, vim.tbl_extend("force", opts, { desc = "Goto Definition" }))
  map("n", "gD", "<cmd>Lspsaga peek_definition<CR>", vim.tbl_extend("force", opts, { desc = "Peek Definition" }))
  map("n", "gt", vim.lsp.buf.type_definition, vim.tbl_extend("force", opts, { desc = "Type Definition" }))
  map("n", "[d", function()
    vim.diagnostic.jump({ count = -1 })
  end, vim.tbl_extend("force", opts, { desc = "Prev Diagnostic" }))
  map("n", "]d", function()
    vim.diagnostic.jump({ count = 1 })
  end, vim.tbl_extend("force", opts, { desc = "Next Diagnostic" }))
  map("n", "[e", function()
    vim.diagnostic.jump({ count = -1, severity = vim.diagnostic.severity.ERROR })
  end, vim.tbl_extend("force", opts, { desc = "Prev Error" }))
  map("n", "]e", function()
    vim.diagnostic.jump({ count = 1, severity = vim.diagnostic.severity.ERROR })
  end, vim.tbl_extend("force", opts, { desc = "Next Error" }))

  -- Which-key group (v2 API) ↓ replaced whichkey.register with wk.add
  local entries = {
    { "<leader>l",  group = "LSP",           buffer = bufnr },
    { "<leader>la", vim.lsp.buf.code_action, desc = "Code Action", buffer = bufnr },
    {
      "<leader>ld",
      function()
        MiniExtra.pickers.diagnostic()
      end,
      desc = "Diagnostics",
      buffer = bufnr,
    },
    {
      "<leader>lD",
      "<cmd>lua require('plugins.lsp').toggle_diagnostics()<CR>",
      desc = "Toggle Diagnostics",
      buffer = bufnr,
    },
    { "<leader>lh", "<cmd>Lspsaga lsp_finder<CR>", desc = "LSP Finder",      buffer = bufnr },
    { "<leader>li", "<cmd>LspInfo<CR>",            desc = "LSP Info",        buffer = bufnr },
    { "<leader>ll", vim.lsp.codelens.run,          desc = "CodeLens Action", buffer = bufnr },
    { "<leader>ln", vim.lsp.buf.rename,            desc = "Rename",          buffer = bufnr },
    {
      "<leader>lr",
      function()
        MiniExtra.pickers.lsp({ scope = "references" })
      end,
      desc = "References",
      buffer = bufnr,
    },
    { "<leader>lR", "<cmd>Trouble lsp_references toggle<CR>", desc = "Trouble References",    buffer = bufnr }, -- ↓ Trouble v3 API
    {
      "<leader>ls",
      function()
        MiniExtra.pickers.lsp({ scope = "document_symbol" })
      end,
      desc = "Document Symbols",
      buffer = bufnr,
    },
    {
      "<leader>lt",
      "<cmd>Trouble diagnostics toggle filter.buf=0<CR>",
      desc = "Trouble Buffer Diagnostics",
      buffer = bufnr,
    }, -- ↓ Trouble v3 API
    { "<leader>ly", vim.diagnostic.open_float,                desc = "Show Line Diagnostics", buffer = bufnr },
    {
      "gi",
      function()
        MiniExtra.pickers.lsp({ scope = "implementation" })
      end,
      desc = "Implementations",
      buffer = bufnr,
    },
  }

  if client.server_capabilities.documentFormattingProvider then
    table.insert(entries, {
      "<leader>lf",
      function()
        vim.lsp.buf.format({ async = true })
      end,
      desc = "Format File",
      buffer = bufnr,
    })
  end

  wk.add(entries)
end

function M.setup(client, bufnr)
  keymappings(client, bufnr)
end

return M
