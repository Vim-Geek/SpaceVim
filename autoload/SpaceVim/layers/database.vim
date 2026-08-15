"=============================================================================
" database.vim --- SpaceVim database layer
" Author: Phoenix Xu < xusiyuan841028@gmail.com >
" License: GPLv3
"=============================================================================

""
" @section database, layers-database
" @parentsection layers
" `database` layer database workflow for SpaceVim.
"
" @subsection layer options
"
" @subsection key bindings
" >
"   Key binding     Description
"   SPC D a	        add connection
"   SPC D u	        toggle database ui
" <

let s:database_plugin = 'dadbod'

function! SpaceVim#layers#database#set_variable(var) abort
  let s:database_plugin = get(a:var, 'database_plugin', 'dadbod')
endfunction

function! SpaceVim#layers#database#plugins() abort
  let plugins = []

  if s:database_plugin ==# 'dadbod'
    call add(plugins,['tpope/vim-dadbod', {'merged' : 0}])
    call add(plugins,['kristijanhusak/vim-dadbod-completion', {'merged' : 0, 'on_ft': ['sql', 'mysql', 'plsql']}])
    call add(plugins,['kristijanhusak/vim-dadbod-ui', {'merged' : 0, 'loadconf_before' : 1 }])
  elseif s:database_plugin ==# 'dbee'
    call add(plugins,['kndndrj/nvim-dbee', {'merged' : 0}])
  endif
  return plugins
endfunction

function! SpaceVim#layers#database#health() abort
  call SpaceVim#layers#database#plugins()
  call SpaceVim#layers#database#config()
  return 1
endfunction

function! SpaceVim#layers#database#config() abort
  let g:_spacevim_mappings_space.D = {'name' : '+Database'}

  if s:database_plugin ==# 'dadbod'
    call SpaceVim#mapping#space#def('nnoremap', ['D', 'a'], 'DBUIAddConnection', '󱘖 add connection', 1)
    call SpaceVim#mapping#space#def('nnoremap', ['D', 'u'], 'tab DBUI', ' database UI', 1)
  endif
endfunction

function! SpaceVim#layers#database#launching(ft) abort
  echom 'database#launching'
endfunction
