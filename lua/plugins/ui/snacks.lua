return {
	"folke/snacks.nvim",
	priority = 1000,
	lazy = false,
	opts = {
		-- a giant file with full LSP + treesitter running is how you get a frozen editor
		bigfile = { enabled = true, auto_disable_lsp = true, auto_disable_treesitter = true },
		explorer = {
			enabled = true,
		},
		animate = { enabled = true },
		-- chunk draws a bracket around the block the cursor is in; the closest
		-- python will ever get to braces without lying about what's in the file
		indent = {
			enabled = true,
			chunk = {
				enabled = true,
				char = { corner_top = "╭", corner_bottom = "╰" }, -- rounded reads more like a brace than ┌└
			},
		},
		scroll = { enabled = true },
		dashboard = {
			enabled = true,
			-- left pane: keymaps. right pane: recent files, projects, git status.
			pane_gap = 8,
			width = 70,
			-- header padded (asymmetrically) to the combined width of both panes so it visually
			-- centers above both -- snacks re-centers an overflowing pane-1 line using half of
			-- (line_width - single_pane_width) as a LEFT shift, so straight symmetric padding
			-- lands off-center; this compensates for that shift.
			preset = {
				header = table.concat({
					"                                                                                                                                                    ",
					"                                                                                                                                                  ",
					"                                                                                    ████ ██████           █████      ██                     ",
					"                                                                                   ███████████             █████                             ",
					"                                                                                   █████████ ███████████████████ ███   ███████████   ",
					"                                                                                  █████████  ███    █████████████ █████ ██████████████   ",
					"                                                                                 █████████ ██████████ █████████ █████ █████ ████ █████   ",
					"                                                                               ███████████ ███    ███ █████████ █████ █████ ████ █████  ",
					"                                                                              ██████  █████████████████████ ████ █████ █████ ████ ██████ ",
					"                                                                                                                                                    ",
				}, "\n"),
				-- default keys list plus harpoon (mirrors the real bindings in plugins/editor/harpoon.lua)
				keys = {
					{ icon = " ", key = "f", desc = "Find File", action = ":lua Snacks.dashboard.pick('files')" },
					{ icon = " ", key = "n", desc = "New File", action = ":ene | startinsert" },
					{
						icon = " ",
						key = "g",
						desc = "Find Text",
						action = ":lua Snacks.dashboard.pick('live_grep')",
					},
					{
						icon = " ",
						key = "r",
						desc = "Recent Files",
						action = ":lua Snacks.dashboard.pick('oldfiles')",
					},
					-- no "Harpoon Add File" here: the dashboard buffer isn't a real file, so
					-- there's nothing for harpoon.mark.add_file() to mark from this context
					{
						icon = "󰛢 ",
						key = "h",
						desc = "Harpoon Menu",
						action = function()
							require("harpoon.ui").toggle_quick_menu()
						end,
					},
					{
						icon = " ",
						key = "o",
						desc = "Overseer Task Action",
						action = ":OverseerTaskAction",
					},
					{
						icon = " ",
						key = "c",
						desc = "Config",
						action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})",
					},
					{ icon = " ", key = "s", desc = "Restore Session", section = "session" },
					{
						icon = "󰒲 ",
						key = "L",
						desc = "Lazy",
						action = ":Lazy",
						enabled = package.loaded.lazy ~= nil,
					},
					{ icon = " ", key = "q", desc = "Quit", action = ":qa" },
				},
			},
			sections = {
				{ section = "header" },
				{ section = "keys", gap = 1, padding = 1 },
				-- blank filler: pane rows are shared by absolute index across panes, and every
				-- header line is padded to the full 148-wide span, so all 10 header rows (+2
				-- trailing padding rows from the header's own `padding=2`) overflow pane 1's
				-- width -- anything landing on those same rows inherits that extra-wide offset
				-- (this is why, without the filler, "Recent Files" below would render shifted
				-- right while "Projects" doesn't -- it starts later, past the header block)
				{ pane = 2, text = "\n\n\n\n\n\n\n\n\n\n\n" },
				{ pane = 2, icon = " ", title = "Recent Files", section = "recent_files", indent = 2, padding = 1 },
				{ pane = 2, icon = " ", title = "Projects", section = "projects", indent = 2, padding = 1 },
				{
					pane = 2,
					icon = " ",
					title = "Git Status",
					section = "terminal",
					enabled = vim.fn.isdirectory(".git") == 1, -- skip it outside a repo, git status would just error
					cmd = "git status --short --branch",
					height = 5,
					padding = 1,
					ttl = 5 * 60,
					indent = 2,
				},
				-- reimplements section="startup", but padded wide enough to overflow pane 1
				-- (same trick as the header) so it re-centers across both panes instead of
				-- just within the left one -- the built-in version is only ~40 chars wide,
				-- well under one pane's width, so it never overflows on its own
				function(self)
					local ok, lazy_stats = pcall(require, "lazy.stats")
					local stats = ok and lazy_stats.stats() or { loaded = 0, count = 0, startuptime = 0 }
					local ms = math.floor(stats.startuptime * 100 + 0.5) / 100
					local icon = "⚡ "
					local label = icon
						.. "Neovim loaded "
						.. stats.loaded
						.. "/"
						.. stats.count
						.. " plugins in "
						.. ms
						.. "ms"
					local pane_width = self.opts.width
					local total_width = pane_width * 2 + self.opts.pane_gap
					local label_w = vim.api.nvim_strwidth(label)
					local lib_shift = math.floor((total_width - pane_width) / 2)
					local leading = math.floor((total_width - label_w) / 2) + lib_shift
					local trailing = math.max(0, total_width - label_w - leading)
					return {
						text = {
							{ (" "):rep(leading) },
							{ icon .. "Neovim loaded ", hl = "footer" },
							{ tostring(stats.loaded) .. "/" .. tostring(stats.count), hl = "special" },
							{ " plugins in ", hl = "footer" },
							{ tostring(ms) .. "ms", hl = "special" },
							{ (" "):rep(trailing) },
						},
					}
				end,
			},
		},
		notifier = {
			enabled = true,
			timeout = 3000,
		},
		image = {
			enabled = true,
			relative = "cursor",
			img_dirs = { "img", "images", "assets", "static", "public", "media", "attachments" },
			border = "rounded",
			focusable = false,
			math = {
				enabled = true,
				typst = {
					tpl = [[
        #set page(width: auto, height: auto, margin: (x: 2pt, y: 2pt))
        #show math.equation.where(block: false): set text(top-edge: "bounds", bottom-edge: "bounds")
        #set text(size: 12pt, fill: rgb("${color}"))
        ${header}
        ${content}]],
				},
			},
			latex = {
				font_size = "Large",
				packages = { "amsmath", "amssymb", "amsfonts", "amscd", "mathtools" },
				tpl = [[
                    \documentclass[preview,border=0pt,varwidth,12pt]{standalone}
                    \usepackage{${packages}}
                    \begin{document}
                    ${header}
                    { \${font_size} \selectfont
                      \color[HTML]{${color}}
                    ${content}}
                    \end{document}]],
			},
			backdrop = false,
			row = 1,
			col = 1,
		},
		-- assets/third_party show up in every project and are never what I'm looking for
		picker = {
			enabled = true,
			sources = {
				files = { exclude = { "assets", "third_party" } },
				smart = { exclude = { "assets", "third_party" } },
				grep = { exclude = { "assets", "third_party" } },
				explorer = {
					format = function(item, picker)
						return require("core.cc_status").format(item, picker)
					end,
				},
			},
		},
		gh = { enabled = true },
		rename = { enabled = true },
		toggle = { enabled = true },
		-- highlights every reference to the word under the cursor, ]] / [[ below jump between them
		words = { enabled = true },
		-- one column for numbers, signs, gitsigns and folds instead of them fighting over a slot
		statuscolumn = { enabled = true },
		-- ii/ai text objects and [i/]i jumps; python has no braces for % to find
		scope = { enabled = true },
		-- vim.ui.input as a float instead of the cmdline prompt
		input = { enabled = true },
		-- `nvim file.c` draws the file before the plugins finish loading
		quickfile = { enabled = true },
		-- replaces toggleterm; a plain shell defaults to a bottom split, I want the float back
		terminal = { win = { position = "float", border = "rounded" } },
	},
	keys = require("core.keymaps.snacks"),
}
