local keymap = vim.keymap.set
local opts = { noremap = true, silent = true }

-- window nav lives in smart-splits.nvim now (lua/plugins/tools/smart-splits.lua)

-- Maven shortcuts. <leader>m is overseer's make/42 territory, this is <leader>j
keymap("n", "<leader>ji", ":!mvn clean install<CR>", opts)
keymap("n", "<leader>jk", ":!mvn clean package<CR>", opts)
keymap("n", "<leader>jc", ":!mvn clean<CR>", opts)
keymap("n", "<leader>jt", ":!mvn test<CR>", opts)
keymap("n", "<leader>je", ":!mvn exec:exec<CR>", opts)
keymap("n", "<leader>jf", ":!mvn javafx:run<CR>", opts)
keymap("n", "<leader>jd", ":!mvn javadoc:javadoc<CR>", opts)

-- CMake shortcuts
keymap("n", "<leader>cc", ":!cmake .<CR>", opts)
keymap("n", "<leader>cm", ":!cmake --build .<CR>", opts)
keymap("n", "<leader>cr", ":!cmake --build . --target run<CR>", opts)
keymap("n", "<leader>ct", ":!ctest<CR>", opts)
keymap("n", "<leader>cb", ":!cmr<CR>", opts) -- cmr: my own build alias, not a typo

-- MATLAB, headless so it doesn't try to open a GUI over SSH
keymap("n", "<leader>rm", ":w<CR>:!matlab -nojvm -nosplash -nodesktop -r \"run('%:p')\"<CR>", opts)

-- Buffer navigation
keymap("n", "<leader>bn", ":bnext<CR>", opts)
keymap("n", "<leader>bp", ":bprev<CR>", opts)
keymap("n", "<leader>bd", ":bdelete<CR>", opts)

-- Tab navigation
keymap("n", "<leader>tn", ":tabnext<CR>", opts)
keymap("n", "<leader>tp", ":tabprev<CR>", opts)
keymap("n", "<leader>to", ":tabnew<CR>", opts)
keymap("n", "<leader>tc", ":tabclose<CR>", opts)

-- Page navigation
keymap("n", "<leader>pd", "<PageDown>", opts)
keymap("n", "<leader>pu", "<PageUp>", opts)

-- LSP keymaps, K deliberately overridden — lspsaga's float beats the builtin one
keymap("n", "K", ":Lspsaga hover_doc ++keep<CR>", opts)
keymap("n", "<leader>rn", ":Lspsaga rename<CR>", opts)
keymap("n", "[d", "<cmd>Lspsaga diagnostic_jump_prev<CR>", opts)
keymap("n", "]d", "<cmd>Lspsaga diagnostic_jump_next<CR>", opts)
keymap("n", "<leader>df", vim.lsp.buf.format, opts)
keymap("n", "gf", "<cmd>Lspsaga finder<CR>", opts)
keymap("n", "gp", "<cmd>Lspsaga peek_definition<CR>", opts)
keymap("n", "gP", "<cmd>Lspsaga peek_type_definition<CR>", opts)
keymap("n", "<leader>o", "<cmd>Lspsaga outline<CR>", opts)
keymap("n", "<leader>ci", "<cmd>Lspsaga incoming_calls<CR>", opts)
keymap("n", "<leader>co", "<cmd>Lspsaga outgoing_calls<CR>", opts)
keymap({ "n", "x" }, "<leader>ca", "<cmd>Lspsaga code_action<CR>", opts)

keymap("n", "<leader>xx", "<cmd>Lspsaga show_workspace_diagnostics<CR>", opts)
keymap("n", "<leader>xX", "<cmd>Lspsaga show_buf_diagnostics<CR>", opts)
keymap("n", "<leader>xc", "<cmd>Lspsaga show_cursor_diagnostics<CR>", opts)
keymap("n", "<leader>cs", "<cmd>Lspsaga outline<CR>", opts)
keymap("n", "<leader>cl", "<cmd>Lspsaga finder<CR>", opts)

-- yank/paste to system clipboard without enabling unnamedplus globally
-- (unnamedplus hijacks every delete too, didn't want that)
keymap({ "n", "x" }, "<leader>y", [["+y]], { desc = "Yank to system clipboard" })
keymap("n", "<leader>Y", [["+Y]], { desc = "Yank line to system clipboard" })
keymap("n", "<leader>p", [["+p]], { desc = "Paste from system clipboard" })
keymap("n", "<leader>P", [["+P]], { desc = "Paste before from system clipboard" })

-- c_formatter_42 rewrites the file on disk, :edit! throws away the stale buffer
keymap("n", "<leader>cf", ":!c_formatter_42 %<CR>:edit!<CR>", opts)
