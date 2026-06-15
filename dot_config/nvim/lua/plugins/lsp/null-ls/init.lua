local M = {}

local null_ls_status, null_ls = pcall(require, "null-ls")
if not null_ls_status then
  return
end

local null_ls_utils = require("null-ls.utils")

local builtins = null_ls.builtins

local sources = {
  -- formatting
  builtins.formatting.prettierd.with({
    extra_filetypes = { "toml" },
    prefer_local = true,
    env = {
      PRETTIER_DEFAULT_CONFIG = vim.fn.expand("~/.config/nvim/utils/defaults/.prettierrc.json"),
    },
    extra_args = { "--single-quote", "--print-width 120", "--trailing-comma es5",
      "--html-whitespace-sensitivity ignore", "--bracket-same-line" },
  }),
  -- builtins.formatting.prettier,
  -- builtins.formatting.prettierd,
  builtins.formatting.shfmt,
  -- builtins.formatting.fixjson,
  builtins.formatting.black.with({ extra_args = { "--fast" } }),
  builtins.formatting.isort,
  builtins.formatting.stylua.with({ extra_args = { "--indent-type", "Spaces", "--indent-width", "2" } }),
  builtins.formatting.goimports,
  builtins.formatting.gofumpt,
  builtins.formatting.golines.with({
    extra_args = { "--max-len=120", "--base-formatter=gofumpt" },
  }),
  -- with_root_file(builtins.formatting.stylua, "stylua.toml"),

  -- diagnostics
  -- builtins.diagnostics.write_good,
  -- builtins.diagnostics.eslint_d.with({
  --   only_local = "node_modules/.bin",
  -- }),
  -- builtins.diagnostics.eslint_d,
  -- builtins.diagnostics.flake8,
  -- builtins.diagnostics.tsc,
  builtins.diagnostics.zsh,
  builtins.diagnostics.golangci_lint,

  -- code action
  builtins.code_actions.gitsigns,
  builtins.code_actions.gitrebase,
  -- builtins.code_actions.eslint_d,
  -- builtins.code_actions.eslint_d.with({
  --   only_local = "node_modules/.bin",
  -- }),
  -- builtins.code_actions.refactoring,

  -- hover
  -- builtins.hover.dictionary,
}

function M.setup(opts)
  null_ls.setup({
    debug = false,
    debounce = 150,
    save_after_format = false,
    sources = sources,
    on_attach = opts.on_attach,
    root_dir = null_ls_utils.root_pattern(".git"),
  })
end

return M
