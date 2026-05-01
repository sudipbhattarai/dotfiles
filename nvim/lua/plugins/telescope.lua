return {
	{
		"nvim-telescope/telescope.nvim",
		tag = "0.1.8",
		dependencies = { "nvim-lua/plenary.nvim" },
		config = function()
			local builtin = require("telescope.builtin")
			vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Telescope find files" })
			vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "Telescope live grep" })
			-- vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "Telescope buffers" })
			vim.keymap.set("n", "<leader>fd", function()
				builtin.lsp_document_symbols({ symbols = { "method", "function" } })
			end, { desc = "Telescope document symbols" })
			vim.keymap.set("n", "<leader>fh", builtin.help_tags, { desc = "Telescope help_tags" })
			vim.keymap.set(
				"n",
				"<leader>fs",
				"<cmd>Telescope grep_string<cr>",
				{ desc = "Telescope grep string under cursor in cwd" }
			)
		end,
	},
	{
		"nvim-telescope/Telescope-ui-select.nvim", -- Telescope like code_action plug
		config = function()
			require("telescope").setup({
				extensions = {
					["ui-select"] = {
						require("telescope.themes").get_dropdown({}),
					},
				},
			})
			require("telescope").load_extension("ui-select")
		end,
	},
}
