return {
	-- HTTP client — test REST endpoints from .http files
	{
		"rest-nvim/rest.nvim",
		ft = { "http" },
		config = function()
			-- :Rest last in 714d551 waits for curl outside a coroutine.
			local request = require("rest-nvim.request")
			request.run_last = require("nio").create(request.run_last)
		end,
		keys = {
			{ "<leader>rr", "<cmd>Rest run<cr>", ft = "http", desc = "Run HTTP request" },
			{ "<leader>rl", "<cmd>Rest last<cr>", ft = "http", desc = "Re-run last request" },
		},
	},
}
