return {
	{
		'nvim-telescope/telescope.nvim', tag = '0.1.8',
		dependencies = { 'nvim-lua/plenary.nvim' },
		config = function()
			local builtin = require('telescope.builtin')
			vim.keymap.set('n', '<leader>pf', builtin.find_files, { desc = 'Telescope find files' })
			vim.keymap.set('n', '<leader>gf', builtin.git_files, { desc = 'Telescope git files' })
			vim.keymap.set('n', '<leader>ps', builtin.live_grep, { desc = 'Telescope live grep' })
			vim.keymap.set('n', '<leader>pb', builtin.buffers, { desc = 'Telescope buffers' })
			vim.keymap.set('n', '<leader>fr', builtin.lsp_references, { noremap = true, silent = true })

			require('config.telescope-colors')
			require('telescope').setup{
				defaults = {
					borderchars = { " ", " ", " ", " ", " ", " ", " ", " " },
					mappings = {
						i = {
							["<C-d>"] = require('telescope.actions').delete_buffer,
						},
						n = {
							["<C-d>"] = require('telescope.actions').delete_buffer,
						},
					},
					theme = "center",
					sorting_strategy = "ascending",
					layout_config = {
						horizontal = {
							prompt_position = "top",
							width = { padding = 0.1 },
							height = { padding = 0.1 },
							preview_width = 0.4,
						},
					},
				},
			}
		end,
	},
}
