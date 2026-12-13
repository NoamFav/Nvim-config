-- same .status eza reads. if the two ever disagree, the txt is right and you're the liar
local M = {}

M.root = vim.fs.normalize(vim.env.CC_ROOT or "~/Neoware/42-CommonCore")
M.path = M.root .. "/.status"

-- linked to Diagnostic* so the wallpaper pipeline recolors these for free
M.marks = {
	done = { icon = "\u{f058}", hl = "CCStatusDone", link = "DiagnosticOk" },
	wip = { icon = "\u{f051f}", hl = "CCStatusWip", link = "DiagnosticWarn" },
	todo = { icon = "\u{f10c}", hl = "CCStatusTodo", link = "Comment" },
	fail = { icon = "\u{f057}", hl = "CCStatusFail", link = "DiagnosticError" },
}

local by_path = {}

function M.load()
	by_path = {}
	local fd = io.open(M.path)
	if not fd then
		return
	end
	for line in fd:lines() do
		local p, st = line:match("^%s*([^#%s]%S*)%s+(%a+)")
		if p and M.marks[st] then
			by_path[M.root .. "/" .. (p:gsub("/+$", ""))] = st
		end
	end
	fd:close()
end

function M.format(item, picker)
	local ret = Snacks.picker.format.file(item, picker)
	local mark = M.marks[by_path[item.file]]
	if not mark then
		return ret
	end
	for i, seg in ipairs(ret) do
		if seg.field == "file" then
			seg[2] = mark.hl
			local icon = ret[i - 1] -- folder icon sits right before the name; tint it too, like eza
			if icon and icon.virtual and icon[2] then
				icon[2] = mark.hl
			end
		end
	end
	ret[#ret + 1] = { " " .. mark.icon, mark.hl, virtual = true }
	return ret
end

local function set_hl()
	for _, m in pairs(M.marks) do
		vim.api.nvim_set_hl(0, m.hl, { link = m.link, default = true })
	end
end

function M.setup()
	set_hl()
	M.load()
	vim.api.nvim_create_autocmd("ColorScheme", { callback = set_hl }) -- :colorscheme wipes custom groups
	vim.api.nvim_create_autocmd("BufWritePost", {
		pattern = M.path,
		callback = function()
			M.load()
			for _, p in ipairs(Snacks.picker.get({ source = "explorer" })) do
				p:find()
			end
		end,
	})
end

return M
