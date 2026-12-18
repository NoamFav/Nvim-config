return {
	"folke/persistence.nvim",
	event = "BufReadPre",
	opts = {},
	-- snacks dashboard's default "Restore Session" button only shows up once it detects
	-- a session plugin like this one -- no extra wiring needed there
	keys = require("core.keymaps.editor").persistence,
}
