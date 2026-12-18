return {
	"mfussenegger/nvim-dap",
	dependencies = {
		"rcarriga/nvim-dap-ui",
		"nvim-neotest/nvim-nio",
		"leoluz/nvim-dap-go",
	},
	keys = require("core.keymaps.debug"),
	config = function()
		local dap, dapui = require("dap"), require("dapui")
		dapui.setup()
		require("dap-go").setup()

		-- mason-tool-installer (plugins/lsp/formatters.lua) keeps this installed
		local codelldb_path = vim.fn.stdpath("data") .. "/mason/bin/codelldb"
		dap.adapters.codelldb = {
			type = "server",
			port = "${port}",
			executable = {
				command = codelldb_path,
				args = { "--port", "${port}" },
			},
		}
		-- c only, no cpp config — everything I debug here is 42 C anyway.
		-- go gets its config for free from dap-go.setup() above (uses delve,
		-- not this codelldb adapter). rust's is in plugins/lang/rust.lua —
		-- rustaceanvim drives its own dap session, it just borrows this same
		-- nvim-dap/dapui instance rather than needing a separate one
		dap.configurations.c = {
			{
				name = "Launch file",
				type = "codelldb",
				request = "launch",
				program = function()
					return vim.fn.input("Executable: ", vim.fn.getcwd() .. "/", "file")
				end,
				cwd = "${workspaceFolder}",
			},
		}

		dap.listeners.after.event_initialized["dapui"] = dapui.open
		dap.listeners.before.event_terminated["dapui"] = dapui.close
	end,
}
