local keymap = vim.keymap
local opts = { silent = true }

-- Do things without affecting the registers
keymap.set("n", "x", '"_x')
keymap.set({ "n", "v" }, "<Leader>p", '"0p')
keymap.set("n", "<Leader>P", '"0P')
for _, key in ipairs({ "c", "C", "d", "D" }) do
	keymap.set({ "n", "v" }, "<Leader>" .. key, '"_' .. key)
end

-- Increment/decrement
keymap.set("n", "+", "<C-a>")
keymap.set("n", "-", "<C-x>")

-- Select all
keymap.set("n", "<C-a>", "gg<S-v>G")

-- Disable continuations
keymap.set("n", "<Leader>o", "o<Esc>^Da", opts)
keymap.set("n", "<Leader>O", "O<Esc>^Da", opts)

-- Resize window
keymap.set("n", "<C-w><left>", "<C-w><")
keymap.set("n", "<C-w><right>", "<C-w>>")
keymap.set("n", "<C-w><up>", "<C-w>+")
keymap.set("n", "<C-w><down>", "<C-w>-")

keymap.set("n", "<leader>r", function()
	require("craftzdog.hsl").replaceHexWithHSL()
end, { desc = "Convert hex colors on line to HSL" })

Snacks.toggle.inlay_hints():map("<leader>i")
Snacks.toggle.zen():map("<leader>z")
