-- every keymap in the config lives in this folder:
--   general, build  -> plain maps, applied right here at startup
--   everything else -> lazy.nvim key specs, pulled in by each plugin's spec as
--                      `keys = require("core.keymaps.<file>")`, so pressing one
--                      still lazy-loads its plugin, and deleting a plugin's spec
--                      takes its keys with it instead of leaving dead maps behind
--   groups          -> which-key group labels, read by plugins/tools/which-key.lua
local util = require("core.keymaps.util")

util.apply(require("core.keymaps.general"))
util.apply(require("core.keymaps.build"))
