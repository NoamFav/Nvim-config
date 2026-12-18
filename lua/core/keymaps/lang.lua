-- filetype-scoped keys, each only exists in buffers of its own filetype
return {
	swift = {
		{ "<leader>xr", "<cmd>XcodebuildBuildRun<cr>", desc = "Build & run", ft = "swift" },
		{ "<leader>xt", "<cmd>XcodebuildTest<cr>", desc = "Run tests", ft = "swift" },
		{ "<leader>xd", "<cmd>XcodebuildSelectDevice<cr>", desc = "Select device", ft = "swift" },
		{ "<leader>xl", "<cmd>XcodebuildToggleLogs<cr>", desc = "Toggle logs", ft = "swift" },
	},

	markdown = {
		{ "<leader>mp", "<cmd>Vellum<cr>", desc = "Markdown preview", ft = "markdown" },
	},

	-- :RustLsp debuggables opens a picker of binaries/tests to debug,
	-- same codelldb adapter as C debugging in plugins/tools/dap.lua
	rust = {
		{ "<leader>rd", "<cmd>RustLsp debuggables<cr>", ft = "rust", desc = "Rust debuggables" },
	},
}
