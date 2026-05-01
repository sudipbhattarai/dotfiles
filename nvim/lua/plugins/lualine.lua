return {
	'nvim-lualine/lualine.nvim', -- Status line configuration
	config = function()
		require('lualine').setup({
			options = {
				theme = 'auto'
			}
		})
	end
}
