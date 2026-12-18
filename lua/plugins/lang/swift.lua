return {
	"wojciech-kulik/xcodebuild.nvim",
	dependencies = { "nvim-telescope/telescope.nvim", "MunifTanjim/nui.nvim" },
	cmd = { "XcodebuildSetup", "XcodebuildPicker", "XcodebuildBuildRun", "XcodebuildTest" },
	keys = {
		{ "<leader>xr", "<cmd>XcodebuildBuildRun<cr>", desc = "Build & run", ft = "swift" },
		{ "<leader>xt", "<cmd>XcodebuildTest<cr>", desc = "Run tests", ft = "swift" },
		{ "<leader>xd", "<cmd>XcodebuildSelectDevice<cr>", desc = "Select device", ft = "swift" },
		{ "<leader>xl", "<cmd>XcodebuildToggleLogs<cr>", desc = "Toggle logs", ft = "swift" },
	},
	config = function()
		require("xcodebuild").setup({})
	end,
}
