" ██╗   ██╗██╗███╗   ███╗██████╗  ██████╗
" ██║   ██║██║████╗ ████║██╔══██╗██╔════╝
" ██║   ██║██║██╔████╔██║██████╔╝██║
" ╚██╗ ██╔╝██║██║╚██╔╝██║██╔══██╗██║
"  ╚████╔╝ ██║██║ ╚═╝ ██║██║  ██║╚██████╗
"   ╚═══╝  ╚═╝╚═╝     ╚═╝╚═╝  ╚═╝ ╚═════╝
"
" TRI-OPTIMUM CORPORATION :: SHODAN :: SYSTEMS ONLINE
" FreeBSD + st + dwm

" ==========================================
" ОСНОВНЫЕ НАСТРОЙКИ
" ==========================================

set nocompatible
" Отключает режим совместимости с древним vi.
" Нужен для современных возможностей Vim.

syntax on
" Включает подсветку синтаксиса.

filetype plugin indent on
" Автоопределение типа файла.
" Подключает плагины и правильные отступы для каждого языка.

set encoding=utf-8
" Устанавливает кодировку файла в UTF-8.

set fileencodings=utf-8,cp1251,koi8-r,cp866
" Порядок, в котором Vim пробует кодировки при открытии файла.
" Помогает с русскими файлами в старых кодировках.

set hidden
" Позволяет переключаться между буферами без сохранения.

set autoread
" Перечитывает файл, если он изменился на диске.

set updatetime=300
" Быстрее срабатывает автосохранение swap и события CursorHold.

set ttimeoutlen=10
" Убирает задержку при выходе из insert-режима по Esc.

set lazyredraw
" Не перерисовывает экран во время макросов. Быстрее и без мерцания.

" ==========================================
" ИНТЕРФЕЙС
" ==========================================

set number
" Показывает абсолютные номера строк.

set relativenumber
" Показывает относительные номера строк (удобно для навигации).

set cursorline
" Подсвечивает текущую строку.

set showmatch
" Кратко подсвечивает парную скобку при вводе.

set matchtime=2
" Как долго (в десятых долях секунды) подсвечивать парную скобку.

set incsearch
" Поиск происходит по мере ввода.

set hlsearch
" Подсвечивает все найденные совпадения.

set ignorecase
" Поиск без учёта регистра...

set smartcase
" ...но если есть заглавные буквы — учитывает регистр.

set scrolloff=5
" Держит минимум 5 строк вокруг курсора при прокрутке.

set sidescrolloff=8
" То же самое для горизонтальной прокрутки.

set showcmd
" Показывает набираемую команду в правом нижнем углу.

set noshowmode
" Режим показывается в статусной строке, дублировать не нужно.

set laststatus=2
" Статусная строка всегда видна.

set ruler
" Показывает позицию курсора (на случай, если статусная строка отключена).

set wildmenu
" Меню автодополнения команд по Tab в командной строке.

set wildmode=longest:full,full
" Сначала дополняет общую часть, потом перебирает варианты.

set splitright
" Новое вертикальное окно открывается справа.

set splitbelow
" Новое горизонтальное окно открывается снизу.

set signcolumn=yes
" Колонка для маркеров слева всегда на месте, текст не прыгает.

set colorcolumn=80
" Вертикальная линия на 80 символе.

set nowrap
" Не переносит длинные строки. Для текстов можно включить через <leader>z.

set list
set listchars=tab:→\ ,trail:·,extends:›,precedes:‹,nbsp:␣
" Показывает табы, хвостовые пробелы и неразрывные пробелы.

set fillchars=vert:│,fold:─
" Тонкие линии между окнами и складками.

set shortmess+=I
" Убирает стартовое приветствие Vim.

set mouse=a
" Мышь работает во всех режимах. Для выделения текста в st держите Shift.

set belloff=all
" Отключает звук и мигание при ошибках.

" ==========================================
" ЦВЕТА (SHODAN)
" ==========================================

if has('termguicolors')
  " st поддерживает truecolor, но Vim нужно подсказать escape-последовательности.
  let &t_8f = "\<Esc>[38;2;%lu;%lu;%lum"
  let &t_8b = "\<Esc>[48;2;%lu;%lu;%lum"
  set termguicolors
endif

