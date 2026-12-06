" ==========================================================
" shodan.vim :: цветовая схема Vim
" TRI-OPTIMUM CORPORATION :: SHODAN :: SYSTEMS ONLINE
"
" Установка:
"   mkdir -p ~/.vim/colors
"   cp shodan.vim ~/.vim/colors/
" В vimrc:
"   set termguicolors
"   colorscheme shodan
"
" Палитра совпадает с palette.h (dwm, dmenu, st).
" ==========================================================

hi clear
if exists("syntax_on")
  syntax reset
endif
let g:colors_name = "shodan"
set background=dark

" ----------------------------------------------------------
" Палитра
"   bg        #050805   фон
"   bg_cl     #0B120B   подсветка текущей строки
"   bg_alt    #101810   панели, popup, статусная строка
"   bg_sel    #163018   выделение
"   border    #1D3B21   неактивные линии
"   dim       #245C2A   номера строк, разделители
"   comment   #4A6B4D   комментарии
"   fg        #9BDC8B   основной текст
"   bright    #B8FFAA   яркий текст
"   accent    #39FF14   неон: курсор, активное, ключевые слова
"   lime      #C6F31E   глаза SHODAN: числа, предупреждения, поиск
"   blue      #2E8BC0   синие точки со схем: препроцессор, ссылки
"   teal      #35C99A   типы
"   gray      #9A9A9A   лицо SHODAN: спецсимволы
"   red       #D93636   ошибки
" ----------------------------------------------------------

function! s:h(group, fg, bg, attr, cfg, cbg) abort
  let l:attr = a:attr ==# '' ? 'NONE' : a:attr
  exe 'hi ' . a:group
    \ . ' guifg='   . a:fg  . ' guibg='   . a:bg  . ' gui='   . l:attr
    \ . ' ctermfg=' . a:cfg . ' ctermbg=' . a:cbg . ' cterm=' . l:attr
endfunction

"                 группа          fg         bg         attr         cfg     cbg

" ---------- интерфейс ----------
call s:h('Normal',       '#9BDC8B', '#050805', 'NONE',      '7',    '0')
call s:h('NormalNC',     '#9BDC8B', '#050805', 'NONE',      '7',    '0')
call s:h('NonText',      '#1D3B21', 'NONE',    'NONE',      '8',    'NONE')
call s:h('EndOfBuffer',  '#050805', 'NONE',    'NONE',      '0',    'NONE')
call s:h('SpecialKey',   '#245C2A', 'NONE',    'NONE',      '8',    'NONE')
call s:h('Whitespace',   '#1D3B21', 'NONE',    'NONE',      '8',    'NONE')
call s:h('Conceal',      '#4A6B4D', 'NONE',    'NONE',      '8',    'NONE')
call s:h('Cursor',       '#050805', '#39FF14', 'NONE',      '0',    '2')
call s:h('lCursor',      '#050805', '#39FF14', 'NONE',      '0',    '2')
call s:h('CursorIM',     '#050805', '#39FF14', 'NONE',      '0',    '2')
call s:h('TermCursor',   '#050805', '#39FF14', 'NONE',      '0',    '2')
call s:h('CursorLine',   'NONE',    '#0B120B', 'NONE',      'NONE', 'NONE')
call s:h('CursorColumn', 'NONE',    '#0B120B', 'NONE',      'NONE', 'NONE')
call s:h('ColorColumn',  'NONE',    '#101810', 'NONE',      'NONE', 'NONE')
call s:h('LineNr',       '#245C2A', '#050805', 'NONE',      '8',    '0')
call s:h('LineNrAbove',  '#245C2A', '#050805', 'NONE',      '8',    '0')
call s:h('LineNrBelow',  '#245C2A', '#050805', 'NONE',      '8',    '0')
call s:h('CursorLineNr', '#39FF14', '#0B120B', 'bold',      '2',    'NONE')
call s:h('SignColumn',   '#245C2A', '#050805', 'NONE',      '8',    '0')
call s:h('FoldColumn',   '#245C2A', '#050805', 'NONE',      '8',    '0')
call s:h('Folded',       '#4A6B4D', '#101810', 'italic',    '8',    '0')
call s:h('VertSplit',    '#245C2A', '#050805', 'NONE',      '8',    '0')
call s:h('WinSeparator', '#245C2A', '#050805', 'NONE',      '8',    '0')
call s:h('Visual',       'NONE',    '#163018', 'NONE',      'NONE', '8')
call s:h('VisualNOS',    'NONE',    '#163018', 'NONE',      'NONE', '8')
call s:h('Search',       '#050805', '#C6F31E', 'NONE',      '0',    '3')
call s:h('CurSearch',    '#050805', '#39FF14', 'bold',      '0',    '2')
call s:h('IncSearch',    '#050805', '#39FF14', 'bold',      '0',    '2')
call s:h('Substitute',   '#050805', '#C6F31E', 'bold',      '0',    '3')
call s:h('MatchParen',   '#39FF14', '#163018', 'bold',      '2',    '8')
call s:h('Directory',    '#2E8BC0', 'NONE',    'bold',      '4',    'NONE')
call s:h('QuickFixLine', 'NONE',    '#163018', 'bold',      'NONE', '8')
call s:h('Terminal',     '#9BDC8B', '#050805', 'NONE',      '7',    '0')

