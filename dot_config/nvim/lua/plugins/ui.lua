return {
	-- messages, cmdline and the popupmenu
	{
		"folke/noice.nvim",
		opts = function(_, opts)
			table.insert(opts.routes, {
				filter = {
					event = "notify",
					find = "No information available",
				},
				opts = { skip = true },
			})
			opts.commands = opts.commands or {}
			opts.commands.all = {
				view = "split",
				opts = { enter = true, format = "details" },
				filter = {},
			}

			vim.api.nvim_create_autocmd("FileType", {
				pattern = "markdown",
				callback = function(event)
					vim.schedule(function()
						require("noice.text.markdown").keys(event.buf)
					end)
				end,
			})

			opts.presets.lsp_doc_border = true
		end,
	},

	-- buffer line
	{
		"akinsho/bufferline.nvim",
		keys = {
			{ "<Tab>", "<Cmd>BufferLineCycleNext<CR>", desc = "Next tab" },
			{ "<S-Tab>", "<Cmd>BufferLineCyclePrev<CR>", desc = "Prev tab" },
		},
		opts = {
			options = {
				mode = "tabs",
				show_buffer_close_icons = false,
				show_close_icon = false,
			},
		},
	},

	-- filename
	{
		"b0o/incline.nvim",
		dependencies = { "craftzdog/solarized-osaka.nvim" },
		event = "BufReadPre",
		config = function()
			local colors = require("solarized-osaka.colors").setup()
			require("incline").setup({
				highlight = {
					groups = {
						InclineNormal = { guibg = colors.magenta500, guifg = colors.base04 },
						InclineNormalNC = { guifg = colors.violet500, guibg = colors.base03 },
					},
				},
				window = { margin = { vertical = 0, horizontal = 1 } },
				hide = {
					cursorline = true,
				},
				render = function(props)
					local filename = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(props.buf), ":t")
					local icon, group = require("mini.icons").get("file", filename)
					if vim.bo[props.buf].modified then
						filename = "[+] " .. filename
					end
					return { { icon, group = group }, " ", filename }
				end,
			})
		end,
	},

	-- statusline
	{
		"nvim-lualine/lualine.nvim",
		opts = function(_, opts)
			opts.sections.lualine_c[4] = {
				LazyVim.lualine.pretty_path({
					length = 0,
					relative = "cwd",
					modified_hl = "MatchParen",
					directory_hl = "",
					filename_hl = "Bold",
					modified_sign = "",
					readonly_icon = " 󰌾 ",
				}),
			}
		end,
	},

	{
		"nvimdev/dashboard-nvim",
		opts = function(_, opts)
			table.insert(opts.config.center, 3, {
				key = "P",
				key_format = "  %s",
				icon = " ",
				desc = ("%-43s"):format(" Projects"),
				action = "lua Snacks.picker.projects()",
			})
			local logo = [[


███████╗██╗   ██╗██╗   ██╗██╗   ██╗██╗  ██╗ █████╗ 
██╔════╝██║   ██║╚██╗ ██╔╝██║   ██║██║ ██╔╝██╔══██╗
█████╗  ██║   ██║ ╚████╔╝ ██║   ██║█████╔╝ ███████║
██╔══╝  ██║   ██║  ╚██╔╝  ██║   ██║██╔═██╗ ██╔══██║
██║     ╚██████╔╝   ██║   ╚██████╔╝██║  ██╗██║  ██║
╚═╝      ╚═════╝    ╚═╝    ╚═════╝ ╚═╝  ╚═╝╚═╝  ╚═╝
                                                   

    ]]

			logo = string.rep("\n", 8) .. logo .. "\n\n"
			opts.config.header = vim.split(logo, "\n")
		end,
	},
}
