call plug#begin()
"emmet html css javascript代码补全插件
Plug 'mattn/emmet-vim'
"markdown插件
Plug 'suan/vim-instant-markdown'
"fzf模糊搜索插件
Plug 'junegunn/fzf', { 'dir': '~/.fzf', 'do': './install --all' }
Plug 'junegunn/fzf.vim'
"neodark主题插件
Plug 'KeitaNakamura/neodark.vim'
"goyo阅读模式插件
Plug 'junegunn/goyo.vim'
"vim与git开发相关的插件
Plug 'airblade/vim-gitgutter'
Plug 'tpope/vim-fugitive'
"Tab键自动补全记忆插件
Plug 'ervandew/supertab'
"vim状态栏插件
Plug 'Lokaltog/powerline',{'rtp':'powerline/bindings/vim/'}
"vim代码折叠插件
Plug 'tmhedberg/SimpylFold'
"ycm补全插件
Plug 'Valloric/YouCompleteMe'
"增强版vim彩虹括号插件
Plug 'luochen1990/rainbow'
"nerdtree文件树插件
Plug 'preservim/nerdtree'
Plug 'jistr/vim-nerdtree-tabs'
Plug 'Xuyuanp/nerdtree-git-plugin'
Plug 'puremourning/vimspector'
"vim括号/引号自动补齐和匹配插件
Plug 'Raimondi/delimitMate'
"jedi python自动补全插件
Plug 'davidhalter/jedi'
"vimspector代码纠错插件
Plug 'scrooloose/syntastic'
call plug#end()
let g:vimspector_enable_mappings = 'HUMAN'
"在左边显示行号
set nu
"缩进长度配置为4空格
set tabstop=4
set shiftwidth=4
set softtabstop=4
"F2打开目录树
map <F2> :NERDTreeMirror<CR>
map <F2> :NERDTreeToggle<CR>
"高亮当前行/列
set cursorcolumn
set cursorline
"彩虹括号
" 1. vscode defult 2. author defult 3. vscode show
"	\	'guifgs': ['#B21212', '#1B9CED','#FFFC00'],
"	\	'guifgs': ['royalblue3', 'darkorange3', 'seagreen3', 'firebrick'],
"	\	'guifgs': ['#C186BF', '#268EDB','#F79318'],
	let g:rainbow_conf = {
	\	'guifgs': ['#C186BF', '#268EDB','#F79318'],
	\	'ctermfgs': ['lightblue', 'lightyellow', 'lightcyan', 'lightmagenta'],
	\	'operators': '_,_',
	\	'parentheses': ['start=/(/ end=/)/ fold', 'start=/\[/ end=/\]/ fold', 'start=/{/ end=/}/ fold'],
	\	'separately': {
	\		'*': {},
	\		'tex': {
	\			'parentheses': ['start=/(/ end=/)/', 'start=/\[/ end=/\]/'],
	\		},
	\		'lisp': {
	\			'guifgs': ['royalblue3', 'darkorange3', 'seagreen3', 'firebrick', 'darkorchid3'],
	\		},
	\		'vim': {
	\			'parentheses': ['start=/(/ end=/)/', 'start=/\[/ end=/\]/', 'start=/{/ end=/}/ fold', 'start=/(/ end=/)/ containedin=vimFuncBody', 'start=/\[/ end=/\]/ containedin=vimFuncBody', 'start=/{/ end=/}/ fold containedin=vimFuncBody'],
	\		},
	\		'html': {
	\			'parentheses': ['start=/\v\<((area|base|br|col|embed|hr|img|input|keygen|link|menuitem|meta|param|source|track|wbr)[ >])@!\z([-_:a-zA-Z0-9]+)(\s+[-_:a-zA-Z0-9]+(\=("[^"]*"|'."'".'[^'."'".']*'."'".'|[^ '."'".'"><=`]*))?)*\>/ end=#</\z1># fold'],
	\		},
	\		'css': 0,
	\	}
	\}
let g:rainbow_active = 1
"编码设置为UTF-8
set encoding=utf-8
set termencoding=utf-8
set fileencodings=utf-8,ucs-bom,gb18030,gbk,gb2312,cp936
"开启文件类型检查
filetype indent on
"自动缩进
set autoindent
set cindent
"让syntastic忽略python文件
let g:syntastic_ignore_files=[".*\.py$"]
"显示键入指令
set showcmd
"高亮对应括号
set showmatch
"让vimrc配置变更立即生效
autocmd BufWritePost $MYVIMRC source $MYVIMRC
"代码折叠
set foldmethod=syntax
augroup AutoSaveFolds
	autocmd!
	au BufWinLeave ?* mkview 1
	au BufWinEnter ?* silent loadview 1
