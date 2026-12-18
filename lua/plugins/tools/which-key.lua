return {
	"folke/which-key.nvim",
	event = "VeryLazy",
	opts = {
		plugins = {
			marks = true,
			registers = true,
			spelling = { enabled = true, suggestions = 20 },
			presets = {
				operators = true,
				motions = true,
				text_objects = true,
				windows = true,
				nav = true,
				z = true,
				g = true,
			},
		},

		win = {
			border = "rounded",
			padding = { 2, 2, 2, 2 },
			no_overlap = false,
		},
		layout = {
			height = { min = 4, max = 25 },
			width = { min = 20, max = 50 },
			spacing = 3,
			align = "left",
		},
	},
	config = function(_, opts)
		local wk = require("which-key")
		wk.setup(opts)

		wk.add({
			{ "<leader>b", group = "buffer" },
			{ "<leader>c", group = "code/cmake" },
			{ "<leader>d", group = "debug/format" },
			{ "<leader>f", group = "find" },
			{ "<leader>g", group = "git" },
			{ "<leader>j", group = "java/maven" },
			{ "<leader>m", group = "make/42" },
			{ "<leader>o", group = "github" },
			{ "<leader>q", group = "session" },
			{ "<leader>r", group = "run/rename" },
			{ "<leader>s", group = "search" },
			{ "<leader>t", group = "tabs" },
			{ "<leader>u", group = "ui/toggles" },
			{ "<leader>x", group = "diagnostics/xcode" },
			-- smart-splits.lua sets these without a desc
			{ "<leader><leader>h", desc = "Swap buffer left" },
			{ "<leader><leader>j", desc = "Swap buffer down" },
			{ "<leader><leader>k", desc = "Swap buffer up" },
			{ "<leader><leader>l", desc = "Swap buffer right" },
		})
	end,
}
