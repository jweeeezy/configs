set nocompatible

" ----- Pre Plugin Manager Setup ----

filetype off
filetype plugin indent off
set rtp+=~/.vim/bundle/Vundle.vim

" ----- Plugin Management ----

call vundle#begin('~/.vim/plugged')

" Fuzzy Finder
Plugin 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plugin 'junegunn/fzf.vim'

" Ctrlsf Keyword Search
Plugin 'dyng/ctrlsf.vim'

" Nerdtree File System Explorer
Plugin 'preservim/nerdtree'

" Vim LSP
" See LSP variables for additional setup
" Editorconfig vim support comes bundled with Vim 9
" Hint: change in ~/.vim/plugged/vim-lsp/autoload/lsp.vim:
" 'snippetSupport': v:true
Plugin 'prabirshrestha/vim-lsp'
Plugin 'mattn/vim-lsp-settings'
Plugin 'prabirshrestha/asyncomplete.vim'
Plugin 'prabirshrestha/asyncomplete-lsp.vim'
Plugin 'prabirshrestha/asyncomplete-file.vim'
Plugin 'yami-beta/asyncomplete-omni.vim'
Plugin 'prabirshrestha/asyncomplete-buffer.vim'

" GoYo Window Focus Tool (Zen Mode)
Plugin 'junegunn/goyo.vim'

" File formatter
Plugin 'AndrewRadev/tagalong.vim'
Plugin 'rstacruz/vim-closer'
Plugin 'alvan/vim-closetag'

" Colorschemes
Plugin 'liuchengxu/space-vim-dark'
Plugin 'romainl/Apprentice'
Plugin 'morhetz/gruvbox'
Plugin 'cocopon/iceberg.vim'
Plugin 'tomasr/molokai'
Plugin 'ayu-theme/ayu-vim'
Plugin 'aditya-azad/candle-grey'
Plugin 'haishanh/night-owl.vim'
Plugin 'sts10/vim-pink-moon'
Plugin 'joshdick/onedark.vim'
Plugin 'vinitkumar/oscura-vim'
Plugin 'tomasiser/vim-code-dark'

Plugin 'iamcco/markdown-preview.nvim'
" Hint: needs yarn
" Hint: :call 'mkdp#util#install()'

call vundle#end()

filetype plugin indent on

" ----- Global Settings ----

syntax enable

set background=dark

set autoindent
set backspace=indent,eol,start
set cindent
set cinoptions=l1,j1
set clipboard+=unamedplus
set colorcolumn=80
set cursorline
set encoding=utf8
set expandtab
set fillchars+=vert:\
set incsearch
set lazyredraw
set matchtime=3
set mouse=a
set nobackup
set noesckeys
set nohlsearch
set noswapfile
set nowb
set numberwidth=6
set path+=**
set scrolloff=8
set showmatch
set shiftwidth=4
set smarttab
set splitbelow
set splitright
set tabstop=4
set termguicolors
set ttyfast
set viminfo^=%
set wildcharm=<C-n>
set wildmenu
set wildmode=full

" ----- Global Variables ----

let g:black_linelength=119

let s:clip = '/mnt/c/Windows/System32/clip.exe'

let g:colors = getcompletion('', 'color')
let g:colorscheme_file = expand('~/.vim_last_colorscheme')

let g:ctrlsf_backend = 'ack'
let g:ctrlsf_default_root = 'cwd'
let g:ctrlsf_ignore_dir = [".venv", ".mypy_cache"]
let g:ctrlsf_case_sensitive = 'smart'
let g:ctrlsf_regex_pattern = 0
let g:ctrlsf_default_view_mode = 'compact'
let g:ctrlsf_populate_qflist = 1
let g:ctrlsf_auto_close = { "normal":0, "compact":0 }
let g:ctrlsf_auto_focus = { "at":"none" }
let g:ctrlsf_auto_preview = 0
let g:ctrlsf_winsize = '46'
let g:ctrlsf_position = 'right'

let g:fzf_action = {
            \ 'ctrl-e': 'edit',
            \ 'ctrl-s': 'vertical split',
            \ 'ctrl-i': 'split',
            \ }

let g:chat_gpt_model = 'gpt-4o-mini'
let g:chat_gpt_max_tokens=2000
let g:chat_gpt_session_mode=0
let g:chat_gpt_temperature = 0.7
let g:chat_gpt_lang = 'English'
let g:chat_gpt_split_direction = 'vertical'
let g:split_ratio=4

