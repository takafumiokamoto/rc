-- clipboard
vim.keymap.set("v", "<D-c>", [["+y]], { desc = "Copy to Clipboard" })
vim.keymap.set("v", "<D-x>", [["+d]], { desc = "Cut to Clipboard" })
vim.keymap.set("n", "<D-a>", "ggVG", { desc = "Select All" })

-- multiline edit
-- "\22" is <C-v> (blockwise Visual). There <C-v> would leave Visual mode, so use the built-in I and A.
vim.keymap.set("x", "I", function()
    return vim.fn.mode() == "\22" and "I" or "<C-v>^I"
end, { expr = true, desc = "Multiline edit from start of line" })
vim.keymap.set("x", "A", function()
    return vim.fn.mode() == "\22" and "A" or "<C-v>$A"
end, { expr = true, desc = "Multiline edit from end of line" })

-- navigation
vim.keymap.set("n", "<C-h>", "<C-w><C-h>", { desc = "Move focus to the left window" })
vim.keymap.set("n", "<C-l>", "<C-w><C-l>", { desc = "Move focus to the right window" })
vim.keymap.set("n", "<C-j>", "<C-w><C-j>", { desc = "Move focus to the lower window" })
vim.keymap.set("n", "<C-k>", "<C-w><C-k>", { desc = "Move focus to the upper window" })

-- tab
vim.keymap.set("n", "<leader>to", "<cmd>tabnew<CR>", { desc = "Open new tab" })
vim.keymap.set("n", "<leader>tx", "<cmd>tabclose<CR>", { desc = "Close current tab" })
vim.keymap.set("n", "<leader>tn", "<cmd>tabn<CR>", { desc = "Go to next tab" })
vim.keymap.set("n", "<leader>tp", "<cmd>tabp<CR>", { desc = "Go to previous tab" })
vim.keymap.set("n", "<leader>tf", "<cmd>tab split<CR>", { desc = "Open current buffer in new tab" })

--split
vim.keymap.set("n", "<leader>v", "<C-w>v", { desc = "Split window vertically" })
vim.keymap.set("n", "<leader>h", "<C-w>s", { desc = "Split window horizontally" })
vim.keymap.set("n", "<leader>se", "<C-w>=", { desc = "Make splits equal size" })
vim.keymap.set("n", "<Right>", "<C-w><", { desc = "Decrease window width" })
vim.keymap.set("n", "<Left>", "<C-w>>", { desc = "Increase window width" })
vim.keymap.set("n", "<Up>", "<C-w>+", { desc = "Increase window height" })
vim.keymap.set("n", "<Down>", "<C-w>-", { desc = "Decrease window height" })
vim.keymap.set("n", "<leader>sx", "<cmd>close<CR>", { desc = "Close current split" })

--buffer
vim.keymap.set("n", "<S-l>", "<cmd>bnext<CR>", { desc = "Go to next buffer" })
vim.keymap.set("n", "<S-h>", "<cmd>bprevious<CR>", { desc = "Go to previous buffer" })

--miscellaneous
vim.keymap.set("i", "jk", "<ESC>", { desc = "Exit insert mode" })
vim.keymap.set("n", "<leader>+", "<C-a>", { desc = "Increment number" })
vim.keymap.set("n", "<leader>-", "<C-x>", { desc = "Decrement number" })
vim.keymap.set("x", "<", "<gv", { desc = "Outdent lines" })
vim.keymap.set("x", ">", ">gv", { desc = "Indent lines" })
vim.keymap.set("x", "J", ":m '>+1<CR>gv=gv", { desc = "Move lines down" })
vim.keymap.set("x", "K", ":m '<-2<CR>gv=gv", { desc = "Move lines up" })

-- Emacs-like editing in Insert and Command-line modes
vim.keymap.set({ "i", "c" }, "<C-f>", "<Right>", { desc = "Forward char" })
vim.keymap.set({ "i", "c" }, "<C-b>", "<Left>", { desc = "Backward char" })
vim.keymap.set("i", "<C-n>", "<Down>", { desc = "Next line" })
vim.keymap.set("i", "<C-p>", "<Up>", { desc = "Previous line" })
vim.keymap.set({ "i", "c" }, "<C-a>", "<Home>", { desc = "Beginning of line" })
vim.keymap.set({ "i", "c" }, "<C-e>", "<End>", { desc = "End of line" })
vim.keymap.set({ "i", "c" }, "<C-d>", "<Del>", { desc = "Delete char forward" })
vim.keymap.set("i", "<C-k>", function()
    return vim.fn.col(".") > #vim.fn.getline(".") and "" or "<C-g>u<C-o>D"
end, { expr = true, desc = "Delete to end of line" })
vim.keymap.set({ "i", "c" }, "<M-f>", "<C-Right>", { desc = "Forward word" })
vim.keymap.set({ "i", "c" }, "<M-b>", "<C-Left>", { desc = "Backward word" })
vim.keymap.set({ "i", "c" }, "<M-BS>", "<C-w>", { desc = "Delete word backward" })
vim.keymap.set("i", "<M-d>", function()
    return vim.fn.col(".") > #vim.fn.getline(".") and "" or "<C-g>u<C-o>dw"
end, { expr = true, desc = "Delete word forward" })

vim.keymap.set("n", "<leader>us", function()
    vim.o.laststatus = vim.o.laststatus == 0 and 3 or 0
    vim.o.cmdheight = vim.o.cmdheight == 0 and 1 or 0
end, { desc = "Toggle status line" })

-- diagnostics
vim.keymap.set("n", "<leader>le", vim.diagnostic.open_float, { desc = "Show Line Diagnostics" })
vim.keymap.set("n", "<leader>lq", vim.diagnostic.setloclist, { desc = "Diagnostic Location List" })
