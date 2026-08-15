"=============================================================================
" g.vim --- g key bindings
" Copyright (c) 2016-2023 Wang Shidong & Contributors
" Author: Wang Shidong < wsdjeg@outlook.com >
" URL: https://spacevim.org
" License: GPLv3
"=============================================================================

function! SpaceVim#mapping#g#init() abort
  call SpaceVim#logger#debug('init g key bindings')
  nnoremap <silent><nowait> [G] :<c-u>LeaderGuide "g"<CR>
  nmap g [G]
  let g:_spacevim_mappings_g = {}
  let g:_spacevim_mappings_g['<C-G>'] = ['call feedkeys("g\<c-g>", "n")', '󰳽 show-cursor-info']
  nnoremap g<c-g> g<c-g>
  let g:_spacevim_mappings_g['&'] = ['call feedkeys("g&", "n")', 'repeat-last-:s-on-buffer']
  nnoremap g& g&

  let g:_spacevim_mappings_g["'"] = ['call feedkeys("g' . "'" . '", "n")', "󱚑 jump-to-mark-'"]
  nnoremap g' g'
  let g:_spacevim_mappings_g['`'] = ['call feedkeys("g' . '`' . '", "n")', '󱚑 jump-to-mark-`']
  nnoremap g` g`

  let g:_spacevim_mappings_g['+'] = ['call feedkeys("g+", "n")', '󰑎 newer-text-state']
  nnoremap g+ g+
  let g:_spacevim_mappings_g['-'] = ['call feedkeys("g-", "n")', '󰕌 older-text-state']
  nnoremap g- g-
  let g:_spacevim_mappings_g[','] = ['call feedkeys("g,", "n")', '󰒭 newer-change-position']
  nnoremap g, g,
  let g:_spacevim_mappings_g[';'] = ['call feedkeys("g;", "n")', '󰒮 older-change-position']
  nnoremap g; g;
  let g:_spacevim_mappings_g['@'] = ['call feedkeys("g@", "n")', 'call-operatorfunc']
  nnoremap g@ g@

  let g:_spacevim_mappings_g['$'] = ['call feedkeys("g$", "n")', '󰨿 rightmost-character']
  nnoremap g$ g$
  let g:_spacevim_mappings_g['<End>'] = ['call feedkeys("g$", "n")', '󰨿 rightmost-character']
  nnoremap g<End> g<End>
  let g:_spacevim_mappings_g['0'] = ['call feedkeys("g0", "n")', '󰩀 leftmost-character']
  nnoremap g0 g0
  let g:_spacevim_mappings_g['<Home>'] = ['call feedkeys("g0", "n")', '󰩀 leftmost-character']
  nnoremap g<Home> g<Home>
  let g:_spacevim_mappings_g['e'] = ['call feedkeys("ge", "n")', ' end-of-previous-word']
  nnoremap ge ge
  let g:_spacevim_mappings_g['<'] = ['call feedkeys("g<", "n")', ' last-page-of-previous-command-output']
  nnoremap g< g<
  let g:_spacevim_mappings_g['f'] = ['call feedkeys("gf", "n")', '󰷈 edit-file-under-cursor']
  nnoremap gf gf
  let g:_spacevim_mappings_g['F'] = ['call feedkeys("gF", "n")', '󰷈 edit-file-withline-under-cursor']
  nnoremap gF gF
  let g:_spacevim_mappings_g['j'] = ['call feedkeys("gj", "n")', 'move-cursor-down-screen-line']
  nnoremap gj gj
  let g:_spacevim_mappings_g['k'] = ['call feedkeys("gk", "n")', 'move-cursor-up-screen-line']
  nnoremap gk gk
  let g:_spacevim_mappings_g['u'] = ['call feedkeys("gu", "n")', '󰬵 make-motion-text-lowercase']
  nnoremap gu gu
  let g:_spacevim_mappings_g['E'] = ['call feedkeys("gE", "n")', ' end-of-previous-WORD']
  nnoremap gE gE
  let g:_spacevim_mappings_g['U'] = ['call feedkeys("gU", "n")', '󰬶 make-motion-text-uppercase']
  nnoremap gU gU
  " let g:_spacevim_mappings_g['S'] = ['call feedkeys("gH", "n")', '󰫙 select-line-mode']
  " nnoremap gH gH
  " let g:_spacevim_mappings_g['s'] = ['call feedkeys("gh", "n")', 'select-mode']
  " nnoremap gh gh
  let g:_spacevim_mappings_g['I'] = ['call feedkeys("gI", "n")', '󰗧 insert-text-in-column-1']
  nnoremap gI gI
  let g:_spacevim_mappings_g['i'] = ['call feedkeys("gi", "n")', "󰗧 insert-text-after-'^-mark"]
  nnoremap gi gi
  let g:_spacevim_mappings_g['J'] = ['call feedkeys("gJ", "n")', 'join-lines-without-space']
  nnoremap gJ gJ
  let g:_spacevim_mappings_g['N'] = ['call feedkeys("gN", "n")', '󰫙 visually-select-previous-match']
  nnoremap gN gN
  let g:_spacevim_mappings_g['n'] = ['call feedkeys("gn", "n")', '󰫙 visually-select-next-match']
  nnoremap gn gn
  let g:_spacevim_mappings_g['Q'] = ['call feedkeys("gQ", "n")', 'switch-to-Ex-mode']
  nnoremap gQ gQ
  let g:_spacevim_mappings_g['q'] = ['call feedkeys("gq", "n")', 'format-Nmove-text']
  nnoremap gq gq
  let g:_spacevim_mappings_g['R'] = ['call feedkeys("gR", "n")', ' enter-VREPLACE-mode']
  nnoremap gR gR
  let g:_spacevim_mappings_g['T'] = ['call feedkeys("gT", "n")', 'previous-tag-page']
  nnoremap gT gT
  let g:_spacevim_mappings_g['t'] = ['call feedkeys("gt", "n")', 'next-tag-page']
  nnoremap gt gt
  let g:_spacevim_mappings_g[']'] = ['call feedkeys("g]", "n")', 'tselect-cursor-tag']
  nnoremap g] g]
  let g:_spacevim_mappings_g['^'] = ['call feedkeys("g^", "n")', 'go-to-leftmost-no-white-character']
  nnoremap g^ g^
  let g:_spacevim_mappings_g['_'] = ['call feedkeys("g_", "n")', 'go-to-last-char']
  nnoremap g_ g_
  let g:_spacevim_mappings_g['~'] = ['call feedkeys("g~", "n")', 'swap-case-for-Nmove-text']
  nnoremap g~ g~
  let g:_spacevim_mappings_g['a'] = ['call feedkeys("ga", "n")', '󰰅 print-ascii-value-of-cursor-character']
  nnoremap ga ga
  let g:_spacevim_mappings_g['g'] = ['call feedkeys("gg", "n")', '󰗉 go-to-line-N']
  nnoremap gg gg
  let g:_spacevim_mappings_g['m'] = ['call feedkeys("gm", "n")', 'go-to-middle-of-screenline']
  nnoremap gm gm
  let g:_spacevim_mappings_g['o'] = ['call feedkeys("go", "n")', 'goto-byte-N-in-the buffer']
  nnoremap go go
  " let g:_spacevim_mappings_g['s'] = ['call feedkeys("gs", "n")', 'sleep-N-seconds']
  " nnoremap gs gs
  let g:_spacevim_mappings_g['v'] = ['call feedkeys("gv", "n")', '󰫙 reselect-the-previous-Visual-area']
  nnoremap gv gv
  let g:_spacevim_mappings_g['<C-]>'] = ['call feedkeys("g<c-]>", "n")', 'jump-to-tag-under-cursor']
  nnoremap g<c-]> g<c-]>

  if SpaceVim#plugins#existed('vim-easymotion')
    let g:_spacevim_mappings_g.L = ['call feedkeys("\<Plug>(easymotion-bd-jk)", "m")', ' jump to line']
    nmap gL <Plug>(easymotion-bd-jk)

    let g:_spacevim_mappings_g.w = ['call feedkeys("\<Plug>(easymotion-bd-w)", "m")', ' jump to word']
    nmap gw <Plug>(easymotion-bd-w)

    let g:_spacevim_mappings_g.j = ['call feedkeys("\<Plug>(easymotion-j)", "m")', ' move cursor down']
    nmap gj <Plug>(easymotion-j)

    let g:_spacevim_mappings_g.k = ['call feedkeys("\<Plug>(easymotion-k)", "m")', ' move cursor up']
    nmap gk <Plug>(easymotion-k)

    let g:_spacevim_mappings_g.h = ['call feedkeys("\<Plug>(easymotion-linebackward)", "m")', ' move cursor line backward']
    nmap gh <Plug>(easymotion-linebackward)

    let g:_spacevim_mappings_g.l = ['call feedkeys("\<Plug>(easymotion-lineforward)", "m")', ' move cursor line forward']
    nmap gl <Plug>(easymotion-lineforward)
  endif

  if SpaceVim#plugins#existed('hop.nvim')
    let g:_spacevim_mappings_g.H = { 'name': '+Hop' }

    let g:_spacevim_mappings_g.H.l = ['HopLine', ' jump to line']
    nmap gHl :HopLine<cr>

    let g:_spacevim_mappings_g.H.L = ['HopLineMW', ' jump to all line']
    nmap gHL :HopLineMW<cr>

    let g:_spacevim_mappings_g.H['^'] = ['HopLineStart', ' jump to line start']
    nmap gH^ :HopLineStart<cr>

    let g:_spacevim_mappings_g.H.w = ['HopWord', ' jump to word']
    nmap gHw :HopWord<cr>

    let g:_spacevim_mappings_g.H.W = ['HopWordMW', ' jump to all words']
    nmap gHW :HopWordMW<cr>

    let g:_spacevim_mappings_g.H['1'] = ['HopChar1', ' jump to 1 char']
    nmap gH1 :HopChar1<cr>

    let g:_spacevim_mappings_g.H['2'] = ['HopChar2', ' jump to 2 char']
    nmap gH2 :HopChar2<cr>

    let g:_spacevim_mappings_g.H.n = ['HopNodes', ' jump to treesitter node']
    nmap gHn :HopNodes<cr>

    let g:_spacevim_mappings_g.H['/'] = ['HopPattern', '󱎸 jump to pattern search']
    nmap gH/ :HopPattern<cr>
    " nmap \/ :HopPattern<cr>

    let g:_spacevim_mappings_g.H.v = ['HopVertical', '󰣟 jump to line in same column']
    nmap gHv :HopVertical<cr>
    
    let g:_spacevim_mappings_g.H.p = ['HopPasteChar1', ' paste to char']
    nmap gHp :HopPasteChar1<cr>

    let g:_spacevim_mappings_g.H.y = ['HopYankChar1', ' copy from char to char']
    nmap gHy :HopYankChar1<cr>
  endif

  if SpaceVim#plugins#existed('incsearch.vim')
    let g:_spacevim_mappings_g['#'] = ['call feedkeys("\<Plug>(incsearch-nohl-g#)")', '󰺯 backward-search-cword']
    let g:_spacevim_mappings_g['*'] = ['call feedkeys("\<Plug>(incsearch-nohl-g*)")', '󰺯 forward-search-cword']
    let g:_spacevim_mappings_g['/'] = ['call feedkeys("\<Plug>(incsearch-stay)")', '󰺯 stay-incsearch']
  endif

  " Language Syntax
  let g:_spacevim_mappings_g['D'] = ['call SpaceVim#mapping#g_capital_d()', ' goto declaration']
  " call SpaceVim#mapping#def('nnoremap <silent>', 'gD', ':call SpaceVim#mapping#g_capital_d()<CR>', ' goto declaration', '')
  let g:_spacevim_mappings_g['d'] = ['call SpaceVim#mapping#gd()', ' goto defintion']
  " call SpaceVim#mapping#def('nnoremap <silent>', 'gd', ':call SpaceVim#mapping#gd()<CR>', ' goto defintion', '')
  let g:_spacevim_mappings_g.y = ['call feedkeys("gy", "m")', ' goto type definition']

  let g:_spacevim_mappings_g['='] = ['call SpaceVim#mapping#format()', 'format-current-buffer']
  " call SpaceVim#mapping#def('nnoremap <silent>','g=',':call SpaceVim#mapping#format()<cr>','format current buffer','call SpaceVim#mapping#format()')

  " Tabs
  " nnoremap <silent>g0 :<C-u>tabfirst<CR>
  " let g:_spacevim_mappings_g['0'] = ['tabfirst', 'jump-to-first-tab']
  " nnoremap <silent>g$ :<C-u>tablast<CR>
