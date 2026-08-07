local map = vim.keymap.set
local opts = { noremap = true, silent = true }
   
-- Leader key
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Better window navigation
map("n", "<C-h>", "<C-w>h", opts)
map("n", "<C-j>", "<C-w>j", opts)
map("n", "<C-k>", "<C-w>k", opts)
map("n", "<C-l>", "<C-w>l", opts)

-- Resize windows
map("n", "<C-Up>", ":resize +2<CR>", opts)
map("n", "<C-Down>", ":resize -2<CR>", opts)
map("n", "<C-Left>", ":vertical resize -2<CR>", opts)
map("n", "<C-Right>", ":vertical resize +2<CR>", opts)

-- Move lines up and down in visual mode
map("v", "<A-j>", ":m .+1<CR>==", opts)
map("v", "<A-k>", ":m .-2<CR>==", opts)

-- Stay in indent mode
map("v", "<", "<gv", opts)
map("v", ">", ">gv", opts)

-- Clear search highlight
map("n", "<leader>nh", ":nohl<CR>", opts)

-- Save and quit
map("n", "<leader>w", ":w<CR>", opts)
map("n", "<leader>q", ":q<CR>", opts)
map("n", "<leader>wq", ":wq<CR>", opts)

-- Split windows
map("n", "<leader>sv", ":vsp<CR>", opts)
map("n", "<leader>sh", ":sp<CR>", opts)
map("n", "<leader>sx", ":close<CR>", opts)

-- Buffers
map("n", "<leader>bn", ":bnext<CR>", opts)
map("n", "<leader>bp", ":bprev<CR>", opts)
map("n", "<leader>bd", ":bd<CR>", opts)

-- Better paste (dont replace clipboard on paste)
map("v", "p", '"_dP', opts)

-- Delete without yanking
map("n", "<leader>d", '"_d', opts)
map("v", "<leader>d", '"_d', opts)

-- File tree
map("n", "<leader>e", ":NvimTreeToggle<CR>", opts)
map("n", "<leader>ef", ":NvimTreeFocus<CR>", opts)

-- Telescope
map("n", "<leader>ff", ":Telescope find_files<CR>", opts)
map("n", "<leader>fg", ":Telescope live_grep<CR>", opts)
map("n", "<leader>fb", ":Telescope buffers<CR>", opts)
map("n", "<leader>fh", ":Telescope help_tags<CR>", opts)


-- LSP
map("n", "gd", vim.lsp.buf.definition, opts)
map("n", "gD", vim.lsp.buf.declaration, opts)
map("n", "gr", vim.lsp.buf.references, opts)
map("n", "gi", vim.lsp.buf.implementation, opts)
map("n", "K", vim.lsp.buf.hover, opts)
map("n", "<leader>rn", vim.lsp.buf.rename, opts)
map("n", "<leader>ca", vim.lsp.buf.code_action, opts)
map("n", "<leader>fd", vim.lsp.buf.format, opts)
map("n", "[d", vim.diagnostic.goto_prev, opts)
map("n", "]d", vim.diagnostic.goto_next, opts)
map("n", "<leader>dl", vim.diagnostic.setloclist, opts)

-- Debugger
map("n", "<F6>", "<cmd>DapToggleBreakpoint<CR>", opts)
map("n", "<F5>", "<cmd>DapContinue<CR>", opts)
map("n", "<F7>", "<cmd>DapStepOver<CR>", opts)
map("n", "<F8>", "<cmd>DapStepInto<CR>", opts)
map("n", "<F9>", "<cmd>DapTerminate<CR>", opts)
map("n", "<F10>", "<cmd>lua require('dapui').toggle()<CR>", opts)
