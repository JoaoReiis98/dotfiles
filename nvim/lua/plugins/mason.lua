return {
	{
		"mason-org/mason.nvim",
		opts = {
			ensure_installed = {
				-- LSPs
				"lua-language-server",
				"tsserver",
				"rust-analyzer",
				"netcoredbg"
			},
		},
		config = function()
			require("mason").setup({
				registries = {
					"github:mason-org/mason-registry",
					"github:Crashdummyy/mason-registry",
				},
			})
        end
	},
}
