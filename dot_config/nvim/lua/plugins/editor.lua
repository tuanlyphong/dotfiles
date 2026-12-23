return {
	{ "folke/flash.nvim", enabled = false },
	{ "stevearc/dressing.nvim", enabled = false },
	{
		"folke/snacks.nvim",
		opts = { picker = { enabled = true } },
		keys = {
			{ "<leader>fp", "<cmd>lua Snacks.picker.projects()<cr>", desc = "Projects" },
		},
	},

	{
		"nvim-mini/mini.hipatterns",
		opts = {
			highlighters = {
				hsl_color = {
					pattern = "hsla?%([%d.,%% /]+%)",
					group = function(_, match)
						local h, s, l = match:match("%(([%d.]+)[, ]+([%d.]+)%%?[, ]+([%d.]+)")
						h, s, l = tonumber(h), tonumber(s), tonumber(l)
						if h and s and l and h <= 360 and s <= 100 and l <= 100 then
							local hex = require("solarized-osaka.hsl").hslToHex(h, s, l)
							return MiniHipatterns.compute_hex_color_group(hex, "bg")
						end
					end,
				},
			},
		},
	},

	{
		"nvim-telescope/telescope.nvim",
		dependencies = { "nvim-telescope/telescope-file-browser.nvim" },
		keys = {
			{
				"<leader>fP",
				function()
					require("telescope.builtin").find_files({ cwd = require("lazy.core.config").options.root })
				end,
				desc = "Find Plugin File",
			},
			{ ";f", "<cmd>Telescope find_files<cr>", desc = "Find Files (cwd)" },
			{
				";r",
				function()
					require("telescope.builtin").live_grep({ additional_args = { "--hidden", "-g", "!.git" } })
				end,
				desc = "Grep Including Hidden Files (cwd)",
			},
			{ "\\\\", "<cmd>Telescope buffers<cr>", desc = "Buffers" },
			{ ";t", "<cmd>Telescope help_tags<cr>", desc = "Help Tags" },
			{ ";;", "<cmd>Telescope resume<cr>", desc = "Resume Telescope" },
			{ ";e", "<cmd>Telescope diagnostics<cr>", desc = "Diagnostics" },
			{ ";s", "<cmd>Telescope treesitter<cr>", desc = "Tree-sitter Symbols" },
			{
				"sf",
				function()
					require("telescope").extensions.file_browser.file_browser({
						cwd = vim.fn.expand("%:p:h"),
						respect_gitignore = false,
						hidden = true,
						grouped = true,
						previewer = false,
						initial_mode = "normal",
						layout_config = { height = 40 },
					})
				end,
				desc = "Browse Current File's Directory",
			},
		},
		opts = {
			defaults = {
				wrap_results = true,
				layout_strategy = "horizontal",
				layout_config = { prompt_position = "top" },
				sorting_strategy = "ascending",
				winblend = 0,
			},
			pickers = {
				diagnostics = {
					theme = "ivy",
					initial_mode = "normal",
					layout_config = { preview_cutoff = 9999 },
				},
			},
		},
		config = function(_, opts)
			local actions = require("telescope.actions")
			local browser = require("telescope._extensions.file_browser.actions")
			local function move_ten(action)
				return function(buf)
					for _ = 1, 10 do
						action(buf)
					end
				end
			end

			opts.extensions = opts.extensions or {}
			opts.extensions.file_browser = {
				theme = "dropdown",
				mappings = {
					n = {
						N = browser.create,
						h = browser.goto_parent_dir,
						["/"] = function()
							vim.cmd.startinsert()
						end,
						["<C-u>"] = move_ten(actions.move_selection_previous),
						["<C-d>"] = move_ten(actions.move_selection_next),
						["<PageUp>"] = actions.preview_scrolling_up,
						["<PageDown>"] = actions.preview_scrolling_down,
					},
				},
			}
			local telescope = require("telescope")
			telescope.setup(opts)
			telescope.load_extension("file_browser")
		end,
	},
}
