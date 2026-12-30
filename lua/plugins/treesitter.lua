return {
	"nvim-treesitter/nvim-treesitter",
	build = ":TSUpdate",

	config = function()
		--local configs = require("nvim-treesitter.configs"),
		--configs.setup({
		--	highlight = { enable = true },
		--	indent = { enable = true },
		--	autotage = { enable = true },
		--	ensure_installed = { "c", "lua", "c++" },
		--	auto_install = false
		--})

		require("nvim-treesitter").setup({
			install_dir = vim.fn.stdpath("data") .. "/site"
		})

		vim.treesitter.language.register("c", "lua", "c++", "cpp")
	end
}
