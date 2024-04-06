return {
	"RRethy/vim-illuminate",
  event = "BufReadPre",
	config = function()
		local api = vim.api
		require("illuminate").configure({
			filetypes_denylist = {
				"dirvish",
				"fugitive",
				"alpha",
				"NvimTree",
				"packer",
				"Trouble",
				"Outline",
				"toggleterm",
				"TelescopePrompt",
			},
		})
		api.nvim_set_hl(0, "IlluminatedWordText", { link = "Visual" })
		api.nvim_set_hl(0, "IlluminatedWordRead", { link = "Visual" })
		api.nvim_set_hl(0, "IlluminatedWordWrite", { link = "Visual" })
	end
}
