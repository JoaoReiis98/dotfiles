return {
	'nvim-mini/mini.move',
	version = '*',
	config = function()
		require('mini.move').setup({
			mappings = {
				down = '<A-j>',
				left = '<A-h>',
				right = '<A-l>',
				up = '<A-k>',

				line_down = '<A-j>',
				line_up = '<A-k>',
				line_left = '<A-h>',
				line_right = '<A-l>',
			}
		})
	end,
}