set background=dark
" Файл темы лежит в ~/.vim/colors/shodan.vim.
" Если его нет, Vim не выдаст ошибку и останется на стандартной теме.
silent! colorscheme shodan

" Форма курсора в st: блок в normal, палка в insert, подчёркивание в replace.
let &t_SI = "\<Esc>[6 q"
let &t_SR = "\<Esc>[4 q"
let &t_EI = "\<Esc>[2 q"

" ==========================================
" ОТСТУПЫ И ФОРМАТИРОВАНИЕ
" ==========================================

set tabstop=4
" Один символ табуляции отображается как 4 пробела.

set shiftwidth=4
" Размер отступа при использовании >> или << — 4 пробела.

set softtabstop=4
" Backspace удаляет сразу 4 пробела отступа.

set expandtab
" Заменяет табуляцию на пробелы.

set shiftround
" Отступ всегда кратен shiftwidth.

set autoindent
" Копирует отступ предыдущей строки.

set smartindent
" Умные отступы для C-подобных языков.

set backspace=indent,eol,start
" Позволяет Backspace корректно работать в insert-режиме.

set formatoptions-=t
" Не переносить текст автоматически по textwidth.

set nojoinspaces
" После точки при объединении строк ставится один пробел, а не два.

" ==========================================
" ФАЙЛЫ, БЭКАПЫ, UNDO
" ==========================================

set nobackup
set nowritebackup
" Бэкап-файлы с тильдой не нужны.

let s:vimdir = expand('~/.vim')
for s:d in ['undo', 'swap']
  if !isdirectory(s:vimdir . '/' . s:d)
    call mkdir(s:vimdir . '/' . s:d, 'p', 0700)
  endif
endfor

set undofile
let &undodir = s:vimdir . '/undo//'
" История отмен сохраняется между запусками.

let &directory = s:vimdir . '/swap//'
" Swap-файлы лежат в одном месте, а не рядом с кодом.

set viminfo='100,<50,s10,h
" Помнит метки, регистры и историю между сессиями.

set history=1000
" Длинная история команд.

" ==========================================
" КЛАВИШИ
" ==========================================

let mapleader = " "
" Leader-клавиша: пробел.

nnoremap <leader>w :w<CR>
" Пробел + w: сохранить.

nnoremap <leader>q :q<CR>
" Пробел + q: закрыть окно.

nnoremap <leader>x :x<CR>
" Пробел + x: сохранить и выйти.

nnoremap <silent> <leader>h :nohlsearch<CR>
" Пробел + h: убрать подсветку поиска.

nnoremap <leader>z :set wrap!<CR>
" Пробел + z: переключить перенос строк.

nnoremap <leader>r :set relativenumber!<CR>
" Пробел + r: переключить относительные номера.

nnoremap <leader>e :Lexplore<CR>
" Пробел + e: файловый менеджер netrw сбоку.

nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l
" Ctrl + h/j/k/l: перемещение между окнами.

nnoremap <leader>n :bnext<CR>
nnoremap <leader>p :bprevious<CR>
nnoremap <leader>d :bdelete<CR>
" Переключение и закрытие буферов.

nnoremap j gj
nnoremap k gk
" Перемещение по визуальным строкам при включённом переносе.

nnoremap Y y$
" Y копирует до конца строки, как D и C.

nnoremap n nzzzv
nnoremap N Nzzzv
" Следующее совпадение всегда по центру экрана.

vnoremap < <gv
vnoremap > >gv
" Не теряет выделение после изменения отступа.

vnoremap J :m '>+1<CR>gv=gv
vnoremap K :m '<-2<CR>gv=gv
" Двигает выделенные строки вверх и вниз.

cnoremap w!! w !doas tee % >/dev/null
" Сохранить файл, открытый без прав. Для sudo замените doas на sudo.

inoremap jk <Esc>
" Быстрый выход из insert-режима.

" ==========================================
" NETRW (ВСТРОЕННЫЙ ФАЙЛОВЫЙ МЕНЕДЖЕР)
" ==========================================

let g:netrw_banner = 0
" Убирает верхний баннер.

let g:netrw_liststyle = 3
" Режим дерева.

let g:netrw_winsize = 22
" Ширина боковой панели в процентах.

let g:netrw_browse_split = 4
" Файл открывается в предыдущем окне.

" ==========================================
" СТАТУСНАЯ СТРОКА
" ==========================================

