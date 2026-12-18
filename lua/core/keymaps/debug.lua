return {
	{ "<leader>db", function() require("dap").toggle_breakpoint() end, desc = "Toggle breakpoint" },
	{ "<leader>dc", function() require("dap").continue() end, desc = "Continue" },
	{ "<leader>di", function() require("dap").step_into() end, desc = "Step into" },
	{ "<leader>do", function() require("dap").step_over() end, desc = "Step over" },
	{ "<leader>du", function() require("dapui").toggle() end, desc = "Toggle dap-ui" },
}
