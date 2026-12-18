set nocompatible              " be iMproved, required"

" Automatic installation
if empty(glob('~/.vim/autoload/plug.vim'))
  silent !curl -fLo ~/.vim/autoload/plug.vim --create-dirs
    \ https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
  autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
endif

call plug#begin('~/.vim/bundle')
" let Vundle manage Vundle, required
Plug 'gmarik/Vundle.vim'
Plug 'dense-analysis/ale'
" Plug 'fholgado/minibufexpl.vim'
" Plug 'ervandew/supertab'
Plug 'rizzatti/dash.vim'
" Plug 'chriskempson/base16-vim'
Plug 'davidhalter/jedi-vim'
" Plug 'Valloric/YouCompleteMe'
Plug 'kristijanhusak/vim-hybrid-material'
Plug 'bling/vim-airline'
Plug 'vim-airline/vim-airline-themes'
Plug 'tpope/vim-dispatch'
Plug 'fatih/vim-go'
Plug 'AndrewRadev/splitjoin.vim'
" Plug 'SirVer/ultisnips'
Plug 'honza/vim-snippets'
Plug 'majutsushi/tagbar'
Plug 'scrooloose/nerdtree'
Plug 'jistr/vim-nerdtree-tabs'
Plug 'Xuyuanp/nerdtree-git-plugin'
Plug 'Raimondi/delimitMate'
Plug 'tmhedberg/SimpylFold'
Plug 'vim-scripts/indentpython.vim'
"Plug 'scrooloose/syntastic'
" Plug 'vim-syntastic/syntastic'
Plug 'scrooloose/nerdcommenter'
" Plug 'nvie/vim-flake8'
" Plug 'kien/ctrlp.vim'
Plug 'ntpeters/vim-better-whitespace'
Plug 'airblade/vim-gitgutter'
Plug 'pangloss/vim-javascript'
" post install (yarn install | npm install) then load plugin only for editing supported files
Plug 'prettier/vim-prettier', {
  \ 'do': 'yarn install --frozen-lockfile --production',
  \ 'for': ['javascript', 'typescript', 'css', 'less', 'scss', 'json', 'graphql', 'markdown', 'vue', 'svelte', 'yaml', 'html'] }
" Plug 'othree/yajs.vim'            " es6のハイライト
" Plug 'othree/es.next.syntax.vim'  " stage-0 のsyntax highlight
Plug 'mxw/vim-jsx'
Plug 'tpope/vim-fugitive'
Plug 'junegunn/fzf', { 'dir': '~/.fzf', 'do': './install --all' }
" Plug 'mindriot101/vim-yapf'
Plug 'godlygeek/tabular'
Plug 'plasticboy/vim-markdown'
Plug 'Yggdroot/indentLine'
Plug 'tpope/vim-obsession'
Plug 'vim-scripts/BufOnly.vim'
Plug 'lygaret/autohighlight.vim'
Plug 'ryanoasis/vim-devicons'
" Plug 'jackiehluo/vim-material'
Plug 'vim-ruby/vim-ruby'
Plug 'tpope/vim-endwise'
Plug 'jeffkreeftmeijer/vim-numbertoggle'
" All of your Plugins must be added before the following line
call plug#end()

" color fix
" if filereadable(expand("~/.vimrc_background"))
"   let base16colorspace=256
"   source ~/.vimrc_background
" endif

" set statusline=%<%f\ %h%m%r%{kite#statusline()}%=%-14.(%l,%c%V%)\ %P
set laststatus=2  " always display the status line
set encoding=utf8
set hidden
set autowrite
set clipboard=unnamed
set tabstop=4 softtabstop=4 shiftwidth=4 expandtab autoindent fileformat=unix
set nu
set smartcase
" set cursorline
" set cursorcolumn
let base16colorspace=256
set background=dark
colorscheme hybrid_material
" colorscheme material
" colorscheme molokai
set list
" set listchars=eol:¬,tab:->,trail:~,extends:>,precedes:<,space:.
set listchars=eol:¬,tab:->,trail:~,extends:>,precedes:<