function! ShodanMode() abort
  let l:m = mode()
  if l:m ==# 'n'      | return 'NORMAL'
  elseif l:m ==# 'i'  | return 'INSERT'
  elseif l:m ==# 'R'  | return 'REPLACE'
  elseif l:m =~# '[vV\x16]' | return 'VISUAL'
  elseif l:m ==# 'c'  | return 'COMMAND'
  else | return toupper(l:m)
  endif
endfunction

set statusline=
set statusline+=\ %{ShodanMode()}\ │
set statusline+=\ %f%m%r%h
" Имя файла и флаги [+], [RO].
set statusline+=%=
" Всё дальше выравнивается вправо.
set statusline+=%y\ │
set statusline+=\ %{&fileencoding?&fileencoding:&encoding}\ │
set statusline+=\ %l:%c\ │
set statusline+=\ %p%%\ 

" ==========================================
" АВТОКОМАНДЫ
" ==========================================

augroup shodan_general
  autocmd!

  " Возвращает курсор на место, где он был при прошлом закрытии файла.
  autocmd BufReadPost *
    \ if line("'\"") > 1 && line("'\"") <= line("$") |
    \   exe "normal! g`\"" |
    \ endif

  " Убирает хвостовые пробелы при сохранении.
  autocmd BufWritePre * if &filetype !=# 'markdown' | call s:StripTrailing() | endif

  " Перечитывает файл при возврате в окно.
  autocmd FocusGained,BufEnter * silent! checktime

  " Выравнивает окна при изменении размера терминала.
  autocmd VimResized * wincmd =

  " Относительные номера только в активном окне и не в insert-режиме.
  autocmd InsertEnter * set norelativenumber
  autocmd InsertLeave * set relativenumber

  " Команды Vim из этого файла применяются заново при перезагрузке цвета.
  autocmd ColorScheme * highlight Normal ctermbg=NONE
augroup END

function! s:StripTrailing() abort
  let l:view = winsaveview()
  keeppatterns %s/\s\+$//e
  call winrestview(l:view)
endfunction

" ==========================================
" НАСТРОЙКИ ДЛЯ C
" ==========================================

augroup shodan_c
  autocmd!

  autocmd FileType c setlocal cindent
  " Включает правильные C-отступы.

  autocmd FileType c setlocal commentstring=//\ %s
  " Делает // комментарии стандартными.

  autocmd FileType c setlocal formatoptions-=o
  " Не продолжать комментарий автоматически при новой строке.

  autocmd FileType c setlocal makeprg=cc\ -Wall\ -Wextra\ -g\ -o\ %:r\ %
  " :make собирает текущий файл через cc (на FreeBSD это clang).

  autocmd FileType c nnoremap <buffer> <F5> :w<CR>:!cc -Wall -Wextra -g -o %:r % && ./%:r<CR>
  " F5: сохранить, скомпилировать и запустить.

  autocmd FileType c nnoremap <buffer> <F6> :w<CR>:make<CR>:copen<CR>
  " F6: собрать и открыть список ошибок.

  autocmd FileType c setlocal path+=/usr/include,/usr/local/include
  " Для gf и [i: ищет заголовки в системных каталогах FreeBSD.

  " Для стиля ядра FreeBSD style(9) раскомментируйте:
  " autocmd FileType c setlocal noexpandtab tabstop=8 shiftwidth=8 softtabstop=8
augroup END

" Быстрое перемещение по ошибкам сборки.
nnoremap <silent> ]q :cnext<CR>
nnoremap <silent> [q :cprevious<CR>

" ==========================================
" ДРУГИЕ ЯЗЫКИ
" ==========================================

augroup shodan_filetypes
  autocmd!
  autocmd FileType sh,zsh,vim,lua,yaml,html,css,javascript setlocal tabstop=2 shiftwidth=2 softtabstop=2
  autocmd FileType make setlocal noexpandtab
  autocmd FileType markdown setlocal wrap linebreak spell spelllang=ru,en
  autocmd FileType gitcommit setlocal spell spelllang=ru,en colorcolumn=72
augroup END

" ==========================================
" БУФЕР ОБМЕНА
" ==========================================

" Если vim собран с поддержкой X11 (pkg install vim, а не vim-console),
" можно включить общий буфер обмена с системой:
" set clipboard=unnamedplus
"
" Проверить поддержку: vim --version | grep clipboard
