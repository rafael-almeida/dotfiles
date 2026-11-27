local map = vim.keymap.set

-- Buffer navigation.
map("n", "<S-h>", "<cmd>bprevious<cr>", { desc = "Go to previous buffer" })
map("n", "<S-l>", "<cmd>bnext<cr>", { desc = "Go to next buffer" })
map("n", "<S-q>", "<cmd>bdelete<cr>", { desc = "Delete buffer" })

-- Center scrolling and search results; zv also opens folds around a match.
map("n", "<C-d>", "<C-d>zz", { desc = "Scroll down half a screen and center" })
map("n", "<C-u>", "<C-u>zz", { desc = "Scroll up half a screen and center" })
map("n", "n", "nzzzv", { desc = "Next search match, centered and unfolded" })
map("n", "N", "Nzzzv", { desc = "Previous search match, centered and unfolded" })

-- Copy from the cursor to the end of the current displayed line (not true line).
-- With wrapping enabled, stops at the end of the current screen row instead.
-- With wrapping disabled, this behaves like Neovim's default Y.
map("n", "Y", "yg$", { desc = "Copy to end of displayed line" })

-- Join the next line without moving the cursor; uses mark z to save its position.
map("n", "J", "mzJ`z", { desc = "Join next line without moving cursor" })

-- Discard replaced text so repeated pastes keep the same register.
-- Use Visual mode ("x") rather than Visual and Select modes ("v") so typing p in a snippet placeholder
-- still replaces the selected text instead of triggering this paste mapping.
map("x", "p", '"_dP', { desc = "Paste without overwriting copied text" })

-- Copy and paste using the system clipboard; Y copies whole lines and P pastes before the cursor.
map({ "n", "x" }, "<leader>y", '"+y', { desc = "Copy to clipboard" })
map({ "n", "x" }, "<leader>Y", '"+Y', { desc = "Copy line to clipboard" })
map({ "n", "x" }, "<leader>p", '"+p', { desc = "Paste from clipboard" })
map({ "n", "x" }, "<leader>P", '"+P', { desc = "Paste before from clipboard" })

-- Delete the selected text without overwriting what you last copied or cut.
map("x", "<leader>d", '"_d', { desc = "Delete without replacing register" })

-- Replace the word or selection throughout the file.
-- Treats selected text literally, escaping delimiters, backslashes, and newlines.
-- Visual mode stores the selected text in register z, replacing its previous contents.
map("n", "<leader>S", ":%s/<C-r><C-w>//gI<Left><Left><Left>", { desc = "Replace word" })
map(
  "x",
  "<leader>S",
  [["zy:%s/\V<C-r>=substitute(escape(@z, '/\'), "\n", '\\n', 'g')<CR>//gI<Left><Left><Left>]],
  { desc = "Replace selection" }
)

-- Many terminals encode Ctrl-/ as Ctrl-_. Both toggle native commenting.
-- gcc/gc are mappings themselves, so remap must be enabled to invoke them.
map("n", "<C-/>", "gcc", { desc = "Toggle line comment", remap = true })
map("n", "<C-_>", "gcc", { desc = "Toggle line comment", remap = true })
map("x", "<C-/>", "gc", { desc = "Toggle comment", remap = true })
map("x", "<C-_>", "gc", { desc = "Toggle comment", remap = true })

-- Indent with > or unindent with <; keep Visual selections active for repeated adjustments.
map("n", "<", "<<", { desc = "Unindent line" })
map("n", ">", ">>", { desc = "Indent line" })
map("x", "<", "<gv", { desc = "Unindent selection and keep it selected" })
map("x", ">", ">gv", { desc = "Indent selection and keep it selected" })

-- Toggle spell checking in the current window, for any file type.
-- Set only the local value (like :setlocal) so the global default stays off.
map("n", "<leader>ts", function()
  vim.opt_local.spell = not vim.opt_local.spell:get()
end, { desc = "Toggle spell checking" })

-- Move line up and down.
map("n", "<A-k>", "<cmd>move .-2<cr>==", { desc = "Move line up", silent = true })
map("n", "<A-j>", "<cmd>move .+1<cr>==", { desc = "Move line down", silent = true })
map("x", "<A-k>", ":move '<-2<cr>gv=gv", { desc = "Move line up", silent = true })
map("x", "<A-j>", ":move '>+1<cr>gv=gv", { desc = "Move line down", silent = true })
map("i", "<A-k>", "<Esc><cmd>move .-2<cr>==gi", { desc = "Move line up", silent = true })
map("i", "<A-j>", "<Esc><cmd>move .+1<cr>==gi", { desc = "Move line down", silent = true })
