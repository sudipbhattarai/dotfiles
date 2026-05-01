return {
	-- 1. Neogit: The "Interactive" way to stage and commit
	{
		"NeogitOrg/neogit",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"sindrets/diffview.nvim", -- Optional but highly recommended for diffs
			"nvim-telescope/telescope.nvim",
		},
		config = function()
			local neogit = require("neogit")
			neogit.setup({})

			-- Open the full Git status board
			vim.keymap.set("n", "<leader>gg", neogit.open, { desc = "Neogit Status" })
			-- Go straight to the commit popup
			vim.keymap.set("n", "<leader>gc", ":Neogit commit<CR>", { desc = "Git Commit" })
		end,
	},

	-- 2. Gitsigns: The "Fast" way to stage directly from the code
	{
		"lewis6991/gitsigns.nvim",
		opts = {
			on_attach = function(bufnr)
				local gs = package.loaded.gitsigns

				-- Stage the specific Hunk (block of code) your cursor is on
				vim.keymap.set("n", "<leader>ga", gs.stage_hunk, { buffer = bufnr, desc = "Stage Hunk" })
				-- Undo the stage for that hunk
				vim.keymap.set("n", "<leader>gu", gs.undo_stage_hunk, { buffer = bufnr, desc = "Undo Stage Hunk" })
				-- Stage the entire file
				vim.keymap.set("n", "<leader>gA", gs.stage_buffer, { buffer = bufnr, desc = "Stage File" })
				-- Preview what you're about to stage
				vim.keymap.set("n", "<leader>gp", gs.preview_hunk, { buffer = bufnr, desc = "Preview Hunk" })
			end,
		},
	},

	-- 3. Fugitive: Keep it for the ':G' command and merging
	{ "tpope/vim-fugitive" },
}
