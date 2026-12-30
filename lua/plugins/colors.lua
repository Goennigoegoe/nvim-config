return {
	{
		"rebelot/kanagawa.nvim",
		config = function()
			vim.cmd.colorscheme("kanagawa")
		end
	},

	{
		"nvim-lualine/lualine.nvim",
		dependencies = {
			"nvim-tree/nvim-web-devicons"
		},
		opts = {
			theme = "kanagawa",
			sections = {
				lualine_a = { "mode" },
				lualine_b = { "filename" },
				lualine_c = { },
				lualine_x = { },
				lualine_y = { },
				lualine_z = { "location" }
			},
		}
	}
}
