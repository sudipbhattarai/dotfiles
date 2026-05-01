return {
	-- install with npm (node package manager)
	-- It basically use js compiler to convert .md file to html and specific port to dipsly in the default browser
	{
		"iamcco/markdown-preview.nvim",
		cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
		build = "cd app && npm install",
		init = function()
			vim.g.mkdp_filetypes = { "markdown" }
		end,
		ft = { "markdown" },

		-- Keymaps
		vim.keymap.set(
			"n",
			"<leader>mp",
			":MarkdownPreview<CR>",
			{ noremap = true, silent = true, desc = "Start markdown preview" }
		),
		vim.keymap.set(
			"n",
			"<leader>ms",
			":MarkdownPreviewStop<CR>",
			{ noremap = true, silent = true, desc = "Stop markdown preview" }
		),
	},
	{
		"MeanderingProgrammer/render-markdown.nvim",
		dependencies = { "nvim-treesitter/nvim-treesitter", "echasnovski/mini.nvim" }, -- if you use the mini.nvim suite
		config = function()
			require("render-markdown").setup({
				latex = {
					enabled = true,
				},
			})
		end,
		opts = {},
		ft = { "markdown" },

		-- Keymaps
		vim.keymap.set(
			"n",
			"<leader>mr",
			":RenderMarkdown toggle<CR>",
			{ noremap = true, silent = true, desc = "Render markdown toggle" }
		),
	},
}
