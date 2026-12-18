-- which-key group labels for the <leader> prefixes. the keys themselves carry
-- their own desc, this only names the folders
return {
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
}
