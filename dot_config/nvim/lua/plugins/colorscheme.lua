return {
	{ "catppuccin/nvim", name = "catppuccin", enabled = false },
	{ "folke/tokyonight.nvim", enabled = false },
	{
		"craftzdog/solarized-osaka.nvim",
		lazy = true,
		priority = 1000,
		opts = function()
			return {
				transparent = false,
			}
		end,
	},
}
