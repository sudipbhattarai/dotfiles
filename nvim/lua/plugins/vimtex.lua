return {
    "lervag/vimtex",
    -- lazy = false, -- Load when tex file is opened
    ft = { "tex" },
    config = function()
        vim.g.vimtex_view_method = "skim"  -- Set PDF viewer
        vim.g.vimtex_compiler_method = "latexmk" -- Use latexmk for compilation
        vim.g.vimtex_quickfix_mode = 2
        -- vim.g.vimtex_callback_progpath = "/opt/homebrew/bin/nvr"
        vim.g.vimtex_view_skim_sync = 1
        vim.g.vimtex_view_skim_activate = 0

        -- Force latexmk to emit file:line:error format
        vim.g.vimtex_compiler_latexmk = {
            options = {
                "-pdf",
                "-interaction=nonstopmode",
                "-synctex=1",
                "-file-line-error",
            },
        }

        -- Keymaps
        vim.keymap.set("n", "<leader>lc", ":VimtexCompile<CR>", { silent = true, noremap = true })
        vim.keymap.set("n", "<leader>lv", ":VimtexView<CR>", { silent = true, noremap = true })
    end,
}
