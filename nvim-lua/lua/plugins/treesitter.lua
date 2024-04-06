return {
	"nvim-treesitter/nvim-treesitter",
	build = ":TSUpdate",
	dependencies = {
		{ "nvim-treesitter/nvim-treesitter-textobjects" },
		{ "windwp/nvim-ts-autotag",                      event = "InsertEnter" },
		{ "JoosepAlviste/nvim-ts-context-commentstring", event = "BufReadPre" },
		{ "p00f/nvim-ts-rainbow",                        event = "BufReadPre", enabled = false },
		{ "RRethy/nvim-treesitter-textsubjects",         event = "BufReadPre" },
		{ "nvim-treesitter/nvim-treesitter-context",     enabled = true },
		{ "nvim-treesitter/nvim-treesitter-angular" },
	},
	config = function()
		local swap_next, swap_prev = (function()
			local swap_objects = {
				p = "@parameter.inner",
				f = "@function.outer",
				c = "@class.outer",
			}

			local n, p = {}, {}
			for key, obj in pairs(swap_objects) do
				n[string.format("<leader>cx%s", key)] = obj
				p[string.format("<leader>cX%s", key)] = obj
			end

			return n, p
		end)()
		local configs = require("nvim-treesitter.configs")
		configs.setup({
			sync_install = false,
			ensure_installed = {
				"bash",
				"dockerfile",
				"go",
				"html",
				"lua",
				"markdown",
				"markdown_inline",
				"org",
				"query",
				"regex",
				"latex",
				"vim",
        "vimdoc",
				"yaml",
			},
			highlight = { enable = true, additional_vim_regex_highlighting = { "org", "markdown" } },
			indent = { enable = true, disable = { "python" } },
			incremental_selection = {
				enable = true,
				keymaps = {
					init_selection = "gnn",
					node_incremental = "grn",
					scope_incremental = "grc",
					node_decremental = "grm",
				},
			},
			-- nvim-treesitter-textsubjects
			textsubjects = {
				enable = true,
				prev_selection = ",", -- (Optional) keymap to select the previous selection
				keymaps = {
					["."] = "textsubjects-smart",
					[";"] = "textsubjects-container-outer",
					["i;"] = "textsubjects-container-inner",
				},
			},

			-- textobject
			textobjects = {
				select = {
					enable = true,
					lookahead = true, -- Automatically jump forward to textobj, similar to targets.vim
					keymaps = {
						-- You can use the capture groups defined in textobjects.scm
						["aa"] = "@parameter.outer",
						["ia"] = "@parameter.inner",
						["af"] = "@function.outer",
						["if"] = "@function.inner",
						["ac"] = "@class.outer",
						["ic"] = "@class.inner",
					},
				},
				move = {
					enable = true,
					set_jumps = true, -- whether to set jumps in the jumplist
					goto_next_start = {
						["]m"] = "@function.outer",
						["]]"] = "@class.outer",
					},
					goto_next_end = {
						["]M"] = "@function.outer",
						["]["] = "@class.outer",
					},
					goto_previous_start = {
						["[m"] = "@function.outer",
						["[["] = "@class.outer",
					},
					goto_previous_end = {
						["[M"] = "@function.outer",
						["[]"] = "@class.outer",
					},
				},
				swap = {
					enable = true,
					swap_next = swap_next,
					swap_previous = swap_prev,
				},
			},
			matchup = {
				enable = true,
			},
			endwise = {
				enable = true,
			},
			autotag = {
				enable = true,
			},
		})
		vim.g.skip_ts_context_commentstring_module = true
	end
}
