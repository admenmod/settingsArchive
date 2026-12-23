function! SetDefaultDirectory()
	let cwd = getcwd()
	if len(cwd) > 0
		let $NVIM_CWD = fnameescape(cwd)
		execute 'cd ' . $NVIM_CWD
	endif
endfunction

augroup set_default_directory
	autocmd!
	autocmd BufNewFile * call SetDefaultDirectory()
augroup end

if exists('$NVIM_CWD') && isdirectory($NVIM_CWD)
	execute 'cd ' . fnameescape($NVIM_CWD)
endif


augroup AutoSaveFolds
	autocmd!
	autocmd BufWinLeave,BufWritePost ?* if &buftype == '' && expand('%') != '' | silent! mkview! | endif
	autocmd BufWinEnter ?* if &buftype == '' && expand('%') != '' | silent! loadview | endif
augroup end


" SAVING ~/.UNDODIR
if has("persistent_undo")
	let target_path = expand('~/.undodir')

	if !isdirectory(target_path)
		call mkdir(target_path, 'p', 0700)
	endif

	let &undodir=target_path
	set undofile
endif

augroup YankHighlight
	autocmd!
	autocmd TextYankPost * silent! lua vim.highlight.on_yank{higroup="IncSearch", timeout=700}
augroup end

augroup AutoTSEnable
	autocmd!
	autocmd VimEnter * silent! TSEnable highlight indent incremental_selection
augroup end


set sessionoptions=blank,buffers,curdir,help,tabpages,winsize,terminal
set signcolumn=yes

let g:rooter_resolve_links = 1
let g:rooter_patterns = ['package.json', 'Makefile', '.git', '_darcs', '.hg', '.bzr', '.svn']

let g:nvim_tree_symlink_arrow = ' ➛ '

let g:neotree_default_open = 1
let g:neotree_follow_symlink = 1
let g:neotree_symlink_arrow = '->'
let g:neotree_file_icon_char_symlink = ''


highlight CocFloating guibg=#333333
highlight DapUIWatchesError guibg=#333333
highlight FgCocFloatBorderBgCocFloating gui=bold guifg=#777777
