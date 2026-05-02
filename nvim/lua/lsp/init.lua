-- require("lsp.lua_ls")

-- require("lsp.vtsls")
vim.lsp.enable('lua_ls')
vim.lsp.enable('vtsls')
vim.lsp.enable('rust-analyzer')
vim.lsp.enable('css-lsp')
vim.lsp.enable('gopls')
vim.lsp.enable('roslyn')

vim.lsp.config('rust-analyzer', {
	-- Server-specific settings. See `:help lsp-quickstart`
	settings = {
		['rust-analyzer'] = {},
	},
})