let g:mkdp_auto_start = 0
let g:mkdp_auto_close = 0
let g:mkdp_filetypes = ['markdown', 'asciidoc']
let g:mkdp_theme = 'dark'

let g:goyo_width  = 120
let g:goyo_height = 97
let g:goyo_linenr = 0

set completeopt=menuone,noinsert,noselect
let g:lsp_semantic_enabled                             = 0
let g:lsp_use_native_client                            = 1
let g:lsp_diagnostics_enabled                          = 1
let g:lsp_diagnostics_echo_cursor                      = 1
let g:lsp_diagnostics_echo_delay                       = 200
let g:lsp_diagnostics_float_cursor                     = 0
let g:lsp_diagnostics_float_delay                      = 200
let g:lsp_diagnostics_highlights_enabled               = 1
let g:lsp_diagnostics_highlights_delay                 = 200
let g:lsp_diagnostics_highlights_insert_mode_enabled   = 1
let g:lsp_diagnostics_signs_enabled                    = 1
let g:lsp_diagnostics_signs_delay                      = 200
let g:lsp_diagnostics_signs_insert_mode_enabled        = 0
let g:lsp_diagnostics_virtual_text_enabled             = 0
let g:lsp_hover_ui                                     = 'float'
let g:lsp_float_max_width                              = 119
let g:lsp_float_max_height                             = 0
let g:lsp_preview_keep_focus                           = 0
let g:lsp_log_verbose                                  = 0
let g:lsp_log_file                                     = expand('~/.vim-lsp.log')

let g:lsp_settings = {
            \ 'pylsp': {
            \   'configurationSources': ['flake8'],
            \   'plugins': {
            \     'ruff': { 'enabled': v:true },
            \     'flake8': { 'enabled': v:true }
            \   }
            \ },
            \ 'ruff': {
            \   'disabled': 1
            \ },
            \}

" autocmd User asyncomplete_setup call asyncomplete#register_source(asyncomplete#sources#buffer#get_source_options({
"             \ 'name': 'buffer',
"             \ 'allowlist': ['*'],
"             \ 'completor': function('asyncomplete#sources#buffer#completor'),
"             \ 'config': {
"             \    'max_buffer_size': 100000,
"             \  },
"             \ }))

" autocmd User asyncomplete_setup call asyncomplete#register_source(asyncomplete#sources#file#get_source_options({
"             \ 'name': 'file',
"             \ 'allowlist': ['*'],
"             \ 'priority': 10,
"             \ 'completor': function('asyncomplete#sources#file#completor')
"             \ }))

" autocmd User asyncomplete_setup call asyncomplete#register_source(asyncomplete#sources#omni#get_source_options({
"             \ 'name': 'omni',
"             \ 'allowlist': ['*'],
"             \ 'completor': function('asyncomplete#sources#omni#completor'),
"             \ 'config': {
"             \   'show_source_kind': 1,
"             \ },
"             \ }))

let g:navigation_state_index = 0
let g:navigation_states = ['Buffer', 'Location', 'Colorscheme', 'Quickfix']

let NERDTreeShowBookmarks = 0
let NERDTreeShowHidden = 1
let NERDTreeShowLineNumbers = 0
let NERDTreeMinimalMenu = 1
let NERDTreeWinPos = 'left'
let NERDTreeWinSize = 31

" ----- Global Functions ----

function! ColorschemeGetNext()
    let idx = index(g:colors, g:colors_name)
    return (idx + 1 >= len(g:colors) ? g:colors[0] : g:colors[idx + 1])
endfunction

function! ColorschemeGetPrevious()
    let idx = index(g:colors, g:colors_name)
    return (idx - 1 < 0 ? g:colors[-1] : g:colors[idx - 1])
endfunction

function! ColorschemeTweak()
    highlight String                  cterm=italic term=italic
    highlight Comment                 cterm=italic term=italic
    " highlight vertsplit             guibg=NONE guifg=NONE
    " highlight signcolumn            guibg=NONE ctermbg=NONE
    highlight cursorline              cterm=underline
    " highlight colorcolumn           guibg=Grey23

    highlight LspWarningHighlight     cterm=underline guifg=yellow ctermul=yellow
    highlight LspWarningText          guibg=NONE guifg=yellow
    highlight LspWarningVirtualText   cterm=italic guibg=bg guifg=yellow
    highlight LspErrorVirtualText     cterm=italic guibg=bg guifg=red
    highlight LspErrorText            guibg=NONE guifg=red
    highlight LspErrorHighlight       cterm=underline guifg=red ctermul=red
    highlight LspHintHighlight        cterm=underline guifg=DeepPink1
    highlight LspHintText             guifg=NONE guifg=DeepPink1
    highlight LspHintVirtualText      cterm=italic guibg=bg guifg=DeepPink1
