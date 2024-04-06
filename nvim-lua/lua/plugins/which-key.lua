--[[ # Linewise

`gcw` - Toggle from the current cursor position to the next word
`gc$` - Toggle from the current cursor position to the end of line
`gc}` - Toggle until the next blank line
`gc5j` - Toggle 5 lines after the current cursor position
`gc8k` - Toggle 8 lines before the current cursor position
`gcip` - Toggle inside of paragraph
`gca}` - Toggle around curly brackets

# Blockwise

`gb2}` - Toggle until the 2 next blank line
`gbaf` - Toggle comment around a function (w/ LSP/treesitter support)
`gbac` - Toggle comment around a class (w/ LSP/treesitter support)
--]]

return {
	"folke/which-key.nvim",
	event = "VimEnter",
	config = function()
		local icons = require("config.icons")

		local status, whichkey = pcall(require, "which-key")
		if not status then
			return
		end

		local conf = {
			window = {
				border = "single",    -- none, single, double, shadow
				position = "bottom",  -- bottom, top
				margin = { 1, 0, 1, 0 }, -- extra window margin [top, right, bottom, left]
				padding = { 2, 2, 2, 2 }, -- extra window padding [top, right, bottom, left]
				winblend = 0,
			},
			icons = {
				breadcrumb = icons.ui.DoubleChevronRight, -- symbol used in the command line area that shows your active key combo
				separator = icons.ui.BoldArrowRight,  -- symbol used between a key and it's label
				group = icons.ui.Plus,                -- symbol prepended to a group
			},
			popup_mappings = {
				scroll_down = "<c-d>", -- binding to scroll down inside the popup
				scroll_up = "<c-u>", -- binding to scroll up inside the popup
			},
			layout = {
				height = { min = 4, max = 25 }, -- min and max height of the columns
				width = { min = 20, max = 50 }, -- min and max width of the columns
				spacing = 3,                -- spacing between columns
				align = "left",             -- align columns left, center or right
			},
			show_help = true,
		}
		whichkey.setup(conf)

		local opts = {
			mode = "n",  -- Normal mode
			prefix = "<leader>",
			buffer = nil, -- Global mappings. Specify a buffer number for buffer local mappings
			silent = true, -- use `silent` when creating keymaps
			noremap = true, -- use `noremap` when creating keymaps
			nowait = false, -- use `nowait` when creating keymaps
		}

		local function normal_keymap()
			local mappings = {
				["w"] = { "<cmd>noa w<CR>", "Save Without Formatting" },
				["q"] = { "<cmd>q!<CR>", "Quit" },
				["v"] = { "<C-w>v", "Split Vertically" },
				["h"] = { "<C-w>s", "Split Horizontally" },
				["e"] = { "<cmd>NvimTreeToggle<CR>", "Explorer" },

				b = {
					name = "Buffer",
					w = { "<Cmd>bd!<Cr>", "Close Current buffer" },
					W = { "<Cmd>%bd|e#|bd#<Cr>", "Delete All Buffers" },
				},
				f = {
					name = "Find",
					b = { "<cmd>Telescope buffers<cr>", "List All Active Buffers" },
					c = { "<cmd>Telescope grep_string<cr>", "Find Text Under Cursor" },
					d = { "<cmd>lua require('utils.finder').find_dotfiles()<cr>", "Dotfiles" },
					-- f = { "<cmd>lua require('utils.finder').find_files()<cr>", "Files" }, -- Checks for git files first then filesystem
					f = { "<cmd>Telescope find_files<cr>", "Find Files" },
					g = { "<cmd>Telescope git_files<cr>", "Git Files" },
					h = { "<cmd>Telescope help_tags<cr>", "Help Tags" },
					s = { "<cmd>Telescope live_grep<cr>", "Search Text" },
					r = { "<cmd>Telescope file_browser<cr>", "File Broswer" },
					w = { "<cmd>Telescope current_buffer_fuzzy_find<cr>", "Find In Current Buffer" },
				},
				g = {
					name = "Git",
					s = { "<cmd>Neogit<CR>", "Status" },
				},
				-- Harpoon
				n = {
					name = "Navigation using Harpoon",
					a = { "<cmd>lua require('harpoon.mark').add_file()<cr>", "Add File" },
					c = { "<cmd>lua require('harpoon.cmd-ui').toggle_quick_menu()<cr>", "Command Menu" },
					m = { "<cmd>lua require('harpoon.ui').toggle_quick_menu()<cr>", "UI Menu" },
				},
				["1"] = { "<cmd>lua require('harpoon.ui').nav_file(1)<cr>", "File 1" },
				["2"] = { "<cmd>lua require('harpoon.ui').nav_file(2)<cr>", "File 2" },
				["3"] = { "<cmd>lua require('harpoon.ui').nav_file(3)<cr>", "File 3" },
				["4"] = { "<cmd>lua require('harpoon.ui').nav_file(4)<cr>", "File 4" },
				x = {
					name = "Project",
					p = { "<cmd>lua require'telescope'.extensions.project.project{}<cr>", "List" },
					s = { "<cmd>Telescope repo list<cr>", "Search" },
				},
				s = {
					name = "Search",
					b = { "<cmd>Telescope git_branches<cr>", "Checkout Branch" },
					c = { "<cmd>Telescope colorscheme<cr>", "Colorscheme" },
					H = { "<cmd>Telescope highlights<cr>", "Find Highlight Groups" },
					M = { "<cmd>Telescope man_pages<cr>", "Man Pages" },
					r = { "<cmd>Telescope oldfiles<cr>", "Open Recent File" },
					R = { "<cmd>Telescope registers<cr>", "Registers" },
					k = { "<cmd>Telescope keymaps<cr>", "Keymaps" },
					C = { "<cmd>Telescope commands<cr>", "Commands" },
					p = {
						"<cmd>lua require('telescope.builtin').colorscheme({enable_preview = true})<cr>",
						"Colorscheme with Preview",
					},
				},
				z = {
					name = "Packer",
					c = { "<cmd>PackerCompile<cr>", "Compile" },
					i = { "<cmd>PackerInstall<cr>", "Install" },
					s = { "<cmd>PackerSync<cr>", "Sync" },
					S = { "<cmd>PackerStatus<cr>", "Status" },
					u = { "<cmd>PackerUpdate<cr>", "Update" },
				},
			}
			whichkey.register(mappings, opts)
		end

		local function code_keymap()
			vim.cmd("autocmd FileType * lua CodeRunner()")

			function CodeRunner()
				local bufnr = vim.api.nvim_get_current_buf()
				local ft = vim.api.nvim_buf_get_option(bufnr, "filetype")
				local keymap = nil
				if ft == "python" then
					keymap = {
						name = "Code",
						r = { "<cmd>update<CR><cmd>exec '!python3' shellescape(@%, 1)<cr>", "Run" },
						m = { "<cmd>TermExec cmd='nodemon -e py %'<cr>", "Monitor" },
					}
				elseif ft == "lua" then
					keymap = {
						name = "Code",
						r = { "<cmd>luafile %<cr>", "Run" },
					}
				elseif ft == "rust" then
					keymap = {
						name = "Code",
						r = { "<cmd>Cargo run<cr>", "Run" },
					}
				elseif ft == "go" then
					keymap = {
						name = "Code",
						r = { "<cmd>GoRun<cr>", "Run" },
					}
				elseif ft == "typescript" or ft == "typescriptreact" then
					keymap = {
						name = "Code",
						o = { "<cmd>TSLspOrganize<cr>", "Organize" },
						r = { "<cmd>TSLspRenameFile<cr>", "Rename File" },
						i = { "<cmd>TSLspImportAll<cr>", "Import All" },
					}
				end

				if keymap ~= nil then
					whichkey.register(
						{ c = keymap },
						{ mode = "n", silent = true, noremap = true, buffer = bufnr, prefix = "<leader>" }
					)
				end
			end
		end
		normal_keymap()
		code_keymap()
	end
}
