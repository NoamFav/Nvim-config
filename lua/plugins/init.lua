return {
	-- Utilities
	{ "nvim-lua/plenary.nvim", lazy = true },
	{ "nvim-tree/nvim-web-devicons", lazy = true },

	-- Simple plugins without config
	{ "folke/todo-comments.nvim" },
	{ "preservim/tagbar" },
	{ "tfnico/vim-gradle" },
	{ "ellisonleao/glow.nvim", config = true, cmd = "Glow" },
	{ import = "plugins.ui" },
	{ import = "plugins.editor" },
	{ import = "plugins.coding" },
	{ import = "plugins.lsp" },
	{ import = "plugins.tools" },
	{ import = "plugins.lang" },
}
