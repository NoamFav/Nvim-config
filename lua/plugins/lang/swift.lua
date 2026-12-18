return {
	"wojciech-kulik/xcodebuild.nvim",
	dependencies = { "nvim-telescope/telescope.nvim", "MunifTanjim/nui.nvim" },
	cmd = { "XcodebuildSetup", "XcodebuildPicker", "XcodebuildBuildRun", "XcodebuildTest" },
	keys = require("core.keymaps.lang").swift,
	config = function()
		require("xcodebuild").setup({})
	end,
}
