-- Loaded after LazyVim's defaults. LSP keys (gi, gt, gh) are in plugins/lang.lua
local map = vim.keymap.set

-- Find
map("n", "<leader>pf", LazyVim.pick("files"), { desc = "Find Files" })
map("n", "<C-p>", LazyVim.pick("files"), { desc = "Find Files" })
map("n", "<leader>ps", LazyVim.pick("grep"), { desc = "Search Text" })

-- File tree
map("n", "<C-e>", "<leader>e", { desc = "File Tree", remap = true })

-- Splits (replaces <leader>l for Lazy; use :Lazy)
map("n", "<leader>h", "<C-w>h", { desc = "Go to Left Split" })
map("n", "<leader>j", "<C-w>j", { desc = "Go to Lower Split" })
map("n", "<leader>k", "<C-w>k", { desc = "Go to Upper Split" })
map("n", "<leader>l", "<C-w>l", { desc = "Go to Right Split" })
map("n", "<leader>v", "<C-w>v", { desc = "Split Vertically" })

-- Move selected lines
map("x", "J", ":m '>+1<cr>gv=gv", { desc = "Move Down", silent = true })
map("x", "K", ":m '<-2<cr>gv=gv", { desc = "Move Up", silent = true })
