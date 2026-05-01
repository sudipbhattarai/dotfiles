require("core.keymaps")
require("core.options")

-- Creates a path to the Neovim directory
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

-- Checks whether that path exists (i.e. checks whether or not you already have lazy installed)
if not vim.loop.fs_stat(lazypath) then --install
    vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable", -- latest stable release
        lazypath,
    })
end

-- Add lazy to Neovim's runtimepath
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
    require("plugins.autocompletion"),
    require("plugins.autoformatting"),
    require("plugins.bufferline"),
    require("plugins.colortheme"),
    require("plugins.dap-config"),
    require("plugins.lsp-config"),
    require("plugins.lualine"),
    require("plugins.neo-tree"),
    require("plugins.telescope"),
    require("plugins.treesitter"),
    require("plugins.vimtex"),
    require("plugins.misc"),
    require("plugins.indent-blankline"),
    require("plugins.autopairs"),
    require("plugins.markdown"),
    require("plugins.vim-tmux-navigator"),
    require("plugins.git-stuffs"),
    require("plugins.undotree"),
    require("plugins.codeassist"),
})

-- colortheme
-- vim.cmd("colorscheme catppuccin")
vim.cmd("colorscheme tokyonight")
