local api = vim.api

-- close windows with "q"
api.nvim_create_autocmd(
	"FileType",
	{ pattern = { "help", "startuptime", "qf", "lspinfo" }, command = [[nnoremap <buffer><silent> q :close<CR>]] }
)
api.nvim_create_autocmd("FileType", { pattern = { "man" }, command = [[nnoremap <buffer><silent> q :quit<CR>]] })

-- Highlight on yank
local yankGrp = api.nvim_create_augroup("YankHighlight", { clear = true })
api.nvim_create_autocmd("TextYankPost", {
	command = "silent! lua vim.highlight.on_yank()",
	group = yankGrp,
})

-- show cursor line only in active window
local cursorGrp = api.nvim_create_augroup("CursorLine", { clear = true })
api.nvim_create_autocmd({ "InsertLeave", "WinEnter" }, { pattern = "*", command = "set cursorline", group = cursorGrp })
api.nvim_create_autocmd(
	{ "InsertEnter", "WinLeave" },
	{ pattern = "*", command = "set nocursorline", group = cursorGrp }
)

-- hide matchparen on insert mode
-- local matchGroup = api.nvim_create_augroup("HideMatchParen", { clear = true })
-- api.nvim_create_autocmd("InsertEnter", { pattern = "*", command = "NoMatchParen", group = matchGroup })
-- api.nvim_create_autocmd("InsertLeave", { pattern = "*", command = "DoMatchParen", group = matchGroup })
