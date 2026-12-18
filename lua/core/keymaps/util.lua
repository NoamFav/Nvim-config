-- applies a list of lazy.nvim-style key specs ({ lhs, rhs, mode =, desc = })
-- for the maps that don't belong to any plugin, so every file in here reads the same
local M = {}

function M.apply(specs)
	for _, spec in ipairs(specs) do
		vim.keymap.set(spec.mode or "n", spec[1], spec[2], {
			desc = spec.desc,
			silent = spec.silent ~= false,
			noremap = not spec.remap,
		})
	end
end

return M
