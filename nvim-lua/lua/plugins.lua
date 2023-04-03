local M = {}

function M.setup()
	-- Indicate first time installation
	local is_bootstrap = false

	-- packer.nvim configuration
	local conf = {
		profile = {
			enable = true,
			threshold = 0, -- the amount in ms that a plugin's load time must be over for it to be included in the profile
		},
		display = {
			open_fn = function()
				return require("packer.util").float({ border = "rounded" })
			end,
		},
	}

	-- Check if packer.nvim is installed
	-- Run PackerCompile if there are changes in this file
	local function packer_init()
		local fn = vim.fn
		local install_path = fn.stdpath("data") .. "/site/pack/packer/start/packer.nvim"
		if fn.empty(fn.glob(install_path)) > 0 then
			fn.system({
				"git",
				"clone",
				"--depth",
				"1",
				"https://github.com/wbthomason/packer.nvim",
				install_path,
			})
			is_bootstrap = true
			vim.cmd([[packadd packer.nvim]])
		end
		-- Run PackerCompile if there are changes in this file
		-- vim.cmd "autocmd BufWritePost plugins.lua source <afile> | PackerCompile"
		local packer_grp = vim.api.nvim_create_augroup("packer_user_config", { clear = true })
		vim.api.nvim_create_autocmd({ "BufWritePost" }, {
			pattern = vim.fn.expand("~/home/.config/nvim"),
			command = "source <afile> | PackerCompile",
			group = packer_grp,
		})
	end

	-- Plugins
	local function plugins(use)
		use({ "wbthomason/packer.nvim" })

		-- Load only when require
		use({ "nvim-lua/plenary.nvim", module = "plenary" })

		-- Notification
		use({
			"rcarriga/nvim-notify",
			event = "VimEnter",
			config = function()
				vim.notify = require("notify")
			end,
		})

		-- Colorscheme
		use({
			"navarasu/onedark.nvim",
			config = function()
				require("plugins.colorscheme").setup("one_dark")
			end,
			disable = false,
		})
		use({
			"olimorris/onedarkpro.nvim",
			config = function()
				require("plugins.colorscheme").setup("one_dark_pro")
			end,
			disable = true,
		})
		use({
			"rebelot/kanagawa.nvim",
			config = function()
				require("plugins.colorscheme").setup()
			end,
			disable = true,
		})
		use({
			"sainnhe/sonokai",
			config = function()
				require("plugins.colorscheme").setup("sonokai")
			end,
			disable = true,
		})
		use({
			"sainnhe/everforest",
			config = function()
				vim.g.everforest_better_performance = 1
				vim.cmd.colorscheme([[everforest]])
			end,
			disable = true,
		})
		-- use({
		-- 	"ful1e5/onedark.nvim",
		-- 	config = function()
		-- 		require("onedark").setup()
		-- 	end,
		--     disable = false,
		-- })

		-- Colorizer
		use({
			"norcalli/nvim-colorizer.lua",
			config = function()
				require("colorizer").setup()
			end,
		})

		-- Better icons
		use({
			"nvim-tree/nvim-web-devicons",
			module = "nvim-web-devicons",
			config = function()
				require("nvim-web-devicons").setup({ default = true })
			end,
		})

		-- Startup screen
		use({
			"goolord/alpha-nvim",
			config = function()
				require("plugins.alpha").setup()
			end,
		})

		-- Vim tmux navigator
		use({
			"christoomey/vim-tmux-navigator",
		})

		-- Git
		use({
			"TimUntersberger/neogit",
			requires = "nvim-lua/plenary.nvim",
			config = function()
				require("plugins.neogit").setup()
			end,
		})
		use({
			"lewis6991/gitsigns.nvim",
			event = "BufReadPre",
			requires = { "nvim-lua/plenary.nvim" },
			config = function()
				require("plugins.gitsigns").setup()
			end,
		})
		use({
			"tpope/vim-fugitive",
			opt = true,
			cmd = { "Git", "GBrowse", "Gdiffsplit", "Gvdiffsplit" },
			requires = {
				"tpope/vim-rhubarb",
				"idanarye/vim-merginal",
			},
		})

		-- WhichKey
		use({
			"folke/which-key.nvim",
			event = "VimEnter",
      module = { "which-key" },
			config = function()
				require("plugins.which-key").setup()
			end,
		})

		-- Indentline
		use({
			"lukas-reineke/indent-blankline.nvim",
			event = "BufReadPre",
			config = function()
				require("plugins.indentblankline").setup()
			end,
		})

		-- Statusline
		use({
			"nvim-lualine/lualine.nvim",
			after = "nvim-treesitter",
			event = "VimEnter",
			config = function()
				require("plugins.lualine").setup()
			end,
			wants = "nvim-web-devicons",
		})

		-- Treesitter
		use({
			"nvim-treesitter/nvim-treesitter",
			-- opt = true,
			-- event = "BufReadPre",
			run = ":TSUpdate",
			config = function()
				require("plugins.treesitter").setup()
			end,
			requires = {
				{ "nvim-treesitter/nvim-treesitter-textobjects" },
				{ "windwp/nvim-ts-autotag", event = "InsertEnter" },
				{ "JoosepAlviste/nvim-ts-context-commentstring", event = "BufReadPre" },
				{ "p00f/nvim-ts-rainbow", event = "BufReadPre", disable = true },
				{ "RRethy/nvim-treesitter-textsubjects", event = "BufReadPre" },
				{ "nvim-treesitter/nvim-treesitter-context", disable = false },
				{ "nvim-treesitter/nvim-treesitter-angular" },
			},
		})
		-- Semantic highlighting
		use({
			"m-demare/hlargs.nvim",
			config = function()
				require("plugins.hlargs").setup()
			end,
			disable = false,
		})

		-- Telescope
		use({
			"nvim-telescope/telescope.nvim",
			opt = true,
			config = function()
				require("plugins.telescope").setup()
			end,
			cmd = { "Telescope" },
			module = "telescope",
			keys = { "<leader>f", "<leader>s" },
			wants = {
				"plenary.nvim",
				"popup.nvim",
				"telescope-fzf-native.nvim",
				"telescope-project.nvim",
				"telescope-repo.nvim",
				"telescope-file-browser.nvim",
				"project.nvim",
				-- "trouble.nvim",
			},
			requires = {
				"nvim-lua/popup.nvim",
				"nvim-lua/plenary.nvim",
				{ "nvim-telescope/telescope-fzf-native.nvim", run = "make" },
				"nvim-telescope/telescope-project.nvim",
				"cljoly/telescope-repo.nvim",
				"nvim-telescope/telescope-file-browser.nvim",
				{
					"ahmedkhalf/project.nvim",
					config = function()
						require("project_nvim").setup({})
					end,
				},
			},
		})

		-- File Explorer
		use({
			"nvim-tree/nvim-tree.lua",
			wants = "nvim-web-devicons",
			-- cmd = { "NvimTreeToggle", "NvimTreeClose" },
			-- module = "nvim-tree",
			config = function()
				require("plugins.nvimtree").setup()
			end,
		})

		-- Bufferline
		use({
			"akinsho/nvim-bufferline.lua",
			event = "BufReadPre",
			wants = "nvim-web-devicons",
			config = function()
				require("plugins.bufferline").setup()
			end,
		})

		-- Better Comment
		use({
			"numToStr/Comment.nvim",
			keys = { "gc", "gcc", "gbc" },
			config = function()
				require("Comment").setup({})
			end,
		})

		-- Better surround
		use({ "tpope/vim-surround", event = "InsertEnter" })

		-- Better vim motions
		use({
			"phaazon/hop.nvim",
			branch = "v2",
			cmd = { "HopWord", "HopChar1" },
			config = function()
				require("hop").setup({})
			end,
		})
		use({
			"ggandor/lightspeed.nvim",
			keys = { "s", "S", "f", "F", "t", "T" },
			config = function()
				require("lightspeed").setup({})
			end,
		})

		-- Completion
		use({
			"ms-jpq/coq_nvim",
			branch = "coq",
			event = "InsertEnter",
			opt = true,
			run = ":COQdeps",
			config = function()
				require("plugins.coq").setup()
			end,
			requires = {
				{ "ms-jpq/coq.artifacts", branch = "artifacts" },
				{ "ms-jpq/coq.thirdparty", branch = "3p", module = "coq_3p" },
			},
			disable = true,
		})

		use({
			"hrsh7th/nvim-cmp",
			event = "InsertEnter",
			opt = true,
			config = function()
				require("plugins.cmp").setup()
			end,
			wants = { "LuaSnip" },
			requires = {
				"hrsh7th/cmp-buffer",
				"hrsh7th/cmp-path",
				"hrsh7th/cmp-nvim-lua",
				"ray-x/cmp-treesitter",
				"hrsh7th/cmp-cmdline",
				"saadparwaiz1/cmp_luasnip",
				"hrsh7th/cmp-nvim-lsp",
				"hrsh7th/cmp-nvim-lsp-signature-help",
				{ "onsails/lspkind-nvim", module = { "lspkind" } },
				-- "hrsh7th/cmp-calc",
				-- "f3fora/cmp-spell",
				-- "hrsh7th/cmp-emoji",
				{
					"L3MON4D3/LuaSnip",
					wants = "friendly-snippets",
					config = function()
						require("plugins.snip").setup()
					end,
				},
				"rafamadriz/friendly-snippets",
			},
			disable = false,
		})

		-- Auto pairs
		use({
			"windwp/nvim-autopairs",
			after = "nvim-treesitter",
			module = { "nvim-autopairs.completion.cmp", "nvim-autopairs" },
			config = function()
				require("plugins.autopairs").setup()
			end,
		})

		-- Auto tag
		use({
			"windwp/nvim-ts-autotag",
			after = "nvim-treesitter",
			event = "InsertEnter",
			config = function()
				require("nvim-ts-autotag").setup({ enable = true })
			end,
		})

		-- LSP
		use({
			"neovim/nvim-lspconfig",
			opt = true,
			event = "BufReadPre",
			-- after = { "cmp-nvim-lsp", "nvim-lsp-installer", "lsp_signature.nvim", "lua-dev.nvim" },
			wants = {
				-- "nvim-lsp-installer",
				"mason.nvim",
				"mason-lspconfig.nvim",
				"mason-tool-installer.nvim",
				"cmp-nvim-lsp",
				"neodev.nvim",
				"vim-illuminate",
				"null-ls.nvim",
				"typescript.nvim",
			},
			config = function()
				require("plugins.lsp.init").setup()
			end,
			requires = {
				--"williamboman/nvim-lsp-installer",
				"williamboman/mason.nvim",
				"williamboman/mason-lspconfig.nvim",
				"WhoIsSethDaniel/mason-tool-installer.nvim",
				"folke/neodev.nvim",
				{
					"RRethy/vim-illuminate",
					config = function()
						require("plugins.illuminate").setup()
					end,
				},
				"jose-elias-alvarez/null-ls.nvim",
				--[[
				{
					"j-hui/fidget.nvim",
					config = function()
						require("fidget").setup({})
					end,
					disable = true,
				},
        --]]
				{ "b0o/schemastore.nvim", module = { "schemastore" } },
				"jose-elias-alvarez/typescript.nvim",
				{
					"zbirenbaum/neodim",
					config = function()
						require("plugins.neodim").setup()
					end,
					disable = true,
				},
				{
					"joechrisellis/lsp-format-modifications.nvim",
				},
				-- "ray-x/lsp_signature.nvim",
			},
		})

		-- Trouble
		use({
			"folke/trouble.nvim",
			cmd = { "TroubleToggle", "Trouble" },
			module = { "trouble.providers.telescope" },
			config = function()
				require("trouble").setup({
					use_diagnostic_signs = true,
				})
			end,
		})

		-- Lspsaga
		use({
			"glepnir/lspsaga.nvim",
			cmd = { "Lspsaga" },
			config = function()
				require("plugins.lspsaga").setup()
			end,
			disable = true,
		})

		-- Rust
		use({
			"simrat39/rust-tools.nvim",
			requires = { "nvim-lua/plenary.nvim", "rust-lang/rust.vim" },
			module = "rust-tools",
			ft = { "rust" },
			config = function()
				require("rust-tools").setup({})
			end,
		})

		-- Go
		use({
			"ray-x/go.nvim",
			ft = { "go" },
			config = function()
				require("go").setup()
			end,
		})

		-- Debugging
		use({
			"mfussenegger/nvim-dap",
			opt = true,
			module = { "dap" },
			requires = {
				{ "theHamsta/nvim-dap-virtual-text", module = { "nvim-dap-virtual-text" } },
				{ "rcarriga/nvim-dap-ui", module = { "dapui" } },
				{ "mfussenegger/nvim-dap-python", module = { "dap-python" } },
				"nvim-telescope/telescope-dap.nvim",
				{ "leoluz/nvim-dap-go", module = "dap-go" },
				{ "jbyuki/one-small-step-for-vimkind", module = "osv" },
				{ "mxsdev/nvim-dap-vscode-js", module = { "dap-vscode-js" } },
				{
					"microsoft/vscode-js-debug",
					opt = true,
					run = "npm install --legacy-peer-deps && npm run compile",
					disable = false,
				},
			},
			config = function()
				require("plugins.dap").setup()
			end,
			disable = false,
		})

		-- Code folding
		use({
			"kevinhwang91/nvim-ufo",
			opt = true,
			event = { "BufReadPre" },
			wants = { "promise-async" },
			requires = "kevinhwang91/promise-async",
			config = function()
				require("ufo").setup({ })
				vim.keymap.set("n", "zR", require("ufo").openAllFolds)
				vim.keymap.set("n", "zM", require("ufo").closeAllFolds)
			end,
		})

		if is_bootstrap then
			print("Restart Neovim required after installation!")
			require("packer").sync()
		end
	end

	packer_init()

	local packer = require("packer")
	packer.init(conf)
	packer.startup(plugins)
end

return M
