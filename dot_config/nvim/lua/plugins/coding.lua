return {
	-- Go forward/backward with square brackets
	{
		"nvim-mini/mini.bracketed",
		event = "BufReadPost",
		opts = {
			buffer = { suffix = "" },
			comment = { suffix = "" },
			diagnostic = { suffix = "" },
			file = { suffix = "" },
			window = { suffix = "" },
			quickfix = { suffix = "" },
			yank = { suffix = "" },
			treesitter = { suffix = "n" },
		},
	},

	-- Keep Ctrl-A for select-all, even after Dial loads.
	{ "monaqa/dial.nvim", optional = true, keys = { { "<C-a>", false } } },
	{
		"mfussenegger/nvim-dap",
		optional = true,
		keys = {
			{ "<leader>db", false },
			{ "<leader>da", false },
			{ "<F8>", "<cmd>DapToggleBreakpoint<cr>", desc = "Toggle Breakpoint" },
		},
	},
	{
		"kristijanhusak/vim-dadbod-ui",
		optional = true,
		keys = {
			{ "<leader>D", false },
			{ "<leader>db", "<cmd>DBUIToggle<cr>", desc = "Toggle DB UI" },
			{ "<leader>da", "<cmd>DBUIAddConnection<cr>", desc = "Add DB connection" },
		},
	},
}
