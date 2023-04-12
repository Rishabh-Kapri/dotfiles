local status_ok, nvim_tree = pcall(require, "nvim-tree")
if not status_ok then
	return
end

local config_status_ok, nvim_tree_config = pcall(require, "nvim-tree.config")
if not config_status_ok then
	return
end

local tree_cb = nvim_tree_config.nvim_tree_callback

local M = {}

function M.setup()
	nvim_tree.setup({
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
				hint = "",
				info = "",
				warning = "",
				error = "",
			},
		},
		view = {
			width = 30,
			side = "left",
			hide_root_folder = false,
			adaptive_size = "true",
			mappings = {
				list = {
					{ key = { "l", "<CR>", "o" }, cb = tree_cb("edit") },
					{ key = "h", cb = tree_cb("close_node") },
					{ key = "v", cb = tree_cb("vsplit") },
					{ key = "C", cb = tree_cb("cd") },
				},
			},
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

return M
