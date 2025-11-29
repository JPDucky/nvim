vim.g.mapleader = " "
vim.g.maplocalleader = ","
--
-- import standard config files --
require("config.core_config")
require("config.autocmds")
require("config.lazy")

vim.o.background = "dark"
vim.cmd("colorscheme gruvbox")

if vim.g.vscode then
    -- VSCode extension
else
    -- ordinary Neovim
end
