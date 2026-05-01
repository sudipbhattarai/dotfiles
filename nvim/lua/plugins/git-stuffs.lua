return {
    -- 1. The Floating Terminal Window
    {
        "voldikss/vim-floaterm",
        config = function()
            -- Configuration for the floating window appearance
            vim.g.floaterm_width = 0.9
            vim.g.floaterm_height = 0.9
            vim.g.floaterm_title = " Git Shell "

            -- Keymap to toggle Lazygit
            -- Pressing <leader>gg will pop up the Lazygit UI
            vim.keymap.set("n", "<leader>gg", ":FloatermNew --autoclose=2 lazygit<CR>", { desc = "Lazygit" })
        end,
    },

    -- 2. Gitsigns (Keep this for the gutter indicators)
    {
        "lewis6991/gitsigns.nvim",
        opts = {
            on_attach = function(bufnr)
                local gs = package.loaded.gitsigns
                -- Quick stage hunk directly in the file
                vim.keymap.set("n", "<leader>ga", gs.stage_hunk, { buffer = bufnr, desc = "Stage Hunk" })
                -- Preview changes
                vim.keymap.set("n", "<leader>gp", gs.preview_hunk, { buffer = bufnr, desc = "Preview Hunk" })
            end,
        },
    },

    -- 3. Fugitive (Always good to have as a backup for ':G' commands)
    { "tpope/vim-fugitive" },
}
