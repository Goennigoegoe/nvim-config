require("config.options")
require("config.keybinds")
require("config.lazy")
require("greeter.greeter").setup();

vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

require("nvim-tree").setup()