endfunction


function! s:StartTerm(opts, cmd) abort
    let l:default_opts = #{
                \ cwd: getcwd(),
                \ term_finish: 'close',
                \ env: #{
                \   SKIP_SSH_KEY_LOADING: '1',
                \   SKIP_CHECK_GIT_STATUSES: '1',
                \ }
                \ }

    return term_start(a:cmd, extend(l:default_opts, a:opts))
endfunction

function! CreateVerticalTermWithGitDiffStaged() abort
    let width = float2nr(&columns * 0.6)

    botright vsplit
    execute 'vertical resize ' .. width

    call s:StartTerm(#{ curwin: 1 }, 'git diff --staged')
endfunction

function! CreateVerticalTerm() abort
    let width = float2nr(&columns * 0.4)

    botright vsplit
    execute 'vertical resize ' .. width

    call s:StartTerm(#{ curwin: 1 }, &shell)
endfunction

function! CreateFloatingTerm() abort
    let width = float2nr(&columns * 0.8)
    let height = float2nr(&lines * 0.8)

    let col = (&columns - width) / 2
    let line = (&lines - height) / 2

    let buf = s:StartTerm(#{ hidden: 1 }, &shell)

    call popup_create(buf, #{
                \ title: ' Terminal ',
                \ line: line,
                \ col: col,
                \ minwidth: width,
                \ minheight: height,
                \ border: [],
                \ })
endfunction

function! QuickNavCycleState(direction)
    let g:navigation_state_index += a:direction
    if g:navigation_state_index >= len(g:navigation_states)
        let g:navigation_state_index = 0
    elseif g:navigation_state_index < 0
        let g:navigation_state_index = len(g:navigation_states) - 1
    endif
    :call s:quicknav_update_state()
endfunction

function! Format()
    let l:filetype = &filetype

    echo "Formatting code..."

    if l:filetype == "javascript"
        call Prettier()
    elseif l:filetype == "html"
        call Prettier()
    elseif l:filetype == "css"
        call Prettier()
    elseif l:filetype == "vim"
        let l:view = winsaveview()
        normal! gg=G
        call winrestview(l:view)
    else
        execute "LspDocumentFormat"
    endif
endfunction

function Prettier()
    write

    if executable('prettier')
        let l:output = system('prettier --write ' . shellescape(expand('%:p')))
        if v:shell_error
            echoerr l:output
        else
            edit!
        endif
    else
        echo "Prettier is not installed or not in '$PATH'"
    endif
endfunction

function! InsertGitTicket()
    let tickets = systemlist("git log -n 50 --oneline --graph --decorate --all")
    call fzf#run(fzf#wrap({
                \ 'source': tickets,
                \ 'sink':   function('s:insert_git_ticket_at_cursor'),
                \ 'options': '--prompt "Tickets> "'
                \ }))
endfunction

" ----- Script Private Functions -----
function! s:insert_git_ticket_at_cursor(ticket)
    let clean_ticket = matchstr(a:ticket, '\[[^]]\+\]')
    execute "normal! i" . clean_ticket
endfunction

function! s:colorscheme_save_current()
    let l:current_colorscheme = g:colors_name
    call writefile([l:current_colorscheme], g:colorscheme_file)
endfunction

function!  s:lsp_init() abort
    setlocal omnifunc=lsp#complete
    setlocal signcolumn=auto
endfunction

function! s:quicknav_update_state()
    let state_name = g:navigation_states[g:navigation_state_index]
    echo "Navigation State: " . state_name
    if state_name == 'Buffer'
        nnoremap <silent> <c-j> <cmd>bprev!<CR>
        nnoremap <silent> <c-k> <cmd>bnext!<CR>
    elseif state_name == 'Quickfix'
        nnoremap <silent> <c-j> <cmd>cprev!<CR>
        nnoremap <silent> <c-k> <cmd>cnext!<CR>
    elseif state_name == 'Location'
        nnoremap <silent> <c-j> <cmd>lprev!<CR>
        nnoremap <silent> <c-k> <cmd>lnext!<CR>
    elseif state_name == 'Colorscheme'
        nnoremap <silent> <c-k> <Cmd>execute "colorscheme " .. ColorschemeGetNext()<CR><Cmd>redraw \| echo g:colors_name<CR>
        nnoremap <silent> <c-j> <Cmd>execute "colorscheme " .. ColorschemeGetPrevious()<CR><Cmd>redraw \| echo g:colors_name<CR>
    endif
