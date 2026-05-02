return {
	{
		"nvim-tree/nvim-tree.lua",
		version = "*",
		lazy = false,
		dependencies = { "nvim-tree/nvim-web-devicons" },
		config = function()
			require("nvim-tree").setup({
				renderer = {
					root_folder_label = false,
					indent_markers = {
						enable = true,
					},
				},
				diagnostics = {
					enable = true,
					show_on_dirs = true,
					severity = {
						min = vim.diagnostic.severity.ERROR,
					},
				},
				update_cwd = true,
				update_focused_file = { enable = true },
				filters = {
					dotfiles = false,
					git_ignored = false
				},
				view = { adaptive_size = true },
			})
			-- Toggle tree with <leader>e
			vim.keymap.set("n", "<leader>e", ":NvimTreeToggle<CR>", { desc = "Toggle file tree" })
		end,
	},
}
