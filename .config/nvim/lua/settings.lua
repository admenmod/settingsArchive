local cmd = vim.cmd
local g = vim.g
local opt = vim.opt


-- main setup
opt.number = true
opt.relativenumber = true
opt.undofile = true
opt.cursorline = true
opt.colorcolumn = '120'
opt.autoindent = true
opt.splitright = true
opt.splitbelow = true
opt.spelllang = { 'en_us', 'ru' }

opt.hidden = true
opt.mouse = 'a'
opt.inccommand = 'nosplit'
opt.backup = false
opt.writebackup = false
opt.swapfile = false
opt.encoding = 'utf-8'
opt.ai = true

opt.smarttab = true
opt.smartindent = true
opt.expandtab = false
opt.tabstop = 4
opt.shiftwidth = 4
opt.softtabstop = 4

opt.foldnestmax = 10
opt.foldlevel = 0
opt.foldcolumn = '2'
opt.foldmethod = 'manual'

opt.list = true
opt.listchars:append('tab:▏  ')
opt.termguicolors = true
opt.pumblend = 15

-- 'majutsushi/tagbar'
g.tagbar_compact = 0
g.tagbar_sort = 0

-- setup vscode theme
g.vscode_style = "dark"
g.vscode_transparency = 1
g.vscode_italic_comment = 0

cmd [[ source ~/.config/nvim/lua/settings.vim ]]

require('config/Gitsigns')
require('config/neo-tree')
require('config/lualine')
require('config/bufferline')
require('config/nvim-treesitter')
require('config/todo-comments')

cmd 'source ~/.config/nvim/lua/config/coc.nvim.vim'
-- Заменено на alpha-nvim в plugins.lua:
-- cmd 'source ~/.config/nvim/lua/config/vim-startify.vim'
