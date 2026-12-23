local gh = "https://github.com/"
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"--branch=stable",
		gh .. "folke/lazy.nvim.git",
		lazypath,
	})
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
	"nvim-tree/nvim-web-devicons",

	{
		"gmr458/vscode_modern_theme.nvim",
		lazy = false,
		priority = 1000,
		config = function()
			require("vscode_modern").setup({
				cursorline = true,
				transparent_background = false,
				nvim_tree_darker = true,
			})
			vim.cmd.colorscheme("vscode_modern")
		end,
	},


	{
		"goolord/alpha-nvim",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		config = function()
			require("alpha").setup(require("alpha.themes.startify").config)
		end,
	},

	{ "nvim-lualine/lualine.nvim", dependencies = { "nvim-tree/nvim-web-devicons" } },
	{ "akinsho/bufferline.nvim", dependencies = { "nvim-tree/nvim-web-devicons" } },

	{
		"brenoprata10/nvim-highlight-colors",
		config = function()
			require("nvim-highlight-colors").setup({
				render = "background",
				enable_tailwind = true,
			})
		end,
	},
	{
		"windwp/nvim-ts-autotag",
		dependencies = { "nvim-treesitter/nvim-treesitter" },
		config = function()
			require("nvim-ts-autotag").setup()
		end,
	},

	{
		"kylechui/nvim-surround",
		version = "*",
		event = "VeryLazy",
		config = function()
			require("nvim-surround").setup()
		end,
	},
	{
		"kevinhwang91/nvim-hlslens",
		config = function()
			require("hlslens").setup()
		end,
	},

	{
		"ahmedkhalf/project.nvim",
		config = function()
			require("project_nvim").setup()
		end,
	},

	{
		"uga-rosa/translate.nvim",
		config = function()
			require("translate").setup({})
		end,
	},

	"mbbill/undotree",
	"nvim-lua/popup.nvim",
	"tpope/vim-repeat",
	"mattn/emmet-vim",
	"powerman/vim-plugin-ruscmd",
	"jrudess/vim-foldtext",
	"idanarye/breeze.vim",
	"metakirby5/codi.vim",
	{
		"folke/todo-comments.nvim",
		dependencies = { "nvim-lua/plenary.nvim" },
	},
	{
		"numToStr/Comment.nvim",
		config = function()
			require("Comment").setup()
		end,
	},

	{
		"nvim-telescope/telescope.nvim",
		dependencies = {
			"nvim-lua/plenary.nvim",
			{ "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
		},
		config = function()
			local actions = require("telescope.actions")
			require("telescope").setup({
				defaults = {
					file_ignore_patterns = {
						"node_modules",
						"package%-lock%.json",
						"%.git/",
					},
					preview = {
						treesitter = false,
					},
					mappings = {
						n = {
							["<C-q>"] = false,
							["<C-l>"] = actions.send_to_qflist + actions.open_qflist,
						},
						i = {
							["<C-j>"] = actions.preview_scrolling_down,
							["<C-q>"] = false,
							["<C-l>"] = actions.send_to_qflist + actions.open_qflist,
						},
					},
				},
			})
		end,
	},

	"tpope/vim-fugitive",
	"lewis6991/gitsigns.nvim",

	{
		"nvim-treesitter/nvim-treesitter",
		branch = "master",
		build = ":TSUpdate",
	},
	{
		gh .. "bbfh-dev/tree-sitter-mcfunction",
		dependencies = { "nvim-treesitter/nvim-treesitter" },
		config = function()
			local parser_config = require("nvim-treesitter.parsers").get_parser_configs()
			parser_config.mcfunction = {
				install_info = {
					url = gh .. "bbfh-dev/tree-sitter-mcfunction",
					files = { "src/parser.c" },
					branch = "main",
					generate_requires_npm = false,
					requires_generate_from_grammar = false,
					queries = "queries/mcfunction",
				},
			}
			vim.filetype.add({
				extension = {
					mcfunction = "mcfunction",
				},
			})
		end,
	},


	{
		"neoclide/coc.nvim",
		branch = "release",
	},

	{
		"nvim-neo-tree/neo-tree.nvim",
		branch = "v3.x",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"nvim-tree/nvim-web-devicons",
			"MunifTanjim/nui.nvim",
		},
		config = function()
			require("neo-tree").setup({
				filesystem = {
					follow_current_file = { enabled = true },
					filtered_items = {
						hide_dotfiles = false,
						hide_gitignored = false,
					},
				},
				close_if_last_window = true,
			})
		end,
	},
})
