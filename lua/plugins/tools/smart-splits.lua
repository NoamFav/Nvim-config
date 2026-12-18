-- <C-h/j/k/l> move, <A-h/j/k/l> resize, <leader><leader>h/j/k/l swap; all in
-- core/keymaps/splits.lua. the plain-vim split/close maps are in general.lua
return {
	"mrjones2014/smart-splits.nvim",
	lazy = false,
	keys = require("core.keymaps.splits"),
}
