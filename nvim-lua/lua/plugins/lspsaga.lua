return {
	"glepnir/lspsaga.nvim",
	cmd = { "Lspsaga" },
	config = function()
		require("lspsaga").setup({
			symbol_in_winbar = {
				in_custom = false,
			},
		})
	end,
	enabled = true,
}