" let g:_spacevim_mappings_g['$'] = ['tablast', 'jump-to-last-tab']

  " Select last paste
  let g:_spacevim_mappings_g['p'] = ["exe 'normal! ' . '`['.strpart(getregtype(), 0, 1).'`]'", '󰫙 select-last-paste']
  nnoremap <silent><expr> gp '`['.strpart(getregtype(), 0, 1).'`]'
  let g:_spacevim_mappings_g['r'] = ['call call(' . string(s:_function('s:previous_tab')) . ', [])', 'jump-to-previous-tab']
  nnoremap <silent><expr> gr tabpagenr('#') > 0 ? ':exe "tabnext " . tabpagenr("#")<cr>' : ''
endfunction

function! s:previous_tab() abort
  if tabpagenr('#') > 0
    exe "tabnext " . tabpagenr("#")
  endif
endfunction

" function() wrapper
if v:version > 703 || v:version == 703 && has('patch1170')
  function! s:_function(fstr) abort
    return function(a:fstr)
  endfunction
else
  function! s:_SID() abort
    return matchstr(expand('<sfile>'), '<SNR>\zs\d\+\ze__SID$')
  endfunction
  let s:_s = '<SNR>' . s:_SID() . '_'
  function! s:_function(fstr) abort
    return function(substitute(a:fstr, 's:', s:_s, 'g'))
  endfunction
endif
" vim:set et sw=2 cc=80:
