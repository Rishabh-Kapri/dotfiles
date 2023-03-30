local M = {}

function M.setup()
	-- Indicate first time installation
	local packer_bootstrap = false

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
			packer_bootstrap = fn.system({
				"git",
				"clone",
				"--depth",
				"1",
				"https://github.com/wbthomason/packer.nvim",
				install_path,
			})
			vim.cmd([[packadd packer.nvim]])
		end
		-- Checks for write event on plugins.lua file and sources the file
		vim.cmd([[
      augroup packer_user_config
        autocmd!
        autocmd BufWritePost plugins.lua source <afile> | PackerCompile
      augroup end
    ]])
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
				require("onedark").setup({
					style = "darker",
				})
				vim.cmd("colorscheme onedark")
			end,
		})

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

		-- WhichKey
		use({
			"folke/which-key.nvim",
			event = "VimEnter",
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
				{ "nvim-treesitter/nvim-treesitter-context", event = "BufReadPre", disable = true },
			},
		})
		-- Semantic highlighting
		use({
			"m-demare/hlargs.nvim",
			config = function()
				require("plugins.hlargs").setup()
			end,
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
			"onsails/lspkind-nvim",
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
				-- "hrsh7th/cmp-calc",
				-- "f3fora/cmp-spell",
				-- "hrsh7th/cmp-emoji",
				{
					"L3MON4D3/LuaSnip",
					wants = "friendly-snippets",
					config = function()
						require("plugins.luasnip").setup()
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
				"jose-elias-alvarez/typescript.nvim",
				{
					"zbirenbaum/neodim",
					config = function()
						require("plugins.neodim").setup()
					end,
				},
				{
					"joechrisellis/lsp-format-modifications.nvim",
				},
				-- "ray-x/lsp_signature.nvim",
			},
		})

		-- Lspsaga
		use({
			"glepnir/lspsaga.nvim",
			cmd = { "Lspsaga" },
			config = function()
				require("plugins.lspsaga").setup()
			end,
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

		if packer_bootstrap then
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
