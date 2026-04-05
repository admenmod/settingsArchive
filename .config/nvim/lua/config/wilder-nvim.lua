local wilder = require('wilder')

wilder.setup({ modes = { ':', '/', '?' } })

wilder.set_option('pipeline', {
	wilder.branch(
		wilder.cmdline_pipeline({
			fuzzy = 2, -- fuzzy search уровня 2
			fuzzy_filter = wilder.lua_fzy_filter(),
		}),
		wilder.vim_search_pipeline()
	)
})

wilder.set_option('renderer', wilder.renderer_mux({
	[':'] = wilder.popupmenu_renderer({
		highlighter = wilder.highlighter_with_gradient({
				wilder.lua_fzy_highlighter(), -- быстрая и точная подсветка
		}),
		highlights = {
			accent = wilder.make_hl('WilderAccent', 'Pmenu', {{a = 1}, {foreground = '#f4468f'}}),
		},
		left = { ' ', wilder.popupmenu_devicons() }, -- иконки слева
		right = { ' ', wilder.popupmenu_scrollbar() }, -- scrollbar справа
		pumblend = 20, -- прозрачность popup меню (если поддерживается)
		max_height = '75%', -- максимальная высота меню
		min_width = '30%',
		prompt_position = 'top', -- ввод сверху
	}),
	['/'] = wilder.wildmenu_renderer({
		highlighter = wilder.highlighter_with_gradient({
			wilder.lua_fzy_highlighter(),
		}),
		separator = ' · ',
	}),
}))

-- Настройте маппинги для быстрой навигации
vim.cmd([[
	cnoremap <expr> <Down> wilder#in_context() ? wilder#next() : "\<Down>"
	cnoremap <expr> <Up>	 wilder#in_context() ? wilder#previous() : "\<Up>"
	cnoremap <expr> <CR>	 wilder#in_context() ? wilder#accept() : "\<CR>"
]])
