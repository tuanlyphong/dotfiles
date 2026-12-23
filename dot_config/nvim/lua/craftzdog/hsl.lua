-- RGB to HSL adapted from https://github.com/EmmanuelOga/columns/blob/master/utils/color.lua
local M = {}

local function round(n)
	return math.floor(n * 1000 + 0.5) / 1000
end

local function to_hsl(hex)
	if #hex == 3 or #hex == 4 then
		hex = hex:gsub(".", "%0%0")
	elseif #hex ~= 6 and #hex ~= 8 then
		return nil
	end

	local function channel(i)
		return tonumber(hex:sub(i, i + 1), 16) / 255
	end
	local r, g, b = channel(1), channel(3), channel(5)
	local max, min = math.max(r, g, b), math.min(r, g, b)
	local d, l = max - min, (max + min) / 2
	local h, s = 0, 0
	if d > 0 then
		s = d / (1 - math.abs(2 * l - 1))
		if max == r then
			h = ((g - b) / d) % 6
		elseif max == g then
			h = (b - r) / d + 2
		else
			h = (r - g) / d + 4
		end
	end

	local values = ("%s, %s%%, %s%%"):format(round(h * 60), round(s * 100), round(l * 100))
	if #hex == 8 then
		return ("hsla(%s, %s)"):format(values, round(channel(7)))
	end
	return "hsl(" .. values .. ")"
end

function M.replaceHexWithHSL()
	local line = vim.api.nvim_get_current_line()
	local converted = line:gsub("%f[#%w_%-]#(%x+)%f[^%w_%-]", to_hsl)
	if converted ~= line then
		vim.api.nvim_set_current_line(converted)
	end
end

return M
