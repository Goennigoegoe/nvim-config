local map = vim.keymap.set

vim.g.mapleader = " "

map("n", "<C-n>", "<cmd>NvimTreeToggle<CR>", { desc = "nvimtree toggle window" })
map("n", "<leader>e", "<cmd>NvimTreeFocus<CR>", { desc = "nvimtree focus window" })

map("n", "<tab>", "<cmd>BufferLineCycleNext<CR>", { desc = "go to next buffer" })
map("n", "<S-tab>", "<cmd>BufferLineCyclePrev<CR>", { desc = "go to previous buffer" })
map("n", "<leader>x", function()
	require("bufdelete").bufdelete(0)
end, { desc = "close current buffer" })

map("n", "<Esc>", "<cmd>noh<CR>", { desc = "clear search highlights" })
