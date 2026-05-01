return {
    {
        "numToStr/Comment.nvim",
        -- event = "BufEnter",
        -- init = function()
        --     vim.opt.formatoptions:remove("cro")
        -- end,
        opts = {
            -- add any options here
        },
    },
    {
        "cameron-wags/rainbow_csv.nvim",
        lazy = true,
        config = true,
        ft = {
            "csv",
            "tsv",
            "csv_semicolon",
            "csv_whitespace",
            "csv_pipe",
            "rfc_csv",
            "rfc_semicolon",
        },
        cmd = {
            "RainbowDelim",
            "RainbowDelimSimple",
            "RainbowDelimQuoted",
            "RainbowMultiDelim",
        },
    },
    {
        "hat0uma/csvview.nvim",
        event = "VeryLazy",
        ft = { "csv" },
        cmd = { "CsvViewEnable", "CsvViewDisable", "CsvViewToggle" },
        opts = {
            parser = { comments = { "#", "//" } },
            keymaps = {
                -- Text objects for selecting fields
                jump_next_field_end = { "<Tab>", mode = { "n", "v" } },
                jump_prev_field_end = { "<S-Tab>", mode = { "n", "v" } },
                jump_next_row = { "<Enter>", mode = { "n", "v" } },
                jump_prev_row = { "<S-Enter>", mode = { "n", "v" } },
                -- Toggle with display border
            },
        },
        keys = {
            {
                "<leader>cv",
                "<cmd>CsvViewToggle display_mode=border header_lnum=1<CR>",
                desc = "Toggle CSV view",
            },
        },
    },
    {
        "goolord/alpha-nvim",
        -- dependencies = { 'echasnovski/mini.icons' },
        dependencies = { "nvim-tree/nvim-web-devicons" },
        config = function()
            local startify = require("alpha.themes.startify")
            -- available: devicons, mini, default is mini
            -- if provider not loaded and enabled is true, it will try to use another provider
            startify.file_icons.provider = "devicons"
            require("alpha").setup(startify.config)
        end,
    },
    {
        --WhichKey
        "folke/which-key.nvim",
        event = "VeryLazy",
        init = function()
            vim.o.timeout = true
            vim.o.timeoutlen = 500
        end,
    },
    {
        "sindrets/diffview.nvim",
        -- event = "InsertEnter",
    },
    {
        "esmuellert/codediff.nvim",
        dependencies = { "MunifTanjim/nui.nvim" },
        cmd = "CodeDiff",
    },
    {
        "karb94/neoscroll.nvim",
    },
    {
        -- Foldings
        "kevinhwang91/nvim-ufo",
        dependencies = {
            "kevinhwang91/promise-async",
        },
    },
    {
        "hedyhli/outline.nvim",
        config = function()
            -- Example mapping to toggle outline
            vim.keymap.set("n", "<leader>ot", "<cmd>Outline<CR>", { desc = "Toggle Outline" })

            require("outline").setup({
                -- Your setup opts here (leave empty to use defaults)
            })
        end,
    },
    {
        "folke/flash.nvim",
        event = "VeryLazy",
        opts = {},
        -- stylua: ignore
        keys = {
            { "<leader>ls", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash" },
        },
    },
    { -- UI for messages, cmdline and popupmenu
        "folke/noice.nvim",
        event = "VeryLazy",
        dependencies = {
            "MunifTanjim/nui.nvim",
            -- "rcarriage/nvim-notify",
        },
        opts = {
            cmdline = {
                view = "cmdline_popup",
            },
        },
    },
}
