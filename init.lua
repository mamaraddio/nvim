-- =========================================
--  NeoVim 0.13+ Native Pack + LSP Config
-- =========================================

-- Faster Lua module loading (bytecode cache)
vim.loader.enable()

vim.g.loaded_perl_provider = 0
vim.g.loaded_ruby_provider = 0

-- Leader must be set before mappings / plugin setup
vim.g.maplocalleader = " "
vim.g.mapleader = " "


-- vim.g.mapleader = " "       -- Set <Space> as the global leader key (must happen BEFORE loading keymaps or plugins)
-- vim.g.maplocalleader = "\\" -- Set backslash (\) as the buffer-local leader key (used for filetype-specific shortcuts)


require("config.globals")  -- Carica funzioni custom aggiunte al global runtime _G prima di tutto
require("config.options")  -- Load core editor settings from lua/config/options.lua
require("config.keymaps")  -- Load custom keyboard shortcuts from lua/config/keymaps.lua
require("config.autocmds") -- Load automated event hooks (including auto-reload) from lua/config/autocmds.lua
require("config.lsp")      -- Load automated event hooks (including auto-reload) from lua/config/autocmds.lua
