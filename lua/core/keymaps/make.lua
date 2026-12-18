return {
	-- OverseerRunCmd isn't a real overseer command (never was) -- OverseerShell
	-- is the actual one for running an arbitrary shell command as a task
	{ "<leader>mm", "<cmd>OverseerShell make<cr>", desc = "make" },
	{
		"<leader>mr",
		function()
			require("overseer").run_template({ name = "make re" })
		end,
		desc = "make re",
	},
	{
		"<leader>mc",
		function()
			require("overseer").run_template({ name = "make clean" })
		end,
		desc = "make clean",
	},
	{
		"<leader>mf",
		function()
			require("overseer").run_template({ name = "make fclean" })
		end,
		desc = "make fclean",
	},
	{
		"<leader>mn",
		function()
			require("overseer").run_template({ name = "norminette (file)" })
		end,
		desc = "norminette (file)",
	},
	{
		"<leader>mN",
		function()
			require("overseer").run_template({ name = "norminette (project)" })
		end,
		desc = "norminette (project)",
	},
	{
		"<leader>mb",
		function()
			require("overseer").run_template({ name = "cc (this file)" })
		end,
		desc = "cc -Wall -Wextra -Werror (this file)",
	},
	{
		"<leader>mx",
		function()
			local overseer = require("overseer")
			overseer.run_template({ name = "run" })
		end,
		-- "run" is registered once per language below, each scoped to its own
		-- filetype condition, so this key just runs whichever one matches
		desc = "run (c/go/rust/python)",
	},
	{
		"<leader>mp",
		function()
			require("overseer").run_template({ name = "norm + build" })
		end,
		desc = "pipeline: norm + build",
	},
	{
		"<leader>mv",
		function()
			local overseer = require("overseer")
			overseer.run_template({ name = "valgrind" }, function(task)
				if task then
					overseer.run_action(task, "open hsplit")
				end
			end)
		end,
		desc = "valgrind (leak check)",
	},
	{ "<leader>mo", "<cmd>OverseerToggle<cr>", desc = "toggle task list" },
	{ "<leader>ml", "<cmd>OverseerRun<cr>", desc = "run task (menu)" },
}
