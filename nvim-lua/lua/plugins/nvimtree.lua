return {
	"nvim-tree/nvim-tree.lua",
	dependencies = {
		"nvim-tree/nvim-web-devicons"
	},
	config = function()
		local nvim_tree = require("nvim-tree")
		local function my_on_attach(bufnr)
			local api = require "nvim-tree.api"
			local node = require "nvim-tree.node"

			local function opts(desc)
				return { desc = "nvim-tree: " .. desc, buffer = bufnr, noremap = true, silent = true, nowait = true }
			end

			-- default mappings
			api.config.mappings.default_on_attach(bufnr)

			-- custom mappings
			vim.keymap.set("n", "h", api.node.open.horizontal(), opts("Open horizontal"))
			vim.keymap.set("n", "v", api.node.open.vertical(), opts("Open vertical"))
			vim.keymap.set('n', '?', api.tree.toggle_help, opts('Help'))
		end
		nvim_tree.setup({
			-- on_attach = my_on_attach,
			disable_netrw = false,
			hijack_netrw = true,
			respect_buf_cwd = true,
			update_focused_file = {
				enable = true,
				update_cwd = true,
			},
			update_cwd = true,
			renderer = {
				root_folder_modifier = ":t",
				icons = {
					webdev_colors = true,
					show = {
						git = true,
						folder = true,
						file = true,
						folder_arrow = true,
					},
					glyphs = {
						default = "",
						symlink = "",
						folder = {
							arrow_open = "",
							arrow_closed = "",
							default = "",
							open = "",
							empty = "",
							empty_open = "",
							symlink = "",
							symlink_open = "",
						},
						git = {
							unstaged = "",
							staged = "S",
							unmerged = "",
							renamed = "➜",
							untracked = "U",
							deleted = "",
							ignored = "◌",
						},
					},
				},
				highlight_git = true,
				group_empty = false,
			},
			sort_by = "case_sensitive",
			diagnostics = {
				enable = true,
				show_on_dirs = true,
				icons = {
					hint = "󰌶",
					info = "",
					warning = "",
					error = "",
				},
			},
			view = {
				width = 30,
				side = "left",
				-- hide_root_folder = false,
				adaptive_size = "true",
			},
			actions = {
				open_file = {
					window_picker = {
						enable = false,
					},
				},
			},
			filters = {
				dotfiles = false,
			},
			log = {
				enable = false,
				truncate = true,
				types = {
					all = false,
					config = false,
					copy_paste = false,
					dev = true,
					diagnostics = false,
					git = false,
					profile = false,
					watcher = false,
				},
			},
		})
		-- vim.g.nvim_tree_respect_buf_cwd = 1
	end
}