augroup END
"用空格来切换折叠状态
nnoremap <space> za
"主题色配置
set nobackup 
set autochdir
set noswapfile
"自动保存
set autowrite
"字体配置
set guifont=Consolas:h17
set laststatus=2
set backspace=2
"与系统共用剪贴板
set clipboard=unnamed
"powerline配置
let g:Powerline_symbols='fancy'
set t_Co=256
set fillchars+=stl:\ ,stlnc:\
set term=xterm-256color
"括号中间智能缩进
set smartindent
"jk进入normal模式
inoremap jk <ESC>
"开启24bit的颜色
set termguicolors
"syntastic
"设置error和warning的标志
let g:syntastic_enable_signs = 1
let g:syntastic_error_symbol='✗'
let g:syntastic_warning_symbol='►'
"总是打开Location List（相当于QuickFix）窗口，如果你发现syntastic因为与其他插件冲突而经常崩溃，将下面选项置0
let g:syntastic_always_populate_loc_list = 1
"自动打开Locaton List，默认值为2，表示发现错误时不自动打开，当修正以后没有再发现错误时自动关闭，置1表示自动打开自动关闭，0表示关闭自动打开和自动关闭，3表示自动打开，但不自动关闭
let g:syntastic_auto_loc_list = 1
"修改Locaton List窗口高度
let g:syntastic_loc_list_height = 5
"打开文件时自动进行检查
let g:syntastic_check_on_open = 1
"自动跳转到发现的第一个错误或警告处
let g:syntastic_auto_jump = 1
"进行实时检查，如果觉得卡顿，将下面的选项置为1
let g:syntastic_check_on_wq = 0
"高亮错误
let g:syntastic_enable_highlighting=1
"让syntastic支持C++11
let g:syntastic_cpp_compiler = 'clang++'
let g:syntastic_cpp_compiler_options = '-std=c++11 -stdlib=libc++'
"设置pyflakes为默认的python语法检查工具
let g:syntastic_python_checkers = ['pyflakes']
"修复syntastic使用:lnext和:lprev出现的跳转问题，同时修改键盘映射使用sn和sp进行跳转
function! <SID>LocationPrevious()                       
  try                                                   
    lprev                                               
  catch /^Vim\%((\a\+)\)\=:E553/                        
    llast                                               
  endtry                                                
endfunction                                             
function! <SID>LocationNext()                           
  try                                                   
    lnext                                               
  catch /^Vim\%((\a\+)\)\=:E553/                        
  endtry                                                
endfunction                                             
nnoremap <silent> <Plug>LocationPrevious    :<C-u>exe 'call <SID>LocationPrevious()'<CR>                                        
nnoremap <silent> <Plug>LocationNext        :<C-u>exe 'call <SID>LocationNext()'<CR>
nmap <silent> sp    <Plug>LocationPrevious              
nmap <silent> sn    <Plug>LocationNext
"关闭syntastic语法检查, 鼠标复制代码时用到, 防止把错误标志给复制了
nnoremap <silent> <Leader>ec :SyntasticToggleMode<CR>
function! ToggleErrors()
    let old_last_winnr = winnr('$')
    lclose
    if old_last_winnr == winnr('$')
        " Nothing was closed, open syntastic error location panel
        Errors
    endif
endfunction
"javascript html css的debug功能
let g:syntastic_javascrirpt_checkers=['eslint']
let g:syntastic_html_checkers=['tidy']
let g:syntastic_css_chechkers=['stylelint']
"markdown设置
let g:instant_markdown_slow=1
let g:instant_markdown_autostart=0
"neodark配置
colorscheme neodark 
let g:neodark#background='#202020'
let g:lightline={}
let g:lightline.colorscheme='neodark'
"tabnine补全
set rtp+=~/tabnine-vim
"ycm配置
let g:ycm_global_ycm_extra_conf='~/.vim/plugged/YouCompleteMe/.ycm_extra_conf.py'
let g:ycm_add_preview_to_completeopt = 0
let g:ycm_show_diagnostics_ui = 0
let g:ycm_server_log_level = 'info'
let g:ycm_min_num_identifier_candidate_chars = 2
let g:ycm_collect_identifiers_from_comments_and_strings = 1
let g:ycm_complete_in_strings=1
let g:ycm_key_invoke_completion = '<c-z>'
set completeopt=menu,menuone

noremap <c-z> <NOP>

let g:ycm_semantic_triggers =  {
			\ 'c,cpp,python,java,go,erlang,perl': ['re!\w{2}'],
			\ 'cs,lua,javascript': ['re!\w{2}'],
			\ }