" ---------- статусная строка, вкладки, меню ----------
call s:h('StatusLine',   '#39FF14', '#101810', 'NONE',      '2',    '0')
call s:h('StatusLineNC', '#4A6B4D', '#0B120B', 'NONE',      '8',    '0')
call s:h('StatusLineTerm',   '#39FF14', '#101810', 'NONE',  '2',    '0')
call s:h('StatusLineTermNC', '#4A6B4D', '#0B120B', 'NONE',  '8',    '0')
call s:h('TabLine',      '#4A6B4D', '#0B120B', 'NONE',      '8',    '0')
call s:h('TabLineFill',  '#4A6B4D', '#0B120B', 'NONE',      '8',    '0')
call s:h('TabLineSel',   '#39FF14', '#163018', 'bold',      '2',    '8')
call s:h('Pmenu',        '#9BDC8B', '#101810', 'NONE',      '7',    '0')
call s:h('PmenuSel',     '#39FF14', '#163018', 'bold',      '2',    '8')
call s:h('PmenuSbar',    'NONE',    '#101810', 'NONE',      'NONE', '0')
call s:h('PmenuThumb',   'NONE',    '#245C2A', 'NONE',      'NONE', '8')
call s:h('WildMenu',     '#050805', '#39FF14', 'bold',      '0',    '2')

" ---------- сообщения ----------
call s:h('ModeMsg',      '#39FF14', 'NONE',    'bold',      '2',    'NONE')
call s:h('MoreMsg',      '#35C99A', 'NONE',    'NONE',      '6',    'NONE')
call s:h('Question',     '#C6F31E', 'NONE',    'NONE',      '3',    'NONE')
call s:h('ErrorMsg',     '#FF5555', '#050805', 'bold',      '9',    '0')
call s:h('WarningMsg',   '#C6F31E', 'NONE',    'NONE',      '3',    'NONE')
call s:h('Title',        '#39FF14', 'NONE',    'bold',      '2',    'NONE')

" ---------- синтаксис ----------
call s:h('Comment',      '#4A6B4D', 'NONE',    'italic',    '8',    'NONE')
call s:h('Constant',     '#C6F31E', 'NONE',    'NONE',      '3',    'NONE')
call s:h('String',       '#8AFF80', 'NONE',    'NONE',      '10',   'NONE')
call s:h('Character',    '#8AFF80', 'NONE',    'NONE',      '10',   'NONE')
call s:h('Number',       '#C6F31E', 'NONE',    'NONE',      '3',    'NONE')
call s:h('Boolean',      '#C6F31E', 'NONE',    'bold',      '3',    'NONE')
call s:h('Float',        '#C6F31E', 'NONE',    'NONE',      '3',    'NONE')
call s:h('Identifier',   '#9BDC8B', 'NONE',    'NONE',      '7',    'NONE')
call s:h('Function',     '#39FF14', 'NONE',    'NONE',      '2',    'NONE')
call s:h('Statement',    '#39FF14', 'NONE',    'bold',      '2',    'NONE')
call s:h('Conditional',  '#39FF14', 'NONE',    'bold',      '2',    'NONE')
call s:h('Repeat',       '#39FF14', 'NONE',    'bold',      '2',    'NONE')
call s:h('Label',        '#39FF14', 'NONE',    'NONE',      '2',    'NONE')
call s:h('Operator',     '#63FF4F', 'NONE',    'NONE',      '10',   'NONE')
call s:h('Keyword',      '#39FF14', 'NONE',    'bold',      '2',    'NONE')
call s:h('Exception',    '#FF5555', 'NONE',    'NONE',      '9',    'NONE')
call s:h('PreProc',      '#2E8BC0', 'NONE',    'NONE',      '4',    'NONE')
call s:h('Include',      '#2E8BC0', 'NONE',    'NONE',      '4',    'NONE')
call s:h('Define',       '#2E8BC0', 'NONE',    'NONE',      '4',    'NONE')
call s:h('Macro',        '#55AEE0', 'NONE',    'NONE',      '12',   'NONE')
call s:h('PreCondit',    '#2E8BC0', 'NONE',    'NONE',      '4',    'NONE')
call s:h('Type',         '#35C99A', 'NONE',    'NONE',      '6',    'NONE')
call s:h('StorageClass', '#35C99A', 'NONE',    'bold',      '6',    'NONE')
call s:h('Structure',    '#35C99A', 'NONE',    'NONE',      '6',    'NONE')
call s:h('Typedef',      '#35C99A', 'NONE',    'NONE',      '6',    'NONE')
call s:h('Special',      '#9A9A9A', 'NONE',    'NONE',      '5',    'NONE')
call s:h('SpecialChar',  '#B8B8B8', 'NONE',    'NONE',      '13',   'NONE')
call s:h('SpecialComment', '#6FA86A', 'NONE',  'italic',    '7',    'NONE')
call s:h('Tag',          '#2E8BC0', 'NONE',    'NONE',      '4',    'NONE')
call s:h('Delimiter',    '#6FA86A', 'NONE',    'NONE',      '7',    'NONE')
call s:h('Debug',        '#FF5555', 'NONE',    'NONE',      '9',    'NONE')
call s:h('Underlined',   '#2E8BC0', 'NONE',    'underline', '4',    'NONE')
call s:h('Ignore',       '#245C2A', 'NONE',    'NONE',      '8',    'NONE')
call s:h('Todo',         '#050805', '#C6F31E', 'bold',      '0',    '3')
call s:h('Error',        '#FF5555', '#050805', 'bold',      '9',    '0')

