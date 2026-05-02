local mason_path = vim.fn.stdpath("data") .. "/mason/packages/netcoredbg/netcoredbg"

require("dap").adapters.coreclr = {
	type = "executable",
	command = mason_path,
	args = { "--interpreter=vscode" },
}

require("dap").configurations.cs = {
	{
		type = "coreclr",
		name = "launch - netcoredbg",
		request = "launch",
		program = function()
			-- Complete path including the DLL name
			return vim.fn.input("Path to dll: ", vim.fn.getcwd() .. "/bin/Debug/", "file")
		end,
	},
	{
		type = "coreclr",
		name = "Play Godot Instance 1",
		request = "launch",
		program = "/Applications/Godot.app/Contents/MacOS/Godot",
		args = { "--path", vim.fn.getcwd(), "--player_id=1" },
		cwd = vim.fn.getcwd(),
		stopAtEntry = false,
		justMyCode = false,
	},
}
