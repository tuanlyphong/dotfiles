return {
	"stevearc/aerial.nvim",
	keys = {
		{ "gz", "<cmd>AerialToggle!<CR>", desc = "Aerial Toggle" },
		{ "]y", "<cmd>AerialNext<CR>", desc = "Next Symbol" },
		{ "[y", "<cmd>AerialPrev<CR>", desc = "Previous Symbol" },
	},
	opts = {
		layout = {
			min_width = 28,
			default_direction = "right",
			placement = "edge",
			resize_to_content = true,
		},

		attach_mode = "window",

		filter_kind = false,
		highlight_on_hover = true,
		manage_folds = true,

		guides = {
			mid_item = "├─",
			last_item = "└─",
		},

		keymaps = {
			["o"] = "actions.jump",
			["l"] = "actions.jump",
			["v"] = "actions.jump_vsplit",
			["s"] = "actions.jump_split",
		},

		icons = {
			Class = "󰠱 ",
			Method = "󰆧 ",
			Module = "󰏗 ",
			Namespace = "󰌗 ",
			Package = "󰏗 ",
			Property = "󰜢 ",
			Struct = "󰙅 ",
			Field = "󰜢 ",
		},
	},
}
