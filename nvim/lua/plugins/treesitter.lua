return {
	"nvim-treesitter/nvim-treesitter",
	build = ":TSUpdate",
	dependencies = {
		"windwp/nvim-ts-autotag",
	},
	config = function()
		local config = require("nvim-treesitter.configs")
		config.setup({
			highlight = { enable = true },
			indent = { enable = true },
			autotag = { enable = true },
			ensure_installed = {
				"lua",
				"python",
				"c",
				"cpp",
				"bash",
				"vim",
				"markdown",
				"markdown_inline",
				"latex",
				"toml",
				"gitignore",
				"json",
				"query",
			},
			incremental_selection = {
				enable = true,
				disable = { "latex" },
				keymaps = {
					init_selection = "<C-space>",
					node_incremental = "<C-space>",
					scope_incremental = false,
					node_decremental = "<bs>",
				},
			},
		})
	end,
}
