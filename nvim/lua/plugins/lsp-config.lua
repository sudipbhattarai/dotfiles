return {
    {
        "mason-org/mason.nvim", -- LSP servers, linters, formatters installer
        opts = {},
        config = function()
            require("mason").setup()
        end,
    },
    {
        "mason-org/mason-lspconfig.nvim", -- Bridge for Mason and nvim-lspconfig
        opts = {},
        dependencies = {
            { "mason-org/mason.nvim", opts = {} },
            "neovim/nvim-lspconfig",
        },
        config = function()
            require("mason-lspconfig").setup({
                ensure_installed = { "lua_ls", "clangd", "pyright", "texlab" },
                -- automatic_installation = { enable = true },
            })
        end,
    },
    {

        "neovim/nvim-lspconfig",
        config = function()
            -- local lspconfig = require("lspconfig")
            local capabilities = vim.lsp.protocol.make_client_capabilities()

            -- Lua
            vim.lsp.config("lua_ls", {
                settings = { Lua = { diagnostics = { globals = { "vim" } } } },
                capabilities = capabilities,
            })
            vim.lsp.enable("lua_ls")

            -- C/C++ (clangd)
            vim.lsp.config("clangd", {
                -- If you prefer Homebrew LLVM, uncomment:
                -- cmd = { '/opt/homebrew/opt/llvm/bin/clangd' },
                capabilities = capabilities,
            })
            vim.lsp.enable("clangd")

            -- Python
            vim.lsp.config("pyright", {
                capabilities = capabilities,
            })
            vim.lsp.enable("pyright")

            -- Enable servers (call once per server)
            vim.lsp.enable("texlab")

            -- Harper_ls for grammar
            vim.lsp.config("harper_ls", {
                capabilities = capabilities,
            })
            vim.lsp.enable("harper_ls")

            -- Keymaps for LSP
            vim.keymap.set("n", "K", vim.lsp.buf.hover, { desc = "Show hover information" })
            vim.keymap.set("n", "gD", vim.lsp.buf.declaration, { desc = "Go to declaration" })
            vim.keymap.set("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition" })
            vim.keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, { desc = "Code action" })
            vim.keymap.set("n", "<leader>]", vim.diagnostic.goto_next, { desc = "Go to next diagnostic" })
            vim.keymap.set("n", "<leader>[", vim.diagnostic.goto_prev, { desc = "Go to previous diagnostic" })

            -- Function to toggle diagnostics
            local diagnostics_enabled = true
            local function toggle_diagnostics()
                if diagnostics_enabled then
                    vim.diagnostic.disable() -- Disable diagnostics
                    print("Diagnostics disabled")
                else
                    vim.diagnostic.enable() -- Re-enable diagnostics
                    print("Diagnostics enabled")
                end
                diagnostics_enabled = not diagnostics_enabled
            end

            -- Map to toggle diagnostics
            vim.keymap.set("n", "<leader>cd", toggle_diagnostics, { desc = "Toggle diagnostics" })
        end,
    },
}
