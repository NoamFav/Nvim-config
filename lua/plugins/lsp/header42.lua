return {
	{
		"Diogo-ss/42-header.nvim",
		cmd = { "Stdheader" },
		keys = require("core.keymaps.editor").header42,
		opts = {
			default_map = true,
			auto_update = true,
			user = vim.g.user,
			mail = vim.g.mail,
		},
		config = function(_, opts)
			require("42header").setup(opts)
		end,
	},
}
