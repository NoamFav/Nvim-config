return {
	-- buffers (<leader>bd is Snacks.bufdelete, it lives in snacks.lua)
	{ "<leader>bn", ":bnext<CR>", desc = "Next buffer" },
	{ "<leader>bp", ":bprev<CR>", desc = "Previous buffer" },

	-- tabs
	{ "<leader>tn", ":tabnext<CR>", desc = "Next tab" },
	{ "<leader>tp", ":tabprev<CR>", desc = "Previous tab" },
	{ "<leader>to", ":tabnew<CR>", desc = "New tab" },
	{ "<leader>tc", ":tabclose<CR>", desc = "Close tab" },

	-- windows. moving/resizing/swapping is smart-splits' job (splits.lua),
	-- these are plain vim and work whether or not that plugin is around
	{ "<C-v>", "<C-w>v", desc = "Split vertically" },
	{ "<C-s>", "<C-w>s", desc = "Split horizontally" },
	{ "<C-q>", "<C-w>q", desc = "Close window" },
	-- smart-splits v3 dropped move_cursor_previous ("it could never work
	-- across a multiplexer boundary" - see its README's v2->v3 migration
	-- table), so fall back to core's own previous-window jump
	{ "<C-\\>", "<C-w>p", desc = "Previous window" },

	-- yank/paste to system clipboard without enabling unnamedplus globally
	-- (unnamedplus hijacks every delete too, didn't want that)
	{ "<leader>y", [["+y]], mode = { "n", "x" }, desc = "Yank to system clipboard", silent = false },
	{ "<leader>Y", [["+Y]], desc = "Yank line to system clipboard", silent = false },
	{ "<leader>p", [["+p]], desc = "Paste from system clipboard", silent = false },
	{ "<leader>P", [["+P]], desc = "Paste before from system clipboard", silent = false },
}