endfunction

" ----- User Commands -----

" NOTE used for grep
" command! -nargs=+ -complete=file -bar Grep silent grep! -r <args> .

command! CloseAllBuffers execute 'normal! mZ' | %bd | e# | normal! `Z
command! SS :mksession! ~/.session.vim
command! SSO :source ~/.session.vim
command! W write
command! Q quit

" ----- Auto Commands Groups Triggers -----

" NOTE used for grep
" autocmd QuickFixCmdPost *grep* cwindow

augroup dockerfile_ft
    autocmd!
    autocmd BufRead,BufNewFile *Dockerfile* setfiletype dockerfile
augroup END

augroup ColorschemeTriggers
    autocmd!
    autocmd VimEnter * call ColorschemeTweak()
    autocmd ColorScheme * call ColorschemeTweak()
    autocmd VimLeavePre * call s:colorscheme_save_current()
    autocmd User GoyoLeave nested call ColorschemeTweak()
augroup END

augroup CursorLineTriggers
    autocmd!
    autocmd VimEnter,WinEnter,BufWinEnter * setlocal cursorline
    autocmd WinLeave * setlocal nocursorline
augroup END

augroup LSPTriggers
    autocmd!
    autocmd User lsp_buffer_enabled call s:lsp_init()
augroup END

" ----- keyboard mappings -----

let mapleader = " "

" Normal Mode
nnoremap <silent>       <c-n>      <cmd>call QuickNavCycleState(1)<CR>
nnoremap <silent>       <c-p>      <cmd>call QuickNavCycleState(-1)<CR>
nnoremap                <leader>no <cmd>set nonumber norelativenumber<cr>
nnoremap                <leader>nn <cmd>set number<cr>
nnoremap                <leader>t  <cmd>call InsertGitTicket()<CR>
nnoremap                <c-q>      <cmd>NERDTreeToggle<CR>
nnoremap                <c-w>g     <cmd>Goyo<cr>
nnoremap                T          <cmd>call CreateFloatingTerm()<CR>
nnoremap                Y          <cmd>call CreateVerticalTermWithGitDiffStaged()<CR>
nnoremap                <c-w>t     <cmd>call CreateVerticalTerm()<CR>
nnoremap                <c-w>m     <cmd>MarkdownPreview<cr>
nnoremap                <c-e>      <cmd>echo "Using make main"<bar>make main<cr>
nnoremap                <c-f>      <cmd>Files<cr>
nnoremap                <c-g>      :CtrlSF<space>
vmap                    <leader>g  <Plug>CtrlSFVwordExec
nmap                    <leader>g  <Plug>CtrlSFCwordExec
nnoremap                <c-h>      <cmd>set hlsearch!<cr>
nnoremap                <c-j>      <cmd>bprev!<CR>
nnoremap                <c-k>      <cmd>bnext!<CR>
nnoremap                <c-l>      <cmd>Lines<cr>
nnoremap                <c-b>      <cmd>Buffer<cr>
nnoremap                <c-m>      <cmd>Marks<cr>
nnoremap                <c-c>      <cmd>echo expand("%:p")<cr>
nnoremap                <c-x>      <plug>(lsp-hover-preview)
nnoremap                <c-x>      <plug>(lsp-hover-float)
nnoremap                <c-a>      <cmd>call Format()<cr>
nnoremap                <leader>k  K
nnoremap                <silent>J  <cmd>LspPreviousDiagnostic<cr>
nnoremap                <silent>K  <cmd>LspNextDiagnostic<cr>
nnoremap                <silent>L  <cmd>LspCodeAction<cr>
nnoremap                <silent>X  <cmd>LspDefinition<cr>

" Visual Mode
vnoremap J :m '>+1<CR>gv=gv
vnoremap K :m '<-2<CR>gv=gv

" ----- Autostart Init -----

if executable(s:clip)
    augroup WSLYank
        autocmd!
        autocmd TextYankPost * if v:event.operator ==# 'y' | call system(s:clip, @0) | endif
    augroup END
endif

if filereadable(g:colorscheme_file)
    let g:old_colorscheme = readfile(g:colorscheme_file)[0]
    execute "colorscheme " . g:old_colorscheme
endif
