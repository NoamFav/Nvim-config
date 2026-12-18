local keymap = vim.keymap.set
local opts = { noremap = true, silent = true }
-- opts + a desc, so which-key shows what a key does instead of the raw command
local function d(desc)
	return vim.tbl_extend("force", opts, { desc = desc })
end

-- window nav lives in smart-splits.nvim now (lua/plugins/tools/smart-splits.lua)

-- Maven shortcuts. <leader>m is overseer's make/42 territory, this is <leader>j
keymap("n", "<leader>ji", ":!mvn clean install<CR>", d("Maven: clean install"))
keymap("n", "<leader>jk", ":!mvn clean package<CR>", d("Maven: clean package"))
keymap("n", "<leader>jc", ":!mvn clean<CR>", d("Maven: clean"))
keymap("n", "<leader>jt", ":!mvn test<CR>", d("Maven: test"))
keymap("n", "<leader>je", ":!mvn exec:exec<CR>", d("Maven: exec"))
keymap("n", "<leader>jf", ":!mvn javafx:run<CR>", d("Maven: JavaFX run"))
keymap("n", "<leader>jd", ":!mvn javadoc:javadoc<CR>", d("Maven: javadoc"))

-- CMake shortcuts
keymap("n", "<leader>cc", ":!cmake .<CR>", d("CMake: configure"))
keymap("n", "<leader>cm", ":!cmake --build .<CR>", d("CMake: build"))
keymap("n", "<leader>cr", ":!cmake --build . --target run<CR>", d("CMake: build & run"))
keymap("n", "<leader>ct", ":!ctest<CR>", d("CTest"))
keymap("n", "<leader>cb", ":!cmr<CR>", d("Build with cmr")) -- cmr: my own build alias, not a typo

-- MATLAB, headless so it doesn't try to open a GUI over SSH
keymap("n", "<leader>rm", ":w<CR>:!matlab -nojvm -nosplash -nodesktop -r \"run('%:p')\"<CR>", d("Run MATLAB file"))

-- Buffer navigation
keymap("n", "<leader>bn", ":bnext<CR>", d("Next buffer"))
keymap("n", "<leader>bp", ":bprev<CR>", d("Previous buffer"))
-- :bdelete wrecks the split when it closes the last buffer in a window, this keeps the layout
keymap("n", "<leader>bd", function()
	Snacks.bufdelete()
end, d("Delete buffer (keep layout)"))

-- Tab navigation
keymap("n", "<leader>tn", ":tabnext<CR>", d("Next tab"))
keymap("n", "<leader>tp", ":tabprev<CR>", d("Previous tab"))
keymap("n", "<leader>to", ":tabnew<CR>", d("New tab"))
keymap("n", "<leader>tc", ":tabclose<CR>", d("Close tab"))

-- Page navigation
keymap("n", "<leader>pd", "<PageDown>", d("Page down"))
keymap("n", "<leader>pu", "<PageUp>", d("Page up"))

-- LSP keymaps, K deliberately overridden — lspsaga's float beats the builtin one
keymap("n", "K", ":Lspsaga hover_doc ++keep<CR>", d("Hover doc (pinned)"))
keymap("n", "<leader>rn", ":Lspsaga rename<CR>", d("Rename symbol"))
keymap("n", "[d", "<cmd>Lspsaga diagnostic_jump_prev<CR>", d("Prev diagnostic (with fixes)"))
keymap("n", "]d", "<cmd>Lspsaga diagnostic_jump_next<CR>", d("Next diagnostic (with fixes)"))
keymap("n", "<leader>df", vim.lsp.buf.format, d("Format buffer"))
keymap("n", "gf", "<cmd>Lspsaga finder<CR>", d("LSP finder (defs/refs/impls)"))
keymap("n", "gp", "<cmd>Lspsaga peek_definition<CR>", d("Peek definition"))
keymap("n", "gP", "<cmd>Lspsaga peek_type_definition<CR>", d("Peek type definition"))
keymap("n", "<leader>ci", "<cmd>Lspsaga incoming_calls<CR>", d("Incoming calls"))
keymap("n", "<leader>co", "<cmd>Lspsaga outgoing_calls<CR>", d("Outgoing calls"))
keymap({ "n", "x" }, "<leader>ca", "<cmd>Lspsaga code_action<CR>", d("Code actions"))

keymap("n", "<leader>xx", "<cmd>Lspsaga show_workspace_diagnostics<CR>", d("Workspace diagnostics"))
keymap("n", "<leader>xX", "<cmd>Lspsaga show_buf_diagnostics<CR>", d("Buffer diagnostics"))
keymap("n", "<leader>xc", "<cmd>Lspsaga show_cursor_diagnostics<CR>", d("Cursor diagnostics"))
keymap("n", "<leader>cs", "<cmd>Lspsaga outline<CR>", d("Symbol outline"))
keymap("n", "<leader>cl", "<cmd>Lspsaga finder<CR>", d("LSP finder"))

-- yank/paste to system clipboard without enabling unnamedplus globally
-- (unnamedplus hijacks every delete too, didn't want that)
keymap({ "n", "x" }, "<leader>y", [["+y]], { desc = "Yank to system clipboard" })
keymap("n", "<leader>Y", [["+Y]], { desc = "Yank line to system clipboard" })
keymap("n", "<leader>p", [["+p]], { desc = "Paste from system clipboard" })
keymap("n", "<leader>P", [["+P]], { desc = "Paste before from system clipboard" })

-- c_formatter_42 rewrites the file on disk, :edit! throws away the stale buffer
keymap("n", "<leader>cf", ":!c_formatter_42 %<CR>:edit!<CR>", d("c_formatter_42 (file)"))
