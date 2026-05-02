vim.cmd("set laststatus=3")

require("lsp.init")
require("config.lazy")
require("config.remap")

vim.cmd("set shiftwidth=4")
vim.cmd("set tabstop=4")
vim.cmd.colorscheme "catppuccin"

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.wrap = false
vim.opt.cursorline = true
vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undodir = os.getenv("HOME") .. "/.vim/undodir"
vim.opt.undofile = true

-- Highlight search matches as you type
vim.opt.incsearch = true
-- Don't persist highlighting after search is complete
vim.opt.hlsearch = false

vim.opt.scrolloff = 8
vim.opt.signcolumn = "yes"

vim.opt.updatetime = 50

vim.opt.autoread = true

vim.diagnostic.config({
	virtual_text = true,  -- Show diagnostics inline
	signs = true,         -- Show signs in the sign column
	underline = true,     -- Underline the problematic code
	update_in_insert = false, -- Don't update diagnostics in insert mode
})

-- Override LSP virtual text with both background and text color
vim.api.nvim_set_hl(0, "DiagnosticVirtualTextError", { fg = "#f38ba8", bg = "none" }) -- Red
vim.api.nvim_set_hl(0, "DiagnosticVirtualTextWarn",  { fg = "#f9e2af", bg = "none" }) -- Yellow
vim.api.nvim_set_hl(0, "DiagnosticVirtualTextInfo",  { fg = "#89b4fa", bg = "none" }) -- Blue
vim.api.nvim_set_hl(0, "DiagnosticVirtualTextHint",  { fg = "#a6adc8", bg = "none" }) -- Hint gray

local signs = { Error = " ", Warn = " ", Hint = " ", Info = " " }
for type, icon in pairs(signs) do
	local hl = "DiagnosticSign" .. type
	vim.fn.sign_define(hl, { text = icon, texthl = hl, numhl = hl })
end

vim.g.clipboard = 'osc52'
