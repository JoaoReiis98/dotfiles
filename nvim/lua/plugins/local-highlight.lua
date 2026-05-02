return {
	"tzachar/local-highlight.nvim",
	opts = {},
    config = function()
		require('local-highlight').setup({
			animate = {
			  enabled = false,
			},
		})
    end,
}
