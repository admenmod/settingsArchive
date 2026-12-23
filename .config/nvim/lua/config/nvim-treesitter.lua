local ok, configs = pcall(require, 'nvim-treesitter.configs')

if ok then
	configs.setup {
		ensure_installed = {
			'vim', 'regex', 'http', 'bash', 'markdown', 'html', 'css', 'json', 'yaml', 'comment', 'dockerfile',
			'javascript', 'typescript', 'python', 'java', 'kotlin', 'lua', 'php',
			'c', 'cpp', 'c_sharp', 'rust', 'perl', 'dart', 'go', 'scala', 'haskell',
			'vue', 'jsdoc', 'gdscript'
		},
		sync_install = false,
		highlight = {
			enable = true,
			additional_vim_regex_highlighting = true,
		},
	}
else
	local ts = require('nvim-treesitter')
	ts.setup {
		install_dir = vim.fn.stdpath('data') .. '/site',
	}

	vim.api.nvim_create_autocmd('FileType', {
		callback = function(args)
			pcall(vim.treesitter.start, args.buf)
		end,
	})
end
