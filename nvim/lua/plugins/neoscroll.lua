return {
  "karb94/neoscroll.nvim",
  opts = {},
  setup = function()
	  require('neoscroll').setup({
		  duration_multiplier = 2.5,
	  })
  end
}
