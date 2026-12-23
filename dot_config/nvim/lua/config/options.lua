vim.opt.title = true
vim.opt.cmdheight = 0
vim.opt.scrolloff = 10
vim.opt.inccommand = "split"
vim.opt.breakindent = true
vim.opt.wildignore:append({ "*/node_modules/*" })
vim.opt.splitkeep = "cursor"
vim.opt.mouse = ""

vim.filetype.add({
	filename = {
		Podfile = "ruby",
		["compose.yaml"] = "yaml.docker-compose",
		["compose.yml"] = "yaml.docker-compose",
		["docker-compose.yaml"] = "yaml.docker-compose",
		["docker-compose.yml"] = "yaml.docker-compose",
	},
})
