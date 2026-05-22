vim.g.mapleader = " "
vim.g.maplocalleader = " "

local keymap = vim.keymap.set

-- General improvements
keymap("n", "<Leader>w", "<cmd>w<CR>", { noremap = true, silent = true, desc = "Save file" })
keymap("n", "<Leader>q", "<cmd>q<CR>", { noremap = true, silent = true, desc = "Quit" })
keymap("n", "<Leader>x", "<cmd>wq<CR>", { noremap = true, silent = true, desc = "Write and quit" })
keymap("n", "<Leader>W", "<cmd>wa<CR>", { noremap = true, silent = true, desc = "Save all files" })
keymap("n", "<Leader>Q", "<cmd>q!<CR>", { noremap = true, silent = true, desc = "Force quit" })
keymap("n", "<Leader>X", "<cmd>wqa<CR>", { noremap = true, silent = true, desc = "Save and quit all" })
keymap("n", "<Leader>oo", "o<Esc>", { noremap = true, silent = true, desc = "Open new blank line below" })
keymap("i", "jk", "<Esc>", { noremap = true, silent = true, desc = "Exit insert mode with jk" })
keymap("i", "kj", "<Esc>", { noremap = true, silent = true, desc = "Exit insert mode with kj" })
keymap("i", "<Esc>", "<Esc>", { noremap = true, silent = true, desc = "Exit insert mode with Esc" })
keymap("n", "<Esc>", function()
	if vim.v.hlsearch == 1 then
		vim.cmd("nohlsearch")
	end
end, { noremap = true, silent = true, desc = "Clear search highlights when needed" })

-- Window management
keymap("n", "<Leader>h", "<C-w>h", { noremap = true, silent = true, desc = "Move to the left window" })
keymap("n", "<Leader>j", "<C-w>j", { noremap = true, silent = true, desc = "Move to the window below" })
keymap("n", "<Leader>k", "<C-w>k", { noremap = true, silent = true, desc = "Move to the window above" })
keymap("n", "<Leader>l", "<C-w>l", { noremap = true, silent = true, desc = "Move to the right window" })
keymap("n", "<Leader>H", "<C-w>5<", { noremap = true, silent = true, desc = "Increase width to the left" })
keymap("n", "<Leader>L", "<C-w>5>", { noremap = true, silent = true, desc = "Increase width to the right" })
keymap("n", "<Leader>+", "<C-w>5+", { noremap = true, silent = true, desc = "Increase height" })
keymap("n", "<Leader>-", "<C-w>5-", { noremap = true, silent = true, desc = "Decrease height" })
keymap("n", "<Leader>=", "<C-w>=", { noremap = true, silent = true, desc = "Equalize splits" })

-- Buffer navigation
keymap("n", "<Leader>bn", "<cmd>bnext<CR>", { noremap = true, silent = true, desc = "Next buffer" })
keymap("n", "<S-Tab>", "<cmd>bnext<CR>", { noremap = true, silent = true, desc = "Next buffer" })
keymap("n", "<Leader>bp", "<cmd>bprevious<CR>", { noremap = true, silent = true, desc = "Previous buffer" })
keymap("n", "<Leader>bd", "<cmd>bdelete<CR>", { noremap = true, silent = true, desc = "Delete buffer" })

-- General navigation
keymap("n", "H", "^", { noremap = true, silent = true, desc = "Move to the beginning of the line" })
keymap("n", "L", "$", { noremap = true, silent = true, desc = "Move to the end of the line" })

-- Better indenting in visual mode
keymap("v", "<", "<gv", { noremap = true, silent = true, desc = "Indent left in visual mode" })
keymap("v", ">", ">gv", { noremap = true, silent = true, desc = "Indent right in visual mode" })

-- Clipboard
keymap({ "n", "v" }, "<Leader>y", '"+y', { noremap = true, silent = true, desc = "Yank to system clipboard" })
keymap({ "n", "v" }, "<Leader>pp", '"+p', { noremap = true, silent = true, desc = "Paste from system clipboard" })

-- Tabs
keymap("n", "<Leader>tn", "<cmd>tabnew<CR>", { noremap = true, silent = true, desc = "Open new tab" })
keymap("n", "<Leader>tc", "<cmd>tabclose<CR>", { noremap = true, silent = true, desc = "Close current tab" })
keymap("n", "<Leader>to", "<cmd>tabonly<CR>", { noremap = true, silent = true, desc = "Close all other tabs" })

-- Line wrapping
-- keymap("n", "<Leader>lw", "<cmd>set wrap!<CR>", { noremap = true, silent = true, desc = "Toggle line wrapping" })

-- Foldings
keymap("n", "<leader>z", "za", { desc = "Toggle fold at cursor" })

-- Run push script
vim.keymap.set("n", "<Leader>ps", function()
	if vim.fn.filereadable("./push") == 1 then
		vim.cmd("!./push")
	else
		print("Error: ./push not found!")
	end
end, { noremap = true, silent = true, desc = "Run ./push script if exists" })

-- Smart Runner for ROOT (.C) and Python (.py)
function RunROOTMacro()
	local file = vim.fn.expand("%:p")

	-- Check if floaterm exists
	local buf = vim.fn.bufnr("rootterm")

	if buf == -1 then
		vim.cmd("FloatermNew --name=rootterm --autoclose=2 root -l")
	else
		vim.cmd("FloatermShow rootterm")
	end

	vim.cmd("FloatermSend --name=rootterm .x " .. file)
end

vim.keymap.set("n", "<leader>rr", RunROOTMacro, { desc = "Run ROOT macro" })
