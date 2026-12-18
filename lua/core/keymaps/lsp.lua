-- lspsaga's spec (plugins/lsp/mason.lua) pulls these in, so pressing any of them
-- loads saga even before an LSP has attached
return {
	-- K deliberately overridden, saga's float beats the builtin one; ++keep pins it top-right
	{ "K", "<cmd>Lspsaga hover_doc ++keep<CR>", desc = "Hover doc (pinned)" },
	{ "<leader>rn", "<cmd>Lspsaga rename<CR>", desc = "Rename symbol" },
	{ "<leader>ca", "<cmd>Lspsaga code_action<CR>", mode = { "n", "x" }, desc = "Code actions" },
	{ "<leader>df", function() vim.lsp.buf.format() end, desc = "Format buffer" },

	-- navigation (snacks.lua has the picker versions: gd gr gI gy gD gai gao)
	{ "gf", "<cmd>Lspsaga finder<CR>", desc = "LSP finder (defs/refs/impls)" },
	{ "gp", "<cmd>Lspsaga peek_definition<CR>", desc = "Peek definition" },
	{ "gP", "<cmd>Lspsaga peek_type_definition<CR>", desc = "Peek type definition" },
	{ "<leader>ci", "<cmd>Lspsaga incoming_calls<CR>", desc = "Incoming calls" },
	{ "<leader>co", "<cmd>Lspsaga outgoing_calls<CR>", desc = "Outgoing calls" },
	{ "<leader>cs", "<cmd>Lspsaga outline<CR>", desc = "Symbol outline" },
	{ "<leader>cl", "<cmd>Lspsaga finder<CR>", desc = "LSP finder" },

	-- diagnostics, the jump floats carry the code actions for that diagnostic
	{ "[d", "<cmd>Lspsaga diagnostic_jump_prev<CR>", desc = "Prev diagnostic (with fixes)" },
	{ "]d", "<cmd>Lspsaga diagnostic_jump_next<CR>", desc = "Next diagnostic (with fixes)" },
	{ "<leader>xx", "<cmd>Lspsaga show_workspace_diagnostics<CR>", desc = "Workspace diagnostics" },
	{ "<leader>xX", "<cmd>Lspsaga show_buf_diagnostics<CR>", desc = "Buffer diagnostics" },
	{ "<leader>xc", "<cmd>Lspsaga show_cursor_diagnostics<CR>", desc = "Cursor diagnostics" },
}
