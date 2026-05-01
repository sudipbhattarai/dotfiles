return {
    {
        "monkoose/neocodeium",
        event = "InsertEnter",
        config = function()
            local neocodeium = require("neocodeium")
            neocodeium.setup()
            -- Key bindings for NeoCodeium
            vim.keymap.set("i", "<C-\\>", function()
                neocodeium.accept()
            end) -- Accept suggestion
            vim.keymap.set("i", "<C-|>", function()
                neocodeium.accept_word()
            end) -- Accept word
            vim.keymap.set("i", "<C-]>", function()
                neocodeium.cycle_or_complete()
            end) -- Cycle suggestions
            vim.keymap.set("i", "<C-[>", function()
                neocodeium.clear()
            end) -- Clear suggestion
        end,
    },
    {
        "hrsh7th/nvim-cmp",
        lazy = true,
        event = "InsertEnter",
        dependencies = {
            {
                "L3MON4D3/LuaSnip",
                "rafamadriz/friendly-snippets", -- contains a variety of premade snippets.
                "saadparwaiz1/cmp_luasnip", -- for autocompletion with LuaSnip
                "hrsh7th/cmp-nvim-lsp", -- completion source for LSPLua
                "hrsh7th/cmp-nvim-lsp-signature-help",
                "hrsh7th/cmp-buffer", -- completion source for buffer words
                "hrsh7th/cmp-path", -- completion source for filesystem paths
                "kdheepak/cmp-latex-symbols",
            },
        },
        config = function()
            -- See `:help cmp`
            local cmp = require("cmp")
            local luasnip = require("luasnip")
            local neocodeium = require("neocodeium")

            require("luasnip.loaders.from_vscode").lazy_load() -- Load friendly snippets
            require("luasnip.loaders.from_lua").load({ paths = "~/.config/nvim/lua/snippets/" })

            luasnip.filetype_extend("markdown", { "tex" })
            luasnip.filetype_extend("myst", { "tex", "markdown" })
            luasnip.filetype_extend("markdown.pandoc", { "tex", "markdown" })

            luasnip.config.setup({})

            -- Ensure NeoCodeium suggestions are cleared when cmp opens
            cmp.event:on("menu_opened", function()
                neocodeium.clear()
            end)

            neocodeium.setup({
                filter = function()
                    return not cmp.visible()
                end,
            })

            cmp.setup({
                snippet = {
                    expand = function(args)
                        luasnip.lsp_expand(args.body)
                    end,
                },
                completion = { completeopt = "menu,menuone,noinsert" },

                mapping = cmp.mapping.preset.insert({
                    ["<Tab>"] = cmp.mapping(function(fallback)
                        if cmp.visible() then
                            cmp.select_next_item()
                        elseif luasnip.expand_or_jumpable() then
                            luasnip.expand_or_jump()
                        else
                            fallback()
                        end
                    end, { "i", "s" }),
                    ["<S-Tab>"] = cmp.mapping(function(fallback)
                        if cmp.visible() then
                            cmp.select_prev_item()
                        elseif luasnip.jumpable(-1) then
                            luasnip.jump(-1)
                        else
                            fallback()
                        end
                    end, { "i", "s" }),
                    ["<C-Space>"] = cmp.mapping.complete(), -- Manually trigger completion
                    ["<C-e>"] = cmp.mapping.abort(),    -- Abort completion
                    ["<CR>"] = cmp.mapping.confirm({ select = true }), -- Confirm completion
                }),

                sources = cmp.config.sources({
                    { name = "nvim_lsp" },
                    { name = "nvim_lsp_signature_help" },
                    { name = "luasnip" },
                    { name = "buffer" },
                    { name = "path" },
                }),

                -- For latex and jupyterbook markdown
                cmp.setup.filetype({ "tex", "markdown", "myst", "markdown.pandoc" }, {
                    sources = cmp.config.sources({
                        { name = "latex_symbols", keyword_length = 2 },
                        { name = "nvim_lsp",      keyword_length = 2 },
                        { name = "luasnip",       keyword_length = 2 },
                        { name = "buffer",        keyword_length = 2 },
                        { name = "path",          keyword_length = 2 },
                    }),
                }),
                formatting = {
                    fields = { "kind", "abbr", "menu" },
                    format = function(entry, vim_item)
                        vim_item.menu = ({
                            nvim_lsp = "[LSP]",
                            luasnip = "[Snippet]",
                            buffer = "[Buffer]",
                            path = "[Path]",
                        })[entry.source.name]
                        return vim_item
                    end,
                },
            })
        end,
    },
    {
        "ray-x/lsp_signature.nvim",
        event = "VeryLazy",
        opts = {
            bind = true, -- Enables the signature help
            hint_enable = true, -- Show inline hints
            floating_window = true, -- Disable floating window, use inline hints
            hint_prefix = "🔍 ", -- Customize hint prefix
            handler_opts = {
                border = "rounded", -- Rounded border for the floating window (if enabled)
            },
        },
        config = function(_, opts)
            require("lsp_signature").setup(opts)
        end,
    },

    --[[ {
		"github/copilot.vim",
		lazy = true,
		event = "InsertEnter", -- load on first insert mode
		config = function()
			-- Function to toggle Copilot
			local function toggle_copilot()
				if vim.g.copilot_enabled == nil then
					vim.g.copilot_enabled = 1 -- Enable by default if not set
				end

				if vim.g.copilot_enabled == 1 then
					vim.g.copilot_enabled = 0
					print("Copilot disabled")
				else
					vim.g.copilot_enabled = 1
					print("Copilot enabled")
				end
			end

			-- Map to toggle Copilot
			vim.keymap.set(
				"n",
				"<leader>cp",
				toggle_copilot,
				{ noremap = true, silent = true, desc = "Toggle copilot" }
			)
			-- -- Copilot keybindings (it is implemented from the keymap file)
			-- vim.keymap.set("n", "<leader>cpd", ":Copilot disable<CR>", { silent = true, noremap = true })
			-- vim.keymap.set("n", "<leader>cpe", ":Copilot enable<CR>", { silent = true, noremap = true })
		end,
	}, ]]
}