" ---------- diff ----------
call s:h('DiffAdd',      '#39FF14', '#0F2A10', 'NONE',      '2',    '0')
call s:h('DiffChange',   '#C6F31E', '#1A200A', 'NONE',      '3',    '0')
call s:h('DiffDelete',   '#D93636', '#2A0F0F', 'NONE',      '1',    '0')
call s:h('DiffText',     '#050805', '#C6F31E', 'bold',      '0',    '3')
call s:h('Added',        '#39FF14', 'NONE',    'NONE',      '2',    'NONE')
call s:h('Changed',      '#C6F31E', 'NONE',    'NONE',      '3',    'NONE')
call s:h('Removed',      '#D93636', 'NONE',    'NONE',      '1',    'NONE')

" ---------- орфография ----------
hi SpellBad   guifg=NONE guibg=NONE guisp=#D93636 gui=undercurl ctermfg=NONE ctermbg=NONE cterm=underline
hi SpellCap   guifg=NONE guibg=NONE guisp=#C6F31E gui=undercurl ctermfg=NONE ctermbg=NONE cterm=underline
hi SpellRare  guifg=NONE guibg=NONE guisp=#2E8BC0 gui=undercurl ctermfg=NONE ctermbg=NONE cterm=underline
hi SpellLocal guifg=NONE guibg=NONE guisp=#35C99A gui=undercurl ctermfg=NONE ctermbg=NONE cterm=underline

" ---------- netrw ----------
hi! link netrwDir       Directory
hi! link netrwClassify  Delimiter
hi! link netrwExe       Function
hi! link netrwSymLink   Type
hi! link netrwComment   Comment
hi! link netrwTreeBar   NonText

" ---------- git, diff-файлы ----------
hi! link diffAdded      DiffAdd
hi! link diffRemoved    DiffDelete
hi! link diffChanged    DiffChange
hi! link diffFile       Title
hi! link diffNewFile    Title
hi! link diffLine       Special
hi! link gitcommitSummary       Title
hi! link gitcommitComment       Comment
hi! link gitcommitBranch        Type
hi! link gitcommitSelectedFile  DiffAdd
hi! link gitcommitDiscardedFile DiffDelete

" ---------- html, markdown ----------
hi! link htmlTitle      Title
hi! link htmlH1         Title
hi! link markdownH1     Title
hi! link markdownH2     Title
hi! link markdownH3     Title
hi! link markdownCode   String
hi! link markdownCodeBlock String
hi! link markdownUrl    Underlined
hi! link markdownLinkText Function

" ---------- цвета встроенного терминала (:terminal) ----------
" Тот же набор, что в st: 16 цветов в порядке ANSI.
let g:terminal_ansi_colors = [
  \ '#050805', '#D93636', '#39FF14', '#C6F31E',
  \ '#2E8BC0', '#9A9A9A', '#35C99A', '#C9E8C0',
  \ '#4A6B4D', '#FF5555', '#63FF4F', '#E2FF5A',
  \ '#55AEE0', '#B8B8B8', '#6FE8C0', '#EFFFEA' ]

" Для Neovim те же цвета.
if has('nvim')
  for s:i in range(16)
    let g:terminal_color_{s:i} = g:terminal_ansi_colors[s:i]
  endfor
endif

delfunction s:h
