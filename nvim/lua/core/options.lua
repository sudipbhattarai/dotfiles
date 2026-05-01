-- Vim options
local opt = vim.opt
local cmd = vim.cmd

cmd("let g:netrw_liststyle=3")
cmd("set expandtab")
cmd("set tabstop=4")
cmd("set shiftwidth=4")
cmd("set formatoptions-=cro") -- c: autowrap comment, r: automatically insert comment on pressing enter, o: automatically insert comment on pressing o,
-- Basic settings
cmd("syntax on")              -- Enable syntax highlighting
cmd("set number")

vim.o.relativenumber = true

-- Search settings
opt.ignorecase = true -- Ignore case when searching
opt.smartcase = true  -- If mixed case included, then case sensitive

-- Color settings
opt.termguicolors = true
opt.background = "dark" --color scheme that can be light or dark will be set to dark
opt.signcolumn = "yes"  -- Always show sign column

-- Indentation settings
opt.autoindent = true  -- Copy indent from current line when starting a new line
opt.smartindent = true -- Do smart autoindenting when starting a new line

-- Backspace settings
opt.backspace = "indent,eol,start" -- Allow backspacing over everything in insert mode

-- Clipboard settings
opt.clipboard = "" --"unnamedplus": Use system clipboard as default register

-- Undo settings
opt.undofile = true                                        -- Save undo history to file
opt.undolevels = 1000                                      -- Maximum number of changes that can be undone
vim.o.undodir = vim.fn.expand("~/.local/state/nvim/undo/") -- Set undo directory

-- Backups settings
vim.o.swapfile = true
vim.o.directory = vim.fn.expand("~/.local/state/nvim/swap/")   -- Set swap directory
vim.o.backup = true
vim.o.backupdir = vim.fn.expand("~/.local/state/nvim/backup/") -- Set backup directory

-- Formatting settings
-- opt.formatoptions:remove("cro") -- c: autowrap comment, r: automatically insert comment on pressing enter, o: automatically insert comment on pressing o,
vim.opt.winborder = "rounded" -- use in after nvim 0.11

-- Foldings
opt.foldmethod = "expr"
opt.foldexpr = "nvim_treesitter#foldexpr()"
opt.foldlevel = 99