let mapleader = ","
" curly brace auto complete
"inoremap {<cr> {<cr>}<c-o>O<tab>
"inoremap [<cr> [<cr>]<c-o>O<tab>
"inoremap (<cr> (<cr>)<c-o>O<tab>
inoremap {<cr> {<cr>}<c-o><s-o>
inoremap [<cr> [<cr>]<c-o><s-o>
inoremap (<cr> (<cr>)<c-o><s-o>
inoremap {{ {}<ESC>i
inoremap [[ []<ESC>i
inoremap (( ()<ESC>i
inoremap jk <esc>

" noremap <leader><TAB> :NERDTreeTabsToggle<CR>
noremap <leader><TAB> : NERDTreeToggle<CR>
nnoremap <leader>ev   : vsplit $MYVIMRC<cr>
nnoremap <leader>sv   : source $MYVIMRC<cr>
nnoremap H ^
nnoremap L $

" Quick move up down
execute "set <M-j>=∆"
execute "set <M-k>=˚"
execute "set <M-h>=˙"
execute "set <M-l>=¬"
nnoremap <M-j>       : m .+1<CR>==
nnoremap <M-k>       : m .-2<CR>==
inoremap <M-j> <Esc> : m .+1<CR>==gi
inoremap <M-k> <Esc> : m .-2<CR>==gi
vnoremap <M-j>       : m '>+1<CR>gv=gv
vnoremap <M-k>       : m '<-2<CR>gv=gv


" nnoremap <M-l> gt
" nnoremap <M-h> gT
" inoremap <M-l> <Esc>gt
" inoremap <M-h> <Esc>gT
" vnoremap <M-l> gt
" vnoremap <M-h> gT

nnoremap <M-l> :bnext<CR>
nnoremap <M-h> :bprev<CR>
inoremap <M-l> <Esc>:bnext<CR>
inoremap <M-h> <Esc>:bprev<CR>
vnoremap <M-l> :bnext<CR>
vnoremap <M-h> :bprev<CR>

" buffer close
nnoremap <leader>bd <Esc>:bd<CR>
inoremap <leader>bd <Esc>:bd<CR>
vnoremap <leader>bd <Esc>:bd<CR>
" buffer alternate
nnoremap <leader>bb <Esc>:b#<CR>
inoremap <leader>bb <Esc>:b#<CR>
vnoremap <leader>bb <Esc>:b#<CR>
" buffer ls
nnoremap <leader>ls <Esc>:ls<CR>
inoremap <leader>ls <Esc>:ls<CR>
vnoremap <leader>ls <Esc>:ls<CR>

"split navigations
nnoremap <C-J> <C-W><C-J>
nnoremap <C-K> <C-W><C-K>
nnoremap <C-L> <C-W><C-L>
nnoremap <C-H> <C-W><C-H>
" shortcut for shell
nnoremap <leader>s <ESC>:shell<CR>

" shortcut for copy/paste
nnoremap <leader>p "0p

"column highlight
"let &colorcolumn=join(range(81,999),",")
"let &colorcolumn="80,".join(range(120,999),",")

" hi LineNr cterm=bold ctermfg=DarkGrey ctermbg=NONE
" hi CursorLineNr cterm=bold ctermfg=Green ctermbg=NONE

augroup Vimrc
  au!
  " Speed up Syntax Highlighting
  set scrolljump=3
  set lazyredraw
  " set synmaxcol=128
  set ttyfast
  au BufWinEnter,Syntax * syn sync minlines=256 maxlines=256

  set guifont=Hack_Nerd_Font:h12
  " md vimenter * NERDTree
  " au StdinReadPre * let s:std_in=1
  au BufWritePre * StripWhitespace
  " au FileType qf wincmd J
  nnoremap ,, :w<cr>

  " autocmd BufEnter * highlight OverLength ctermbg=darkgrey guibg=#592929
  " autocmd BufEnter * match OverLength /\%74v.*/

  au FileType nerdtree set nobuflisted
  au FileType nerdtree call AdjustWindowWidth(30, 80)
  function! AdjustWindowWidth(minwidth, maxwidth)
    let length = PrependLongestLineLength()
    exe max([min([length, a:maxwidth]), a:minwidth]) . "wincmd |"
  endfunction
  function! AdjustWindowHeight(minheight, maxheight)
    exe max([min([line("$")+5, a:maxheight]), a:minheight]) . "wincmd _"
  endfunction
  function! PrependLongestLineLength()
    let maxlength   = 0
    let linenumber  = 1
    while linenumber <= line("$")
      exe ":".linenumber
      let linelength  = virtcol("$")
      if maxlength < linelength
        let maxlength = linelength
      endif
      let linenumber  = linenumber+1
    endwhile
    return maxlength
    " exe ':0'
    " exe 'normal O'
    " exe 'normal 0C'.maxlength
  endfunction
  nnoremap <silent> _ :exe "resize " . (winheight(0) * 5/4)<CR>
  nnoremap <silent> - :exe "resize " . (winheight(0) * 4/5)<CR>
  nnoremap <silent> + :exe "vertical resize " . (winwidth(0) * 5/4)<CR>
  nnoremap <silent> = :exe "vertical resize " . (winwidth(0) * 4/5)<CR>
augroup END

augroup qf
  au!
  au FileType qf set nobuflisted
  " automatically adjust window size.
  " au FileType qf call AdjustWindowHeight(3, 10)
augroup END

augroup gitfugitive
  au!
  " au FileType gitcommit set nobuflisted
  au FileType gitcommit call AdjustWindowHeight(10, 15)
augroup END

augroup numbertoggle
  autocmd!
  autocmd BufEnter,FocusGained,InsertLeave * set relativenumber
  autocmd BufLeave,FocusLost,InsertEnter   * set norelativenumber
augroup END

"augroup Markdown
"  au!
"  au BufNewFile,BufRead *.py
"    \ set tabstop=4 |
"    \ set softtabstop=4 |
"    \ set shiftwidth=4 |
"    \ set textwidth=79 |
"    \ set expandtab |
"    \ set autoindent |
"    \ set fileformat=unix |
"augroup END

augroup Python
  au!
  " python_highlight_all=1
  au FileType python set formatprg=yapf
  " au BufWritePre *.py silent normal mzgggqG`z
  " au BufWritePre *.py silent call Yapf()
  "Sitck to PEP8 format
  au BufNewFile,BufRead *.py
    \ set tabstop=4 |
    \ set softtabstop=4 |
    \ set shiftwidth=4 |
    \ set textwidth=79 |
    \ set expandtab |
    \ set autoindent |
    \ set fileformat=unix |
  au BufWinEnter *.py setlocal foldexpr=SimpylFold(v:lnum) foldmethod=expr
  au BufWinLeave *.py setlocal foldexpr< foldmethod<
  " au BufWritePost *.py call Flake8()

  au Filetype python nnoremap <buffer> <leader>r :!clear; python %:p<CR>
  au Filetype python nnoremap <buffer> <leader>ta :!clear; python -m unittest discover<CR>
  "au Filetype python nnoremap <buffer> <leader>t :!clear; python -m unittest test.%:t<CR>
  " au Filetype python nnoremap <buffer> <leader>c I# <esc>
  au FileType python nnoremap <buffer> <leader>gd :<C-u>YcmCompleter GetDoc<CR>
  au Filetype python nnoremap <buffer> <leader>gt :<C-u>YcmCompleter GoTo<CR>
  au Filetype python nnoremap <buffer> <leader>gg :<C-u>YcmCompleter GoToDefinitionElseDeclaration<CR>
  " for python docstring ", 特别有用
  au FileType python let b:delimitMate_nesting_quotes = ['"']
augroup END


augroup javascript
  au!
  " set filetype for files that should be treated as javascript {{{1
  if !empty($ENV_MAC)
    au BufNewFile,BufRead .jscsrc setlocal ft=javascript
    au BufNewFile,BufRead .jshintrc* setlocal ft=javascript
    au BufNewFile,BufRead .json setlocal ft=javascript
  endif

  " Ideal column width is 100 {{{1
  " au FileType javascript setlocal textwidth=50

  au BufNewFile,BufRead *.jsx set filetype=javascript.jsx
  au BufNewFile,BufRead *.js
    \ set tabstop=3 |
    \ set softtabstop=2 |
    \ set shiftwidth=2 |
    \ set textwidth=80 |
    \ set expandtab |
    \ set autoindent |
    \ set fileformat=unix |

  " quick comment
  "au Filetype javascript nnoremap <buffer> <leader>c I// <esc>

  " YCM settings
  au FileType javascript nnoremap <buffer> <leader>gd :<C-u>YcmCompleter GetDoc<CR>
  au Filetype javascript nnoremap <buffer> <leader>gt :<C-u>YcmCompleter GoTo<CR>
  au FileType javascript setlocal omnifunc=javascriptcomplete#CompleteJS
  au Filetype javascript nnoremap <buffer> <leader>r :!node %:p<CR>
  au Filetype javascript nnoremap <buffer> <leader>rb :!babel-node %:p<CR>
  au Filetype javascript nnoremap <buffer> <leader>t :!yarn test<CR>
augroup END


augroup Golang
  au!
  au FileType go :au FileType qf wincmd J
  au BufNewFile,BufRead *.go set filetype=go
  " au FileType go nested :TagbarOpen
  au BufNewFile,BufRead *.go setlocal noexpandtab tabstop=4 shiftwidth=4
  " run :GoBuild or :GoTestCompile based on the go file
  function! s:build_go_files()
    let l:file = expand('%')
    if l:file =~# '^\f\+_test\.go$'
      call go#cmd#Test(0, 1)
    elseif l:file =~# '^\f\+\.go$'
      call go#cmd#Build(0)
    endif
  endfunction

  " vim-go custom mappings
  au FileType go nmap <buffer> <Leader>s <Plug>(go-implements)
  au FileType go nmap <buffer> <Leader>i <Plug>(go-info)
  au FileType go nmap <buffer> <Leader>gd <Plug>(go-doc)
  au FileType go nmap <buffer> <Leader>gv <Plug>(go-doc-vertical)
  au FileType go nmap <buffer> <leader>r <Plug>(go-run)
  au FileType go nmap <buffer> <leader>b :<C-u>call <SID>build_go_files()<CR>
  au FileType go nmap <buffer> <leader>t <Plug>(go-test)
  au FileType go nmap <buffer> <Leader>c <Plug>(go-coverage-toggle)
  au FileType go nmap <buffer> <Leader>ds <Plug>(go-def-split)
  au FileType go nmap <buffer> <Leader>dv <Plug>(go-def-vertical)
  au FileType go nmap <buffer> <Leader>dt <Plug>(go-def-tab)
  au FileType go nmap <buffer> <Leader>e <Plug>(go-rename)
  au FileType go nmap <buffer> <Leader>l :GoDecls<CR>
  au FileType go nmap <buffer> <Leader>ld :GoDeclsDir<CR>
  au FileType go map <buffer> <C-n> :cnext<CR>
  au FileType go map <buffer> <C-m> :cprevious<CR>
  au FileType go nnoremap <buffer> <leader>a :cclose<CR>
  au Filetype go command! -bang A call go#alternate#Switch(<bang>0, 'edit')
  au Filetype go command! -bang AV call go#alternate#Switch(<bang>0, 'vsplit')
  au Filetype go command! -bang AS call go#alternate#Switch(<bang>0, 'split')
  au Filetype go command! -bang AT call go#alternate#Switch(<bang>0, 'tabe')
augroup END

augroup bash
    au FileType sh nnoremap <buffer> <leader>r :!clear; %:p <CR>
augroup END

let g:go_fmt_command = "goimports"
let g:go_highlight_functions = 1
let g:go_highlight_methods = 1
let g:go_highlight_structs = 1
let g:go_highlight_types = 1
let g:go_highlight_operators = 1
let g:go_highlight_build_constraints = 1
let g:go_highlight_fields = 1
let g:go_highlight_extra_types = 1
let g:go_highlight_generate_tags = 1
let g:go_metalinter_enabled = ['vet', 'golint', 'errcheck']
let g:go_metalinter_autosave = 1
let g:go_metalinter_autosave_enabled = ['vet', 'golint']
let g:go_metalinter_deadline = "5s"
let g:go_def_mode = 'godef'
let g:go_decls_includes = "func,type"
let g:go_auto_type_info = 1
set updatetime=500
let g:go_auto_sameids = 1
let g:go_list_type = "quickfix"

" YCM settings
let g:ycm_key_list_select_completion = ['']
let g:ycm_key_list_previous_completion = ['']
let g:ycm_key_invoke_completion = '<leader>a'
let g:ycm_autoclose_preview_window_after_completion = 1
let g:ycm_collect_identifiers_from_tags_files = 1
let g:EclimCompletionMethod = 'omnifunc'
" let pypath = system('pyenv which python')
" let g:ycm_path_to_python_interpreter = pypath
" let g:ycm_server_python_interpreter = '/usr/bin/python'

" SirVer/ultisnips
let g:UltiSnipsExpandTrigger="<Tab>"
let g:UltiSnipsJumpForwardTrigger="<Tab>"
" let g:UltiSnipsJumpBackwardTrigger="<S-Tab>"

" scrooloose/syntastic
" set statusline+=%#warningmsg#
" set statusline+=%{SyntasticStatuslineFlag()}
" set statusline+=%*
" let g:syntastic_always_populate_loc_list = 1
" let g:syntastic_auto_loc_list = 1
" let g:syntastic_check_on_open = 1
" let g:syntastic_check_on_wq = 0
" let g:syntastic_python_checkers = ['flake8']
" let g:syntastic_javascript_checkers = ['eslint']
" let g:syntastic_javascript_eslint_exec = '$HOME/.vim/vim-eslint.sh'
"let g:syntastic_debug=3

""" NERDtreeTabs settings
let NERDTreeIgnore=['\.pyc$', '\~$'] "ignore files in NERDTree
let g:nerdtree_tabs_open_on_console_startup=2
let g:nerdtree_tabs_autoclose=1

""" nerdtree settings
" au StdinReadPre * let s:std_in=1
" au VimEnter * if argc() == 0 && !exists("s:std_in") | NERDTree | endif
" au VimEnter * if argc() == 1 && isdirectory(argv()[0]) && !exists("s:std_in") | exe 'NERDTree' argv()[0] | wincmd p | ene | endif

" SimpylFold settings
let g:SimpylFold_docstring_preview = 1
let g:SimpylFold_fold_import = 0
let g:SimpylFold_fold_docstring = 0

" vim-hybrid-material settings
let g:enable_bold_font = 1
let g:enable_italic_font = 1
let g:hybrid_transparent_background = 1

" let airline settings
let g:airline_theme = "hybrid"
let g:airline#extensions#tabline#enabled = 1
let g:airline#extensions#tabline#show_buffers = 1
let g:airline#extensions#tabline#left_sep = ''
let g:airline#extensions#tabline#left_alt_sep = '|'

" tagvar settings
let g:tagbar_ctags_bin = '/usr/local/Cellar/ctags/5.8_1/bin/ctags'

" vim-jsx用の設定
let g:jsx_ext_required = 1        " ファイルタイプがjsxのとき読み込む．
let g:jsx_pragma_required = 0     " @から始まるプラグマでは読み込まない．

" ctrlp settings
" set wildignore+=*/tmp/*,*.so,*.swp,*.zip
" let g:ctrlp_custom_ignore = {
"   \ 'dir':  '\v[\/]\.(git|hg|svn)$',
"   \ 'file': '\v\.(exe|so|dll|pyc)$',
"   \ 'link': 'some_bad_symbolic_links',
"   \ }

""" fzf shortcut
nnoremap <C-p> <esc>:FZF<CR>

""" vim-markdown
let g:vim_markdown_folding_disabled = 1
let g:vim_markdown_new_list_item_indent = 2

""" Dash
nmap <silent> <leader>d <Plug>DashSearch

""" nerdcommenter
" Add spaces after comment delimiters by default
let g:NERDSpaceDelims = 1

" Use compact syntax for prettified multi-line comments
let g:NERDCompactSexyComs = 1

" Align line-wise comment delimiters flush left instead of following code indentation
let g:NERDDefaultAlign = 'left'

" Allow commenting and inverting empty lines (useful when commenting a region)
let g:NERDCommentEmptyLines = 1

" Enable trimming of trailing whitespace when uncommenting
let g:NERDTrimTrailingWhitespace = 1


""" ale
let g:ale_linters_explicit = 0
let g:ale_fix_on_save = 1
let g:ale_lint_on_text_changed = 'never'
let g:ale_javascript_prettier_use_local_config = 1
let g:ale_javascript_prettier_options = '--single-quote --trailing-comma all'
let g:ale_set_loclist = 0
let g:ale_set_quickfix = 1
let g:ale_open_list = 0
let g:airline#extensions#ale#enabled = 1
let g:ale_linters = {
\ 'javascript': ['eslint'],
\ 'python': ['flake8'],
\}
let g:ale_fixers = {
\ '*': ['remove_trailing_lines', 'trim_whitespace'],
\ 'javascript': ['prettier', 'eslint'],
\ 'json': ['prettier'],
\ 'python': ['black'],
\ 'yaml': ['prettier'],
\}
let g:indentLine_setConceal = 0
