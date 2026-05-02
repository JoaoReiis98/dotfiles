-- Helper function to darken/lighten colors
-- factor: 0.0 to 1.0 (0.8 = 20% darker, 1.2 = 20% lighter)
local function adjust_color(hex, factor)
	hex = hex:gsub("#", "")
	local r = tonumber(hex:sub(1, 2), 16)
	local g = tonumber(hex:sub(3, 4), 16)
	local b = tonumber(hex:sub(5, 6), 16)
	
	r = math.floor(math.min(255, math.max(0, r * factor)))
	g = math.floor(math.min(255, math.max(0, g * factor)))
	b = math.floor(math.min(255, math.max(0, b * factor)))
	
	return string.format("#%02x%02x%02x", r, g, b)
end

local function apply_telescope_colors()
	local colors = require("catppuccin.palettes").get_palette() -- current variant
	-- Or use a specific variant:
	-- local colors = require("catppuccin.palettes").get_palette("mocha")
	-- local colors = require("catppuccin.palettes").get_palette("macchiato")
	-- local colors = require("catppuccin.palettes").get_palette("frappe")
	-- local colors = require("catppuccin.palettes").get_palette("latte")

	local lighter_mantle = adjust_color(colors.mantle, 1.18)

	local TelescopeColor = {
		TelescopeMatching = { fg = colors.flamingo },
		TelescopeSelection = { fg = colors.text, bg = colors.surface0, bold = true },

		TelescopePromptPrefix = { bg = colors.surface0 },
		TelescopePromptNormal = { bg = colors.surface0 },
		TelescopePromptBorder = { bg = colors.surface0, fg = colors.surface0 },
		TelescopePromptTitle = { bg = colors.green, fg = colors.mantle },

		TelescopeResultsNormal = { bg = lighter_mantle },
		TelescopeResultsBorder = { bg = lighter_mantle, fg = colors.mantle },
		TelescopeResultsTitle = { fg = colors.mantle },

		TelescopePreviewNormal = { bg = colors.mantle },
		TelescopePreviewBorder = { bg = colors.mantle, fg = colors.mantle },
		TelescopePreviewTitle = { bg = colors.green, fg = colors.mantle },
	}

	for hl, col in pairs(TelescopeColor) do
		vim.api.nvim_set_hl(0, hl, col)
	end
end

-- Apply colors immediately
apply_telescope_colors()

-- Re-apply colors after colorscheme changes
vim.api.nvim_create_autocmd("ColorScheme", {
	pattern = "*",
	callback = apply_telescope_colors,
})
