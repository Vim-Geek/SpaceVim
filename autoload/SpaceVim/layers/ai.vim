"=============================================================================
" ai.vim --- SpaceVim AI layer
" Copyright (c) 2016-2026 Phoenix Tsui & Contributors
" License: MIT
"=============================================================================
scriptencoding utf-8

""
" @section AI, layers-AI
" @parentsection layers
" `AI` layer provides AI workflow for SpaceVim.
" To load this layer:
" >
"   [[layers]]
"     name = 'ai'
" <
"
" @subsection layer options
"
" 1. `debugger_plugin`: set the debug engine. It can be `dap`
" 2. `debugger_ui`: set the debug ui. if `debugger_plugin = 'dap'`, It can be `dap-view`(default) or `dap-ui`
"
" The layer option can be used when loading the `ai` layer, for example:
" >
"   [[layers]]
"     name = 'ai'
" <
"
" @subsection key bindings
" >
"   Key binding     Description
"   SPC d b	        toggle breakpoints
"   SPC d c	      	continue session
"   SPC d C	        clear all breakpoints
"   SPC d d	      	disconnect session
"   SPC d e	      	evaluate expression
"   SPC d i	      	step in
"   SPC d l	      	show log
"   SPC d n	      	new session
"   SPC d o	      	step over
"   SPC d O	      	step out
"   SPC d r	      	restart frame
"   SPC d R	        toggle REPL
"   SPC d t	        terminate session
" <

let s:avante_provider = 'ollama'
let s:enable_avante = 0
let s:enable_ollama = 0
let s:enable_opencode = 0
let s:enable_pi = 0

function! SpaceVim#layers#ai#loadable() abort
  return has('nvim')
endfunction

function! SpaceVim#layers#ai#plugins() abort
  let plugins = []

  if has('nvim')
    call add(plugins, ['olimorris/codecompanion.nvim', { 'merged' : 0, 'loadconf' : 1 }])
  endif

  if s:enable_avante
    call add(plugins, 
      \ ['avante-corp/avante.nvim', { 'merged' : 0, 'loadconf' : 1, "depends" : [ 
      \     'nvim-lua/plenary.nvim',
      \     'MunifTanjim/nui.nvim',
      \     'nvim-mini/mini.pick',
      \     'nvim-telescope/telescope.nvim',
      \     'hrsh7th/nvim-cmp',
      \     'ibhagwan/fzf-lua',
      \     'folke/snacks.nvim',
      \     'nvim-tree/nvim-web-devicons',
      \    ]}
      \ ])
  endif


  if !empty(system('command -v opencode')) && s:enable_opencode
    call add(plugins, ['nickjvandyke/opencode.nvim', {'merged' : 0, 'loadconf' : 1 }])
  end

  if !empty(system('command -v pi')) && s:enable_pi
    call add(plugins, ['pablopunk/pi.nvim',          {'merged' : 0, 'loadconf' : 1 }])
  end

  if !empty(system('command -v ollama')) && s:enable_ollama && !has('nvim')
    call add(plugins, ['gergap/vim-ollama',          {'merged' : 0, 'loadconf' : 1 }])
  end

  return plugins
endfunction

function! SpaceVim#layers#ai#set_variable(var) abort
  let s:avante_provider = get(a:var, 'avante_provider', s:avante_provider)
  let s:enable_avante = get(a:var, 'enable_avante', s:enable_avante)
  let s:enable_ollama = get(a:var, 'enable_ollama', s:enable_ollama)
  let s:enable_opencode = get(a:var, 'enable_opencode', s:enable_opencode)
  let s:enable_pi = get(a:var, 'enable_pi', s:enable_pi)
endfunction

function! SpaceVim#layers#ai#get_options() abort
  return [
        \ 'enable_avante',
        \ 'enable_opencode',
        \ 'enable_pi',
        \ 'enable_ollama',
        \ ]

endfunction

function! SpaceVim#layers#ai#health() abort
  call SpaceVim#layers#ai#plugins()
  call SpaceVim#layers#ai#config()
  return 1
endfunction
