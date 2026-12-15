return {
	{
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		event = "VeryLazy",
		dependencies = { "williamboman/mason.nvim" },
		opts = function()
			-- 42 branch: only the target languages, home quota is ~5GB.
			-- go/rust format via their own toolchains (gofmt/rustfmt).
			-- codelldb (~150MB) isn't auto-installed: `:MasonInstall codelldb`
			-- the day you actually need the debugger
			local tools = { "prettier", "ruff", "stylua", "taplo", "shfmt" }
			-- the cluster ships clang-format, mason's copy is just a duplicate
			if vim.fn.executable("clang-format") == 0 then
				table.insert(tools, "clang-format")
			end
			return {
				ensure_installed = tools,
				auto_update = true,
				run_on_start = true,
			}
		end,
	},

	{
		"mhartington/formatter.nvim",
		event = "VeryLazy",
		opts = function()
			return {
				filetype = {
                    python = {
						function()
							local util = require("formatter.util")
							return {
								exe = "ruff",
								args = {
									"format",
                                    "--line-length",
									"79",
									"--stdin-filename",
									util.escape_path(util.get_current_buffer_file_path()),
									"-",
								},
								stdin = true,
							}
						end,
					},
					lua = { require("formatter.filetypes.lua").stylua },
					cpp = { require("formatter.filetypes.cpp").clangformat },
					c = { require("formatter.filetypes.c").clangformat },
					sh = { require("formatter.filetypes.sh").shfmt },
					rust = { require("formatter.filetypes.rust").rustfmt },
					go = { require("formatter.filetypes.go").gofmt },
					json = { require("formatter.filetypes.json").prettier },
					yaml = { require("formatter.filetypes.yaml").prettier },
					toml = { require("formatter.filetypes.toml").taplo },
				},
			}
		end,
	},
}
