-- Run from the dotfiles root: nvim --clean -l .tests/nvim-hsl.lua
local convert = dofile("dot_config/nvim/lua/craftzdog/hsl.lua").replaceHexWithHSL

for input, expected in pairs({
	["#fff; #FF0000; #00ff00; #00f"] = "hsl(0, 0%, 100%); hsl(0, 100%, 50%); hsl(120, 100%, 50%); hsl(240, 100%, 50%)",
	["#0000 #33669980"] = "hsla(0, 0%, 0%, 0) hsla(210, 50%, 40%, 0.502)",
	["color: #abc; #abcdef"] = "color: hsl(210, 25%, 73.333%); hsl(210, 68%, 80.392%)",
}) do
	vim.api.nvim_set_current_line(input)
	convert()
	assert(vim.api.nvim_get_current_line() == expected, vim.api.nvim_get_current_line())
end

vim.api.nvim_set_current_line("#f #12345 #abcdeff #fffzzz #abcd_thing #fff-btn #123456789")
local tick = vim.b.changedtick
convert()
assert(vim.b.changedtick == tick, "invalid colors should leave the buffer untouched")
