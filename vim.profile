FUNCTION  airline#extensions#quickfix#inactive_qf_window()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/quickfix.vim:28
Called 5 times
Total time:   0.000034
 Self time:   0.000034

count  total (s)   self (s)
    5              0.000023   if getbufvar(a:2.bufnr, '&filetype') is# 'qf' && !empty(airline#util#getwinvar(a:2.winnr, 'quickfix_title', ''))
                                call setwinvar(a:2.winnr, 'airline_section_c', '[%{get(w:, "quickfix_title", "")}] %f %m')
    5              0.000001   endif

FUNCTION  FugitiveExtractGitDir()
    Defined: ~/.cache/vimfiles/repos/github.com/tpope/vim-fugitive/plugin/fugitive.vim:423
Called 1 time
Total time:   0.000283
 Self time:   0.000130

count  total (s)   self (s)
    1              0.000001   if type(a:path) ==# type({})
                                return get(a:path, 'fugitive_dir', get(a:path, 'git_dir', ''))
    1              0.000001   elseif type(a:path) == type(0)
    1   0.000005   0.000004     let path = s:Slash(a:path > 0 ? bufname(a:path) : bufname(''))
    1              0.000001     if getbufvar(a:path, '&filetype') ==# 'netrw'
                                  let path = s:Slash(getbufvar(a:path, 'netrw_curdir', path))
    1              0.000000     endif
                              else
                                let path = s:Slash(a:path)
    1              0.000000   endif
    1              0.000001   if path =~# '^fugitive://'
                                return fugitive#Parse(path)[1]
    1              0.000001   elseif empty(path)
                                return ''
    1              0.000000   endif
    1              0.000005   let pre = substitute(matchstr(path, '^\a\a\+\ze:'), '^.', '\u&', '')
    1              0.000001   if len(pre) && exists('*' . pre . 'Real')
                                let path = {pre}Real(path)
    1              0.000000   endif
    1   0.000046   0.000044   let root = s:Slash(fnamemodify(path, ':p:h'))
    1              0.000001   let previous = ""
    1              0.000007   let env_git_dir = len($GIT_DIR) ? s:Slash(simplify(fnamemodify(FugitiveVimPath($GIT_DIR), ':p:s?[\/]$??'))) : ''
    1   0.000005   0.000002   call s:Tree(env_git_dir)
    1   0.000110   0.000017   let ceiling_directories = s:CeilingDirectories()
    2              0.000005   while root !=# previous && root !~# '^$\|^//[^/]*$'
    2              0.000002     if index(ceiling_directories, root) >= 0
                                  break
    2              0.000000     endif
    2              0.000003     if root ==# $GIT_WORK_TREE && FugitiveIsGitDir(env_git_dir)
                                  return env_git_dir
    2              0.000002     elseif has_key(s:dir_for_worktree, root)
                                  return s:dir_for_worktree[root]
    2              0.000000     endif
    2              0.000006     let dir = substitute(root, '[\/]$', '', '') . '/.git'
    2   0.000043   0.000006     let resolved = s:ResolveGitDir(dir)
    2              0.000001     if !empty(resolved)
    1              0.000001       let s:resolved_git_dirs[dir] = resolved
    1              0.000001       return dir is# resolved || s:Tree(resolved) is# 0 ? dir : resolved
    1   0.000020   0.000002     elseif FugitiveIsGitDir(root)
                                  let s:resolved_git_dirs[root] = root
                                  return root
    1              0.000000     endif
    1              0.000001     let previous = root
    1              0.000001     let root = fnamemodify(root, ':h')
    1              0.000001   endwhile
                              return ''

FUNCTION  coc#util#get_changedtick()
    Defined: ~/.cache/vimfiles/repos/github.com/neoclide/coc.nvim_release/autoload/coc/util.vim:678
Called 19 times
Total time:   0.000281
 Self time:   0.000281

count  total (s)   self (s)
   19              0.000138   if s:is_vim && bufloaded(a:bufnr)
                                " Flush buffered listener changes and read deferred content (#5524).
                                call coc#api#Buf_flush(a:bufnr)
   19              0.000013   endif
   19              0.000061   return getbufvar(a:bufnr, 'changedtick')

FUNCTION  <SNR>535_set_clean_jobs_variable()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/async.vim:80
Called 1 time
Total time:   0.000004
 Self time:   0.000004

count  total (s)   self (s)
    1              0.000001   if !has_key(s:clean_jobs, a:vcs)
                                let s:clean_jobs[a:vcs] = {}
    1              0.000000   endif
    1              0.000002   let s:clean_jobs[a:vcs][a:file]=a:id

FUNCTION  dein#util#_redir()
    Defined: ~/.SpaceVim/bundle/dein.vim/autoload/dein/util.vim:611
Called 2 times
Total time:   0.000376
 Self time:   0.000376

count  total (s)   self (s)
    2              0.000002   if exists('*execute')
    2              0.000370     return execute(a:cmd)
                              else
                                let [save_verbose, save_verbosefile] = [&verbose, &verbosefile]
                                set verbose=0 verbosefile=
                                redir => res
                                silent! execute a:cmd
                                redir END
                                let [&verbose, &verbosefile] = [save_verbose, save_verbosefile]
                                return res
                              endif

FUNCTION  <SNR>335_check_defined_section()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions.vim:48
Called 3 times
Total time:   0.000011
 Self time:   0.000011

count  total (s)   self (s)
    3              0.000007   if !exists('w:airline_section_{a:name}')
                                let w:airline_section_{a:name} = g:airline_section_{a:name}
    3              0.000001   endif

FUNCTION  dein#util#_call_hook()
    Defined: ~/.SpaceVim/bundle/dein.vim/autoload/dein/util.vim:498
Called 2 times
Total time:   0.004201
 Self time:   0.000044

count  total (s)   self (s)
    2              0.000002   let hook = 'hook_' . a:hook_name
    2   0.000200   0.000031   let plugins = filter(dein#util#_tsort( dein#util#_get_plugins((a:0 ? a:1 : []))), { _, val ->    ((a:hook_name !=# 'source'      && a:hook_name !=# 'post_source') || val.sourced)    && has_key(val, hook) && isdirectory(val.path)    && (!has_key(val, 'if') || eval(val.if)) })
    3              0.000002   for plugin in plugins
    1   0.003992   0.000004     call dein#util#_execute_hook(plugin, plugin[hook])
    3              0.000001   endfor

FUNCTION  airline#util#has_lawrencium()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/util.vim:182
Called 1382 times
Total time:   0.003850
 Self time:   0.003850

count  total (s)   self (s)
 1382              0.001565     if !exists("s:has_lawrencium")
    1              0.000001       let s:has_lawrencium  = exists('*lawrencium#statusline')
 1382              0.000256     endif
 1382              0.000671     return s:has_lawrencium

FUNCTION  <SNR>521_close_floating_win()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup/matchparen.vim:939
Called 393 times
Total time:   0.000588
 Self time:   0.000588

count  total (s)   self (s)
  393              0.000339   if !exists('s:float_id')
  393              0.000114     return
                              endif
                              if (has('nvim-0.12') && s:float_id > 0 && nvim_win_is_valid(s:float_id)) || (!has('nvim-0.12') && win_id2win(s:float_id) > 0)
                                call s:do_popup_autocmd_leave(s:float_id)
                                call nvim_win_close(s:float_id, 0)
                              endif
                              let s:float_id = 0

FUNCTION  airline#extensions#coc#get_error()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/coc.vim:13
Called 3 times
Total time:   0.000032
 Self time:   0.000011

count  total (s)   self (s)
    3   0.000031   0.000010   return airline#extensions#coc#get('error')

FUNCTION  coc#util#do_autocmd()
    Defined: ~/.cache/vimfiles/repos/github.com/neoclide/coc.nvim_release/autoload/coc/util.vim:398
Called 7 times
Total time:   0.000544
 Self time:   0.000106

count  total (s)   self (s)
    7              0.000070   if exists('#User#'.a:name)
    5   0.000464   0.000026     exe 'doautocmd <nomodeline> User '.a:name
    7              0.000002   endif

FUNCTION  <SNR>503_call()
    Defined: ~/.cache/vimfiles/repos/github.com/neoclide/coc.nvim_release/autoload/coc/highlight.vim:15
Called 396 times
Total time:   0.009585
 Self time:   0.009585

count  total (s)   self (s)
  396              0.000200   try
  396              0.000225     if s:is_vim
                                  call call(s:func_map[a:name], a:args)
  396              0.000104     else
  396              0.006905       call call(v:lua.require('coc.highlight')[a:name], a:args)
  396              0.000109     endif
                              catch /.*/
                                " Need try catch here on vim9
                                let name = s:is_vim ? get(s:func_map, a:name, a:name) : 'coc.highlight.' . a:name
                                call coc#compat#send_error(name, s:is_vim)
  396              0.000139   endtry

FUNCTION  <SNR>339_parse_hunk_status_dict()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/hunks.vim:43
Called 1383 times
Total time:   0.006600
 Self time:   0.006600

count  total (s)   self (s)
 1383              0.001027   let result = [0, 0, 0]
 1383              0.001985   let result[0] = get(a:hunks, 'added', 0)
 1383              0.001292   let result[1] = get(a:hunks, 'changed', 0)
 1383              0.001132   let result[2] = get(a:hunks, 'removed', 0)
 1383              0.000580   return result

FUNCTION  airline#check_mode()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline.vim:227
Called 1384 times
Total time:   0.074242
 Self time:   0.070705

count  total (s)   self (s)
 1384              0.001619   if !has_key(s:contexts, a:winnr)
                                return ''
 1384              0.000749   endif
 1384              0.001947   let context = s:contexts[a:winnr]
                            
 1384              0.001681   if get(w:, 'airline_active', 1)
 1384              0.001313     let m = mode(1)
                                " Refer :help mode() to see the list of modes
                                "   NB: 'let mode' here refers to the display colour _groups_,
                                "   not the literal mode's code (i.e., m). E.g., Select modes
                                "   v, S and ^V use 'visual' since they are of similar ilk.
                                "   Some modes do not get recognised for status line purposes:
                                "   no, nov, noV, no^V, !, cv, and ce.
                                "   Mode name displayed is handled in init.vim (g:airline_mode_map).
                                "
 1384              0.001589     if m[0] ==# "i"
                                  let mode = ['insert']  " Insert modes + submodes (i, ic, ix)
 1384              0.001998     elseif m[0] == "R"
                                  let mode = ['replace']  " Replace modes + submodes (R, Rc, Rv, Rx) (NB: case sensitive as 'r' is a mode)
 1384              0.005978     elseif m[0] =~ '\v(v|V||s|S|)'
                                    let mode = ['visual']  " Visual and Select modes (v, V, ^V, s, S, ^S))
 1384              0.000595     elseif m ==# "t"
                                  let mode = ['terminal']  " Terminal mode (only has one mode (t))
 1384              0.003010     elseif m[0] =~ '\v(c|r|!)'
                                  let mode = ['commandline']  " c, cv, ce, r, rm, r? (NB: cv and ce stay showing as mode entered from)
 1384              0.000322     else
 1384              0.001169       let mode = ['normal']  " Normal mode + submodes (n, niI, niR, niV; plus operator pendings no, nov, noV, no^V)
 1384              0.000298     endif
 1384              0.002859     if exists("*VMInfos") && !empty(VMInfos())
                                  " Vim plugin Multiple Cursors https://github.com/mg979/vim-visual-multi
                                  let m = 'multi'
 1384              0.000264     endif
                                " Adjust to handle additional modes, which don't display correctly otherwise
 1384              0.003534     if index(['niI', 'niR', 'niV', 'ic', 'ix', 'Rc', 'Rv', 'Rx', 'multi'], m) == -1
 1384              0.000823       let m = m[0]
 1384              0.000266     endif
 1384              0.002764     let w:airline_current_mode = get(g:airline_mode_map, m, m)
                              else
                                let mode = ['inactive']
                                let w:airline_current_mode = get(g:airline_mode_map, '__')
 1384              0.000279   endif
                            
 1384              0.002302   if g:airline_detect_modified && &modified
                                call add(mode, 'modified')
 1384              0.000264   endif
                            
 1384              0.001339   if g:airline_detect_paste && &paste
                                call add(mode, 'paste')
 1384              0.000230   endif
                            
 1384              0.001797   if g:airline_detect_crypt && exists("+key") && !empty(&key)
                                call add(mode, 'crypt')
 1384              0.000210   endif
                            
 1384              0.000950   if g:airline_detect_spell && &spell
                                call add(mode, 'spell')
 1384              0.000202   endif
                            
 1384              0.001348   if &readonly || ! &modifiable
    4              0.000010     call add(mode, 'readonly')
 1384              0.000209   endif
                            
 1384              0.003636   let mode_string = join(mode)
 1384              0.001978   if get(w:, 'airline_lastmode', '') != mode_string
    1   0.000207   0.000005     call airline#highlighter#highlight_modified_inactive(context.bufnr)
    1   0.003302   0.000019     call airline#highlighter#highlight(mode, string(context.bufnr))
    1   0.000055   0.000003     call airline#util#doautocmd('AirlineModeChanged')
    1              0.000001     let w:airline_lastmode = mode_string
 1384              0.000222   endif
                            
 1384              0.000544   return ''

FUNCTION  coc#util#get_format_opts()
    Defined: ~/.cache/vimfiles/repos/github.com/neoclide/coc.nvim_release/autoload/coc/util.vim:421
Called 1 time
Total time:   0.000011
 Self time:   0.000011

count  total (s)   self (s)
    1              0.000002   let bufnr = a:bufnr && bufloaded(a:bufnr) ? a:bufnr : bufnr('%')
    1              0.000002   let tabsize = getbufvar(bufnr, '&shiftwidth')
    1              0.000000   if tabsize == 0
                                let tabsize = getbufvar(bufnr, '&tabstop')
    1              0.000000   endif
    1              0.000005   return { 'tabsize': tabsize, 'expandtab': getbufvar(bufnr, '&expandtab'), 'insertFinalNewline': getbufvar(bufnr, '&eol'), 'trimTrailingWhitespace': getbufvar(bufnr, 'coc_trim_trailing_whitespace', 0), 'trimFinalNewlines': getbufvar(bufnr, 'coc_trim_final_newlines', 0) }

FUNCTION  delimitMate#Get()
    Defined: ~/.cache/vimfiles/repos/github.com/Raimondi/delimitMate/autoload/delimitMate.vim:262
Called 115 times
Total time:   0.001002
 Self time:   0.000343

count  total (s)   self (s)
  115   0.000987   0.000328   return call('s:get', a:000)

FUNCTION  airline#extensions#branch#update_untracked_config()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/branch.vim:193
Called 1378 times
Total time:   0.007435
 Self time:   0.007435

count  total (s)   self (s)
 1378              0.001893   if !has_key(s:vcs_config[a:vcs].untracked, a:file)
                                return
 1378              0.002458   elseif s:vcs_config[a:vcs].untracked[a:file] != b:buffer_vcs_config[a:vcs].untracked
                                let b:buffer_vcs_config[a:vcs].untracked = s:vcs_config[a:vcs].untracked[a:file]
                                unlet! b:airline_head
 1378              0.000242   endif

FUNCTION  <SNR>520_init_delim_lists()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup/loader.vim:127
Called 4 times
Total time:   0.000584
 Self time:   0.000154

count  total (s)   self (s)
    4              0.000015   let l:lists = { 'delim_tex': {   'regex': [],   'regex_capture': [],   'midmap': {}, },}
                            
                              " very tricky examples:
                              " good: let b:match_words = '\(\(foo\)\(bar\)\):\3\2:end\1'
                              " bad:  let b:match_words = '\(foo\)\(bar\):more\1:and\2:end\1\2'
                            
                              " *subtlety*: there is a huge assumption in matchit:
                              "   ``It should be possible to resolve back references
                              "     from any pattern in the group.''
                              " we don't explicitly check this, but the behavior might
                              " be unpredictable if such groups are encountered.. (ref-1)
                            
    4              0.000010   if exists('g:matchup_hotfix') && has_key(g:matchup_hotfix, &filetype)
                                call call(g:matchup_hotfix[&filetype], [])
    4              0.000008   elseif exists('g:matchup_hotfix_'.&filetype)
                                call call(g:matchup_hotfix_{&filetype}, [])
    4              0.000004   elseif exists('b:matchup_hotfix')
                                call call(b:matchup_hotfix, [])
    4              0.000001   endif
                            
                              " parse matchpairs and b:match_words
    4              0.000009   let l:match_words = !a:no_words ? get(b:, 'match_words', '') : ''
    4              0.000006   if !empty(l:match_words) && l:match_words !~# ':'
                                execute 'let l:match_words =' b:match_words
    4              0.000001   endif
    4              0.000005   let l:simple = empty(l:match_words)
                            
    4              0.000009   let l:mps = escape(&matchpairs, '[$^.*~\\/?]')
    4              0.000007   if !get(b:, 'matchup_delim_nomatchpairs', 0) && !empty(l:mps)
    4              0.000009     let l:match_words .= (l:simple ? '' : ',').l:mps
    4              0.000001   endif
                            
    4              0.000002   if l:simple
    4   0.000458   0.000028     return s:init_delim_lists_fast(l:match_words)
                              endif
                            
                              let l:sets = split(l:match_words, g:matchup#re#not_bslash.',')
                            
                              if a:filter_words
                                call filter(l:sets, 'v:val =~? "^[^a-zA-Z]\\{3,18\\}$"')
                                if empty(l:sets)
                                  return s:init_delim_lists_fast(l:match_words)
                                endif
                              endif
                            
                              " do not duplicate whole groups of match words
                              let l:seen = {}
                              for l:s in l:sets
                                " very special case, escape bare [:]
                                " TODO: the bare [] bug might show up in other places too
                                if l:s ==# '[:]' || l:s ==# '\[:\]'
                                  let l:s = '\[:]'
                                endif
                            
                                if has_key(l:seen, l:s) | continue | endif
                                let l:seen[l:s] = 1
                            
                                if l:s =~# '^\s*$' | continue | endif
                            
                                let l:words = split(l:s, g:matchup#re#not_bslash.':')
                            
                                if len(l:words) < 2 | continue | endif
                            
                                " stores series-level information
                                let l:extra_info = {}
                            
                                " stores information for each word
                                let l:extra_list = map(range(len(l:words)), '{}')
                            
                                " pre-process various \g{special} instructions
                                let l:replacement = { 'hlend': '\%(hlend\)\{0}', 'syn': ''}
                                for l:i in range(len(l:words))
                                  let l:special_flags = []
                                  let l:words[l:i] = substitute(l:words[l:i], g:matchup#re#gspec, '\=[get(l:replacement,submatch(1),""),' . 'add(l:special_flags,' . '[submatch(1),submatch(2)])][0]', 'g')
                                  for [l:f, l:a] in l:special_flags
                                    let l:extra_list[l:i][l:f] = len(l:a) ? l:a : 1
                                  endfor
                                endfor
                            
                                " we will resolve backrefs to produce two sets of words,
                                " one with \(foo\)s and one with \1s, along with a set of
                                " bookkeeping structures
                                let l:words_backref = copy(l:words)
                            
                                " *subtlety*: backref numbers refer to the capture groups
                                " in the 'open' pattern so we have to carefully keep track
                                " of the group renumbering
                                let l:group_renumber = {}
                                let l:augment_comp = {}
                                let l:all_needed_groups = {}
                            
                                " *subtlety*: when replacing things like \1 with \(...\)
                                " the insertion could possibly contain back references of
                                " its own; this poses a very difficult bookkeeping problem,
                                " so we just disallow it.. (ref-2)
                            
                                " get the groups like \(foo\) in the 'open' pattern
                                let l:cg = matchup#loader#get_capture_groups(l:words[0])
                            
                                " if any of these contain \d raise a warning
                                " and substitute it out (ref-2)
                                for l:cg_i in keys(l:cg)
                                  if l:cg[l:cg_i].str =~# g:matchup#re#backref
                                    echohl WarningMsg
                                    echom 'match-up: capture group' l:cg[l:cg_i].str 'should not contain backrefs (ref-2)'
                                    echohl None
                                    let l:cg[l:cg_i].str = substitute(l:cg[l:cg_i].str, g:matchup#re#backref, '', 'g')
                                  endif
                                endfor
                            
                                " for the 'open' pattern, create a series of replacements
                                " of the capture groups with corresponding \9, \8, ..., \1
                                " this must be done deepest to shallowest
                                let l:augments = {}
                                let l:order = matchup#loader#capture_group_replacement_order(l:cg)
                            
                                let l:curaug = l:words[0]
                                " TODO: \0 should match the whole pattern..
                                " augments[0] is the original words[0] with original capture groups
                                let l:augments[0] = l:curaug " XXX does putting this in 0 make sense?
                                for l:j in l:order
                                  " these indexes are not invalid because we work backwards
                                  let l:curaug = strpart(l:curaug, 0, l:cg[l:j].pos[0]) .('\'.l:j).strpart(l:curaug, l:cg[l:j].pos[1])
                                  let l:augments[l:j] = l:curaug
                                endfor
                            
                                " TODO this logic might be bad BADLOGIC
                                " should we not fill groups that aren't needed?
                                " dragons: create the augmentation operators from the
                                " open pattern- this is all super tricky!!
                                " TODO we should be building the augment later, so
                                " we can remove augments that can never be filled
                            
                                " now for the rest of the words...
                                for l:i in range(1, len(l:words)-1)
                            
                                  " first get rid of the capture groups in this pattern
                                  let l:words_backref[l:i] = matchup#loader#remove_capture_groups( l:words_backref[l:i])
                            
                                  " get the necessary \1, \2, etc back-references
                                  let l:needed_groups = []
                                  call substitute(l:words_backref[l:i], g:matchup#re#backref, '\=len(add(l:needed_groups, submatch(1)))', 'g')
                                  call filter(l:needed_groups, 'index(l:needed_groups, v:val) == v:key')
                            
                                  " warn if the back-referenced groups don't actually exist
                                  for l:ng in l:needed_groups
                                    if has_key(l:cg, l:ng)
                                      let l:all_needed_groups[l:ng] = 1
                                    else
                                      echohl WarningMsg
                                      echom 'match-up: backref \' . l:ng 'requested but no ' . 'matching capture group provided'
                                      echohl None
                                    endif
                                  endfor
                            
                                  " substitute capture groups into the backrefs and keep
                                  " track of the mapping to the original backref number
                                  let l:group_renumber[l:i] = {}
                            
                                  let l:cg2 = {}
                                  for l:bref in l:needed_groups
                            
                                    " turn things like \1 into \(...\)
                                    " replacement is guaranteed to exist and not contain \d
                                    let l:words_backref[l:i] = substitute(l:words_backref[l:i], g:matchup#re#backref, '\='''.l:cg[l:bref].str."'", '')    " not global!!
                            
                                    " complicated: need to count the number of inserted groups
                                    let l:prev_max = max(keys(l:cg2))
                                    let l:cg2 = matchup#loader#get_capture_groups(l:words_backref[l:i])
                            
                                    for l:cg2_i in sort(keys(l:cg2), s:Nsort)
                                      if l:cg2_i > l:prev_max
                                        " maps capture groups to 'open' back reference numbers
                                        let l:group_renumber[l:i][l:cg2_i] = l:bref + (l:cg2_i - 1 - l:prev_max)
                                      endif
                                    endfor
                            
                                    " if any backrefs remain, replace with re-numbered versions
                                    let l:words_backref[l:i] = substitute(l:words_backref[l:i], g:matchup#re#not_bslash.'\\'.l:bref, '\\\=l:group_renumber[l:i][submatch(1)]', 'g')
                                  endfor
                            
                                  " mostly a sanity check
                                  if matchup#util#has_duplicate_str(values(l:group_renumber[l:i]))
                                    echohl ErrorMsg
                                    echom 'match-up: duplicate bref in set ' l:s ':' l:i
                                    echohl None
                                  endif
                            
                                  " compile the augment list for this set of backrefs, going
                                  " deepest first and combining as many steps as possible
                                  let l:resolvable = {}
                                  let l:dependency = {}
                            
                                  let l:instruct = []
                                  for l:j in l:order
                                    " the in group is the local number from this word pattern
                                    let l:in_grp_l = keys(filter( deepcopy(l:group_renumber[l:i]), 'v:val == l:j'))
                            
                                    if empty(l:in_grp_l) | continue | endif
                                    let l:in_grp = l:in_grp_l[0]
                            
                                    " if anything depends on this, flush out the current resolvable
                                    if has_key(l:dependency, l:j)
                                      call add(l:instruct, copy(l:resolvable))
                                      let l:dependency = {}
                                    endif
                            
                                    " walk up the tree marking any new dependency
                                    let l:node = l:j
                                    for l:dummy in range(11)
                                      let l:node = l:cg[l:node].parent
                                      if l:node == 0 | break | endif
                                      let l:dependency[l:node] = 1
                                    endfor
                            
                                    " mark l:j as resolvable
                                    let l:resolvable[l:j] = l:in_grp
                                  endfor
                            
                                  if !empty(l:resolvable)
                                    call add(l:instruct, copy(l:resolvable))
                                  endif
                            
                                  " *note*: recall that l:augments[2] is the result of augments
                                  " up to and including 2
                            
                                  " this is a set of instructions of which brefs to resolve
                                  let l:augment_comp[l:i] = []
                                  for l:instr in l:instruct
                                    " the smallest key is the greediest, due to l:order
                                    let l:minkey = min(keys(l:instr))
                                    call insert(l:augment_comp[l:i], { 'inputmap': {}, 'outputmap': {}, 'str': l:augments[l:minkey],})
                            
                                    let l:remaining_out = {}
                                    for l:out_grp in keys(l:cg)
                                      let l:remaining_out[l:out_grp] = 1
                                    endfor
                            
                                    " input map turns this word pattern numbers into 'open' numbers
                                    for [l:out_grp, l:in_grp] in items(l:instr)
                                      let l:augment_comp[l:i][0].inputmap[l:in_grp] = l:out_grp
                                      if has_key(l:remaining_out, l:out_grp)
                                        call remove(l:remaining_out, l:out_grp)
                                      endif
                                    endfor
                            
                                    " output map turns remaining group numbers into 'open' numbers
                                    let l:counter = 1
                                    for l:out_grp in sort(keys(l:remaining_out), s:Nsort)
                                      let l:augment_comp[l:i][0].outputmap[l:counter] = l:out_grp
                                      let l:counter += 1
                                    endfor
                                  endfor
                            
                                  " if l:instruct was empty, there are no constraints
                                  if empty(l:instruct) && !empty(l:augments)
                                    let l:augment_comp[l:i] = [{ 'inputmap': {}, 'outputmap': {}, 'str': l:augments[0],}]
                                    for l:cg_i in keys(l:cg)
                                      let l:augment_comp[l:i][0].outputmap[l:cg_i] = l:cg_i
                                    endfor
                                  endif
                                endfor
                            
                                " strip out unneeded groups in output maps
                                for l:i in keys(l:augment_comp)
                                  for l:aug in l:augment_comp[l:i]
                                    call filter(l:aug.outputmap, 'has_key(l:all_needed_groups, v:key)')
                                  endfor
                                endfor
                            
                                " TODO should l:words[0] actually be used? BADLOGIC
                                " the last element in the order gives the most augmented string
                                " this includes groups that might not actually be needed elsewhere
                                " as a concrete example,
                                " l:augments = { '0': '\<\(wh\%[ile]\|for\)\>', '1': '\<\1\>'}
                                " l:words[0] = \<\1\> (bad)
                                " instead, get the furthest out needed augment.. Heuristic TODO
                                for l:g in add(reverse(copy(l:order)), 0)
                                  if has_key(l:all_needed_groups, l:g)
                                    let l:words[0] = l:augments[l:g]
                                    break
                                  endif
                                endfor
                            
                                " check whether any of these patterns has \zs
                                let l:extra_info.has_zs = match(l:words_backref, g:matchup#re#zs) >= 0
                            
                                " check if hlend is used in any mid
                                if !empty(filter(copy(l:extra_list[1:-2]), 'get(v:val, "hlend")'))
                                  let l:extra_info.mid_hlend = 1
                                endif
                            
                                " this is the original set of words plus the set of augments
                                " TODO this should probably be renamed
                                " (also called regexone)
                                call add(l:lists.delim_tex.regex, { 'open'     : l:words[0], 'close'    : l:words[-1], 'mid'      : join(l:words[1:-2], '\|'), 'mid_list' : l:words[1:-2], 'augments' : l:augments,})
                            
                                " this list has \(groups\) and we also stuff recapture data
                                " TODO this should probably be renamed
                                " (also called regextwo)
                                call add(l:lists.delim_tex.regex_capture, { 'open'     : l:words_backref[0], 'close'    : l:words_backref[-1], 'mid'      : join(l:words_backref[1:-2], '\|'), 'mid_list' : l:words_backref[1:-2], 'need_grp' : l:all_needed_groups, 'grp_renu' : l:group_renumber, 'aug_comp' : l:augment_comp, 'extra_list' : l:extra_list, 'extra_info' : l:extra_info,})
                              endfor
                            
                              " load info for advanced mid-mapper
                              if exists('b:match_midmap') && type(b:match_midmap) == type([])
                                let l:elems = deepcopy(b:match_midmap)
                                let l:lists.delim_tex.midmap = { 'elements': l:elems, 'strike': '\%(' . join(map(range(len(l:elems)),   '"\\(".l:elems[v:val][1]."\\)"'), '\|') . '\)'}
                              endif
                            
                              " generate combined lists
                              let l:lists.delim_all = {}
                              let l:lists.all = {}
                              for l:k in ['regex', 'regex_capture', 'midmap']
                                let l:lists.delim_all[l:k] = l:lists.delim_tex[l:k]
                                let l:lists.all[l:k] = l:lists.delim_all[l:k]
                              endfor
                            
                              return l:lists

FUNCTION  dein#util#_join_rtp()
    Defined: ~/.SpaceVim/bundle/dein.vim/autoload/dein/util.vim:576
Called 1 time
Total time:   0.000053
 Self time:   0.000053

count  total (s)   self (s)
    1              0.000052   return (stridx(a:runtimepath, '\,') < 0 && stridx(a:rtp, ',') < 0) ? join(a:list, ',') : join(map(copy(a:list), { _, val -> s:escape(val) }), ',')

FUNCTION  SpaceVim#mapping#guide#start_by_prefix()
    Defined: ~/.SpaceVim/autoload/SpaceVim/mapping/guide.vim:110
Called 1 time
Total time:   0.000000
 Self time:   0.000000

count  total (s)   self (s)
                                lua require("spacevim.plugin.guide").start_by_prefix( require("spacevim").eval("a:vis"), require("spacevim").eval("a:key") )

FUNCTION  <SNR>529_cancel_cur_job()
    Defined: ~/.cache/vimfiles/repos/github.com/RRethy/vim-hexokinase/autoload/hexokinase/v2/scraper.vim:83
Called 2 times
Total time:   0.000035
 Self time:   0.000035

count  total (s)   self (s)
    2              0.000001     try
    2              0.000004         if has('nvim')
    2              0.000003             let b:hexokinase_job_id = get(b:, 'hexokinase_job_id', -1)
    2              0.000015             call chanclose(b:hexokinase_job_id)
                                    else
                                        if has_key(b:, 'hexokinase_job')
                                            call ch_close(b:hexokinase_job)
                                        endif
    1              0.000000         endif
    1              0.000003     catch /E90[06]/
    2              0.000003     endtry

FUNCTION  airline#extensions#coc#get_warning()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/coc.vim:9
Called 3 times
Total time:   0.000028
 Self time:   0.000011

count  total (s)   self (s)
    3   0.000028   0.000010   return airline#extensions#coc#get('warning')

FUNCTION  CursorHold_Cb()
    Defined: ~/.cache/vimfiles/repos/github.com/antoinemadec/FixCursorHold.nvim/plugin/fix_cursorhold_nvim.vim:19
Called 14 times
Total time:   0.005955
 Self time:   0.000336

count  total (s)   self (s)
   14              0.000086   if v:exiting isnot v:null
                                return
   14              0.000009   endif
   14   0.000380   0.000118   set eventignore-=CursorHold
   14   0.005244   0.000043   doautocmd <nomodeline> CursorHold
   14   0.000207   0.000050   set eventignore+=CursorHold

FUNCTION  airline#extensions#nvimlsp#get()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/nvimlsp.vim:17
Called 6 times
Total time:   0.000100
 Self time:   0.000100

count  total (s)   self (s)
    6              0.000094   if has('nvim-0.11') && luaeval('vim.tbl_isempty(vim.lsp.get_clients({ bufnr = 0 }))')
    6              0.000003     return ''
                              elseif !has('nvim-0.11') && luaeval('vim.tbl_isempty(vim.lsp.buf_get_clients(0))')
                                return ''
                              endif
                            
                              let error_symbol = get(g:, 'airline#extensions#nvimlsp#error_symbol', 'E:')
                              let warning_symbol = get(g:, 'airline#extensions#nvimlsp#warning_symbol', 'W:')
                              let show_line_numbers = get(g:, 'airline#extensions#nvimlsp#show_line_numbers', 1)
                            
                              let is_err = a:type ==# 'Error'
                            
                              let symbol = is_err ? error_symbol : warning_symbol
                            
                              if luaeval("pcall(require, 'vim.diagnostic')")
                                let severity = a:type == 'Warning' ? 'Warn' : a:type
                                let num = len(v:lua.vim.diagnostic.get(0, { 'severity': severity }))
                              elseif luaeval("pcall(require, 'vim.lsp.diagnostic')")
                                let num = v:lua.vim.lsp.diagnostic.get_count(0, a:type)
                              else
                                let num = v:lua.vim.lsp.util.buf_diagnostics_count(a:type)
                              endif
                            
                              if show_line_numbers == 1 && luaeval("pcall(require, 'vim.diagnostic')") && num > 0
                                return s:airline_nvimlsp_count(num, symbol) . <sid>airline_nvimlsp_get_line_number(num, a:type)
                              else
                                return s:airline_nvimlsp_count(num, symbol)
                              endif

FUNCTION  <SNR>352_get_number()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/tabline/buffers.vim:173
Called 2 times
Total time:   0.000022
 Self time:   0.000022

count  total (s)   self (s)
    2              0.000001   if len(s:number_map) == 0
                                return a:index
    2              0.000000   endif
    2              0.000002   let bidx_mode = get(g:, 'airline#extensions#tabline#buffer_idx_mode', 0)
    2              0.000002   let number_format = bidx_mode > 1 ? '%02d' : '%d'
    2              0.000002   let l:count = bidx_mode == 2 ? a:index+11 : a:index+1
    2              0.000012   return join(map(split(printf(number_format, l:count), '\zs'), 'get(s:number_map, v:val, "")'), '')

FUNCTION  dein#util#_get_runtime_path()
    Defined: ~/.SpaceVim/bundle/dein.vim/autoload/dein/util.vim:28
Called 1 time
Total time:   0.000002
 Self time:   0.000002

count  total (s)   self (s)
    1              0.000001   if g:dein#_runtime_path !=# ''
    1              0.000001     return g:dein#_runtime_path
                              endif
                            
                              let g:dein#_runtime_path = dein#util#_get_cache_path() . '/.dein'
                              call dein#util#_safe_mkdir(g:dein#_runtime_path)
                              return g:dein#_runtime_path

FUNCTION  <SNR>192_AsyncRequest()
    Defined: ~/.cache/vimfiles/repos/github.com/neoclide/coc.nvim_release/plugin/coc.vim:125
Called 14 times
Total time:   0.000742
 Self time:   0.000132

count  total (s)   self (s)
   14              0.000030   let Cb = empty(a:args)? v:null : a:args[len(a:args) - 1]
   14              0.000011   if type(Cb) == 2
                                if !coc#rpc#ready()
                                  call Cb('service not started', v:null)
                                else
                                  call coc#rpc#request_async(a:name, a:args[0:-2], Cb)
                                endif
                                return ''
   14              0.000002   endif
   14   0.000641   0.000031   call coc#rpc#notify(a:name, a:args)
   14              0.000003   return ''

FUNCTION  airline#extensions#tabline#buffers#get()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/tabline/buffers.vim:51
Called 427 times
Total time:   0.065049
 Self time:   0.005159

count  total (s)   self (s)
  427              0.000488   let curbuf = bufnr('%')
  427              0.000281   let curtab = tabpagenr()
  427              0.000138   try
  427   0.052800   0.001429     call <sid>map_keys()
                              catch
                                " no-op
  427              0.000160   endtry
  427              0.000739   if curbuf == s:current_bufnr && curtab == s:current_tabnr && &columns == s:column_width
  425              0.000879     if !g:airline_detect_modified || getbufvar(curbuf, '&modified') == s:current_modified
  425              0.000329       return s:current_tabline
                                endif
    2              0.000000   endif
                            
    2   0.000079   0.000007   let b = airline#extensions#tabline#new_builder()
    2              0.000003   let tab_bufs = tabpagebuflist(tabpagenr())
    2              0.000001   let show_buf_label_first = 0
                            
    2              0.000002   if get(g:, 'airline#extensions#tabline#buf_label_first', 0)
                                let show_buf_label_first = 1
    2              0.000000   endif
    2              0.000001   if show_buf_label_first
                                call airline#extensions#tabline#add_label(b, 'buffers', 0)
    2              0.000000   endif
                            
    2              0.000003   let b.tab_bufs = tabpagebuflist(tabpagenr())
                            
    2              0.000001   let b.overflow_group = 'airline_tabhid'
    2   0.000271   0.000008   let b.buffers = airline#extensions#tabline#buflist#list()
    2              0.000002   if get(g:, 'airline#extensions#tabline#current_first', 0)
                                if index(b.buffers, curbuf) > -1
                                  call remove(b.buffers, index(b.buffers, curbuf))
                                endif
                                let b.buffers = [curbuf] + b.buffers
    2              0.000000   endif
                            
    2              0.000002   function! b.get_group(i) dict
                                let bufnum = get(self.buffers, a:i, -1)
                                if bufnum == -1
                                  return ''
                                endif
                                let group = airline#extensions#tabline#group_of_bufnr(self.tab_bufs, bufnum)
                                if bufnum == bufnr('%')
                                  let s:current_modified = (group == 'airline_tabmod') ? 1 : 0
                                endif
                                return group
                              endfunction
                            
    2              0.000003   if has("tablineat")
                                " Neovim version
    2              0.000001     function! b.get_pretitle(i) dict
                                  let bufnum = get(self.buffers, a:i, -1)
                                  return '%'.bufnum.'@airline#extensions#tabline#buffers#clickbuf@'
                                endfunction
                            
    2              0.000001     function! b.get_posttitle(i) dict
                                  return '%X'
                                endfunction
    2              0.000000   endif
                            
    2              0.000003   if has("statusline_click")
                                " Vim version
                                function! b.get_pretitle(i) dict
                                  return '%'.get(self.buffers, a:i, -1).'[airline#extensions#tabline#buffers#clickbufVim]'
                                endfunction
                            
                                function! b.get_posttitle(i) dict
                                  return '%[]'
                                endfunction
    2              0.000000   endif
                            
    2              0.000001   function! b.get_title(i) dict
                                let bufnum = get(self.buffers, a:i, -1)
                                let group = self.get_group(a:i)
                                let pgroup = self.get_group(a:i - 1)
                                " always add a space when powerline_fonts are used
                                " or for the very first item
                                if get(g:, 'airline_powerline_fonts', 0) || a:i == 0
                                  let space = s:spc
                                else
                                  let space= (pgroup == group ? s:spc : '')
                                endif
                            
                                if get(g:, 'airline#extensions#tabline#buffer_idx_mode', 0)
                                  if len(s:number_map) > 0
                                    return space. s:get_number(a:i) . '%(%{airline#extensions#tabline#get_buffer_name('.bufnum.')}%)' . s:spc
                                  else
                                    return '['.(a:i+1).s:spc.'%(%{airline#extensions#tabline#get_buffer_name('.bufnum.')}%)'.']'
                                  endif
                                else
                                  return space.'%(%{airline#extensions#tabline#get_buffer_name('.bufnum.')}%)'.s:spc
                                endif
                              endfunction
                            
    2              0.000004   let current_buffer = max([index(b.buffers, curbuf), 0])
    2              0.000002   let last_buffer = len(b.buffers) - 1
    2   0.000018   0.000004   call b.insert_titles(current_buffer, 0, last_buffer)
                            
    2   0.000006   0.000003   call b.add_section('airline_tabfill', '')
    2   0.000005   0.000002   call b.split()
    2   0.000005   0.000002   call b.add_section('airline_tabfill', '')
    2              0.000001   if !show_buf_label_first
    2   0.000028   0.000008     call airline#extensions#tabline#add_label(b, 'buffers', 1)
    2              0.000000   endif
                            
    2   0.000020   0.000007   call airline#extensions#tabline#add_tab_label(b)
                            
    2              0.000001   let s:current_bufnr = curbuf
    2              0.000001   let s:current_tabnr = curtab
    2              0.000002   let s:column_width = &columns
    2   0.008135   0.000005   let s:current_tabline = b.build()
    2              0.000005   let s:current_visible_buffers = copy(b.buffers)
                              " Do not remove from s:current_visible_buffers, this breaks s:select_tab()
                              "if b._right_title <= last_buffer
                              "  call remove(s:current_visible_buffers, b._right_title, last_buffer)
                              "endif
                              "if b._left_title > 0
                              "  call remove(s:current_visible_buffers, 0, b._left_title)
                              "endif
    2              0.000001   return s:current_tabline

FUNCTION  <SNR>396_LoadFile()
    Defined: ~/Workspace/dotfiles/SpaceVim/lib/autocmd.vim:1
Called 1 time
Total time:   0.000041
 Self time:   0.000041

count  total (s)   self (s)
    1              0.000039   if getfsize(expand('<afile>')) > 2*1024*1024
                                " syntax off
                                setlocal eventignore=all
    1              0.000000   endif

FUNCTION  airline#util#has_fugitive()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/util.vim:155
Called 1382 times
Total time:   0.003384
 Self time:   0.003384

count  total (s)   self (s)
 1382              0.001308     if !exists("s:has_fugitive")
                                  let s:has_fugitive = exists('*FugitiveHead')
 1382              0.000226     endif
 1382              0.000629     return s:has_fugitive

FUNCTION  <SNR>505_start()
    Defined: ~/.cache/vimfiles/repos/github.com/Vim-Geek/wilder.nvim/autoload/wilder/main.vim:94
Called 2 times
Total time:   0.000033
 Self time:   0.000017

count  total (s)   self (s)
    2   0.000018   0.000009   if !wilder#main#in_mode() || !s:enabled
    2   0.000013   0.000006     call wilder#main#stop()
    2              0.000001     return
                              endif
                            
                              if !s:init && wilder#options#get('use_python_remote_plugin')
                                let s:init = 1
                            
                                try
                                  if !has('nvim')
                                    " set up yarp
                                    call wilder#yarp#init()
                                  endif
                            
                                  call _wilder_init({'num_workers': s:opts.num_workers})
                                catch
                                  echohl ErrorMsg
                                  echomsg 'wilder: Python initialization failed'
                                  echomsg v:exception
                                  echohl Normal
                                endtry
                              endif
                            
                              if s:opts.use_cmdlinechanged
                                if !exists('#WilderCmdlineChanged')
                                  augroup WilderCmdlineChanged
                                    autocmd!
                                    " call from a timer so statusline does not change during mappings
                                    autocmd CmdlineChanged * call timer_start(0, {_ -> s:do(1)})
                                  augroup END
                                endif
                              elseif s:timer is v:null
                                  let s:timer = timer_start(s:opts.interval, {_ -> s:do(1)}, {'repeat': -1})
                              endif
                            
                              if !exists('#WilderCmdlineLeave')
                                augroup WilderCmdlineLeave
                                  autocmd!
                                  autocmd CmdlineLeave * call wilder#main#stop()
                                  autocmd CmdwinEnter * call wilder#main#stop()
                                augroup END
                              endif
                            
                              if !exists('#WilderVimResized')
                                augroup WilderVimResized
                                  autocmd!
                                    autocmd VimResized * call timer_start(0, {_ -> s:draw_resized()})
                                augroup END
                              endif
                            
                              let s:active = 1
                              let s:hidden = 0
                            
                              if !has_key(s:opts, 'renderer')
                                let s:opts.renderer = wilder#wildmenu_renderer()
                              endif
                            
                              if !has_key(s:opts, 'pipeline')
                                let s:opts.pipeline = [ wilder#branch(   wilder#cmdline_pipeline(),   has('nvim') && has('python3')     ? wilder#python_search_pipeline()     : wilder#vim_search_pipeline(), ), ]
                              endif
                            
                              let s:session_id += 1
                            
                              call s:pre_hook()
                            
                              call s:do(0)

FUNCTION  <SNR>357_exec_separator()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/highlighter.vim:196
Called 45 times
Total time:   0.005223
 Self time:   0.001125

count  total (s)   self (s)
   45              0.000031     if pumvisible()
                                  return
   45              0.000011     endif
   45              0.000062     let group = a:from.'_to_'.a:to.a:suffix
   45   0.000827   0.000181     let l:from = airline#themes#get_highlight(a:from.a:suffix)
   45   0.000721   0.000230     let l:to = airline#themes#get_highlight(a:to.a:suffix)
   45              0.000020     if a:inverse
   17              0.000030       let colors = [ l:from[1], l:to[1], l:from[3], l:to[3] ]
   28              0.000007     else
   28              0.000047       let colors = [ l:to[1], l:from[1], l:to[3], l:from[3] ]
   45              0.000011     endif
   45              0.000061     let a:dict[group] = colors
   45   0.003291   0.000330     call airline#highlighter#exec(group, colors)

FUNCTION  startify#open_buffers()
    Defined: ~/.cache/vimfiles/repos/github.com/mhinz/vim-startify/autoload/startify.vim:404
Called 1 time
Total time:   0.135587
 Self time:   0.000031

count  total (s)   self (s)
    1              0.000001   if exists('a:1')  " used in mappings
                                let entry = b:startify.entries[a:1]
                                if !empty(s:batchmode) && entry.type == 'file'
                                  call startify#set_mark(s:batchmode, a:1)
                                else
                                  call s:open_buffer(entry)
                                endif
                                return
    1              0.000000   endif
                            
    1              0.000017   let marked = filter(copy(b:startify.entries), 'v:val.marked')
    1              0.000001   if empty(marked)  " open current entry
    1   0.135562   0.000006     call s:open_buffer(b:startify.entries[line('.')])
    1              0.000000     return
                              endif
                            
                              enew
                              setlocal nobuflisted
                            
                              " Open all marked entries.
                              for entry in sort(values(marked), 's:sort_by_tick')
                                call s:open_buffer(entry)
                              endfor
                            
                              wincmd =
                            
                              if exists('#User#StartifyAllBuffersOpened')
                                doautocmd <nomodeline> User StartifyAllBuffersOpened
                              endif

FUNCTION  airline#util#stl_disabled()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/util.vim:218
Called 15 times
Total time:   0.000338
 Self time:   0.000256

count  total (s)   self (s)
                                " setting the statusline is disabled,
                                " either globally, per window, or per buffer
                                " w:airline_disabled is deprecated!
   15   0.000310   0.000228     return get(g:, 'airline_disable_statusline', 0) || airline#util#getwinvar(a:winnr, 'airline_disable_statusline', 0) || airline#util#getwinvar(a:winnr, 'airline_disabled', 0) || airline#util#getbufvar(winbufnr(a:winnr), 'airline_disable_statusline', 0)

FUNCTION  <SNR>284_DevIconsGetArtifactFix()
    Defined: ~/.cache/vimfiles/repos/github.com/ryanoasis/vim-devicons/plugin/webdevicons.vim:554
Called 3188 times
Total time:   0.009211
 Self time:   0.009211

count  total (s)   self (s)
 3188              0.002048   if g:DevIconsAppendArtifactFix == 1
                                let artifactFix = g:DevIconsArtifactFixChar
 3188              0.000610   else
 3188              0.001499     let artifactFix = ''
 3188              0.000578   endif
                            
 3188              0.001401   return artifactFix

FUNCTION  <SNR>227_enabled()
    Defined: ~/.cache/vimfiles/repos/github.com/tpope/vim-capslock/plugin/capslock.vim:58
Called 1380 times
Total time:   0.002657
 Self time:   0.002657

count  total (s)   self (s)
 1380              0.000887   if a:mode ==# 'i'
 1380              0.001284     return get(b:, 'capslock', 0)
                              else
                                return maparg('a', a:mode) ==# 'A'
                              endif

FUNCTION  <SNR>314_Remove_Matches()
    Defined: /opt/homebrew/Cellar/neovim/0.12.6/share/nvim/runtime/plugin/matchparen.vim:203
Called 6 times
Total time:   0.000053
 Self time:   0.000053

count  total (s)   self (s)
    6              0.000011   if exists('w:paren_hl_on') && w:paren_hl_on
                                while !empty(w:matchparen_ids)
                                  silent! call remove(w:matchparen_ids, 0)->matchdelete()
                                endwhile
                                let w:paren_hl_on = 0
    6              0.000002   endif

FUNCTION  <SNR>529_parse_colour()
    Defined: ~/.cache/vimfiles/repos/github.com/RRethy/vim-hexokinase/autoload/hexokinase/v2/scraper.vim:141
Called 1 time
Total time:   0.000004
 Self time:   0.000004

count  total (s)   self (s)
    1              0.000002     let parts = split(a:line, ':')
    1              0.000001     if len(parts) < 4
    1              0.000000          return ''
                                 endif
                                " If a system allows `:` inside the filename, then we join together all
                                " parts before the final 3 (which are guaranteed to be the form
                                " lnum:col:hex). This allows the filename to remain intact. For example,
                                " Windows can prefix the filename with the drive (e.g. C:/foo/bar.txt)
                                let parts = insert(parts[-3:], join(parts[:-4], ':'))
                            
                                return { 'lnum': parts[1], 'start': split(parts[2], '-')[0], 'end': split(parts[2], '-')[1], 'hex': parts[3] }

FUNCTION  <SNR>296_AutoClose()
    Defined: ~/.cache/vimfiles/repos/github.com/Raimondi/delimitMate/plugin/delimitMate.vim:282
Called 3 times
Total time:   0.001954
 Self time:   0.001043

count  total (s)   self (s)
                              " Add matching pair and jump to the midle:
                              " inoremap <silent> <buffer> ( ()<Left>
    3              0.000002   let i = 0
   15   0.000250   0.000069   while i < len(s:get('matchpairs_list', []))
   12   0.000400   0.000097     let ld = s:get('left_delims', [])[i] == '|' ? '<bar>' : s:get('left_delims', [])[i]
   12   0.000409   0.000093     let rd = s:get('right_delims', [])[i] == '|' ? '<bar>' : s:get('right_delims', [])[i]
   12              0.000095     exec 'inoremap <expr><silent> <Plug>delimitMate' . ld. ' <SID>TriggerAbb().delimitMate#ParenDelim("' . escape(rd, '|') . '")'
   12              0.000244     exec 'silent! imap <unique> <buffer> '.ld.' <Plug>delimitMate'.ld
   12              0.000008     let i += 1
   15              0.000005   endwhile
                            
                              " Exit from inside the matching pair:
   15   0.000049   0.000017   for delim in s:get('right_delims', [])
   12              0.000010     let delim = delim == '|' ? '<bar>' : delim
   12              0.000053     exec 'inoremap <expr><silent> <Plug>delimitMate' . delim. ' <SID>TriggerAbb().delimitMate#JumpOut("\' . delim . '")'
   12              0.000119     exec 'silent! imap <unique> <buffer> ' . delim. ' <Plug>delimitMate'. delim
   15              0.000004   endfor
                            
                              " Add matching quote and jump to the midle, or exit if inside a pair of matching quotes:
                              " inoremap <silent> <buffer> " <C-R>=delimitMate#QuoteDelim("\"")<CR>
   12   0.000062   0.000016   for delim in s:get('quotes_list', [])
    9              0.000004     if delim == '|'
                                  let delim = '<Bar>'
    9              0.000002     endif
    9              0.000052     exec 'inoremap <expr><silent> <Plug>delimitMate' . delim. ' <SID>TriggerAbb()."<C-R>=delimitMate#QuoteDelim(\"\\\' . delim . '\")<CR>"'
    9              0.000088     exec 'silent! imap <unique> <buffer> ' . delim. ' <Plug>delimitMate' . delim
   12              0.000003   endfor
                            
                              " Try to fix the use of apostrophes (kept for backward compatibility):
                              " inoremap <silent> <buffer> n't n't
    3   0.000045   0.000012   for map in s:get('apostrophes_list', [])
                                exec "inoremap <silent> " . map . " " . map
                                exec 'silent! imap <unique> <buffer> ' . map . ' <Plug>delimitMate' . map
    3              0.000001   endfor

FUNCTION  <SNR>500_is_file_exist()
    Defined: ~/.SpaceVim/bundle/neomru.vim/autoload/neomru.vim:414
Called 3 times
Total time:   0.000094
 Self time:   0.000094

count  total (s)   self (s)
    3              0.000078   let ignore = !empty(g:neomru#file_mru_ignore_pattern) && a:path =~ g:neomru#file_mru_ignore_pattern
    3              0.000014   return !ignore && (getftype(a:path) ==# 'file' || getftype(a:path) ==# 'link' || a:path =~ '^\h\w\+:')

FUNCTION  <SNR>11_bubble_num()
    Defined: ~/.SpaceVim/autoload/SpaceVim/api/messletters.vim:14
Called 428 times
Total time:   0.003422
 Self time:   0.003422

count  total (s)   self (s)
  428              0.000233   let list = []
  428              0.000804   call add(list,['➊', '➋', '➌', '➍', '➎', '➏', '➐', '➑', '➒', '➓'])
  428              0.000492   call add(list,['➀', '➁', '➂', '➃', '➄', '➅', '➆', '➇', '➈', '➉'])
  428              0.000444   call add(list,['⓵', '⓶', '⓷', '⓸', '⓹', '⓺', '⓻', '⓼', '⓽', '⓾'])
  428              0.000179   let n = ''
  428              0.000121   try
  428              0.000485     let n = list[a:type][a:num-1]
                              catch
  428              0.000121   endtry
  428              0.000166   return  n

FUNCTION  <SNR>500_fnamemodify()
    Defined: ~/.SpaceVim/bundle/neomru.vim/autoload/neomru.vim:22
Called 6 times
Total time:   0.000058
 Self time:   0.000048

count  total (s)   self (s)
    6   0.000056   0.000047   return s:substitute_path_separator(fnamemodify(a:fname, a:mods))

FUNCTION  <SNR>296_set()
    Defined: ~/.cache/vimfiles/repos/github.com/Raimondi/delimitMate/plugin/delimitMate.vim:153
Called 69 times
Total time:   0.000676
 Self time:   0.000227

count  total (s)   self (s)
   69   0.000667   0.000218   return call('delimitMate#Set', a:000)

FUNCTION  airline#extensions#csv#apply()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/csv.vim:24
Called 3 times
Total time:   0.000009
 Self time:   0.000009

count  total (s)   self (s)
    3              0.000002   if &ft ==# "csv"
                                call airline#extensions#prepend_to_section('gutter', g:airline_left_alt_sep.' %{airline#extensions#csv#get_column()}')
    3              0.000001   endif

FUNCTION  <SNR>365_check_user_options()
    Defined: ~/.cache/vimfiles/repos/github.com/mhinz/vim-startify/autoload/startify.vim:955
Called 1 time
Total time:   0.000028
 Self time:   0.000028

count  total (s)   self (s)
    1              0.000002   let session = a:path . s:sep .'Session.vim'
                            
    1              0.000015   if get(g:, 'startify_session_autoload') && filereadable(glob(session))
                                execute 'silent bwipeout' a:path
                                call startify#session_delete_buffers()
                                execute 'source' session
                                return
    1              0.000000   endif
                            
    1              0.000002   if get(g:, 'startify_change_to_vcs_root') && s:cd_to_vcs_root(a:path)
                                return
    1              0.000000   endif
                            
    1              0.000001   if get(g:, 'startify_change_to_dir', 1)
                                if isdirectory(a:path)
                                  execute s:cd_cmd() a:path
                                else
                                  let dir = fnamemodify(a:path, ':h')
                                  if isdirectory(dir)
                                    execute s:cd_cmd() dir
                                  else
                                    " Do nothing. E.g. a:path == `scp://foo/bar`
                                  endif
                                endif
    1              0.000000   endif

FUNCTION  FugitiveActualDir()
    Defined: ~/.cache/vimfiles/repos/github.com/tpope/vim-fugitive/plugin/fugitive.vim:273
Called 1380 times
Total time:   0.039545
 Self time:   0.011630

count  total (s)   self (s)
 1380   0.032028   0.004113   let dir = call('FugitiveGitDir', a:000)
 1380              0.000715   if empty(dir)
                                return ''
 1380              0.000224   endif
 1380              0.001775   if !has_key(s:resolved_git_dirs, dir)
                                let s:resolved_git_dirs[dir] = s:ResolveGitDir(dir)
 1380              0.000231   endif
 1380              0.002245   return empty(s:resolved_git_dirs[dir]) ? dir : s:resolved_git_dirs[dir]

FUNCTION  <SNR>129_source_events()
    Defined: ~/.SpaceVim/bundle/dein.vim/autoload/dein/autoload.vim:141
Called 6 times
Total time:   0.073749
 Self time:   0.021081

count  total (s)   self (s)
    6              0.000005   if empty(a:plugins)
    5              0.000002     return
    1              0.000000   endif
                            
    1              0.000098   let prev_autocmd = execute('autocmd ' . a:event)
                            
    1   0.020881   0.000025   call dein#autoload#_source(a:plugins)
                            
    1              0.000076   let new_autocmd = execute('autocmd ' . a:event)
                            
    1              0.000001   if a:event ==# 'InsertCharPre'
                                " Queue this key again
                                call feedkeys(v:char)
                                let v:char = ''
    1              0.000000   else
    1              0.000001     if exists('#BufReadCmd') && a:event ==# 'BufNew'
                                  " For BufReadCmd plugins
                                  silent doautocmd <nomodeline> BufReadCmd
    1              0.000000     endif
    1              0.000003     if exists('#' . a:event) && prev_autocmd !=# new_autocmd
    1              0.000723       execute 'doautocmd <nomodeline>' a:event
                                elseif exists('#User#' . a:event)
                                  execute 'doautocmd <nomodeline> User' a:event
    1              0.000000     endif
    1              0.000000   endif

FUNCTION  <SNR>236_cd()
    Defined: ~/.cache/vimfiles/repos/github.com/airblade/vim-rooter/plugin/rooter.vim:270
Called 4 times
Total time:   0.000082
 Self time:   0.000082

count  total (s)   self (s)
    4              0.000081   if a:dir == getcwd() | return | endif
                              execute g:rooter_cd_cmd fnameescape(a:dir)
                              if !g:rooter_silent_chdir | redraw | echo 'cwd: '.a:dir | endif
                              if exists('#User#RooterChDir')
                                execute 'doautocmd' s:nomodeline 'User RooterChDir'
                              endif

FUNCTION  coc#cursor#position()
    Defined: ~/.cache/vimfiles/repos/github.com/neoclide/coc.nvim_release/autoload/coc/cursor.vim:16
Called 28 times
Total time:   0.000259
 Self time:   0.000213

count  total (s)   self (s)
   28              0.000069   let line = getline('.')
   28   0.000178   0.000131   return [line('.') - 1, coc#string#character_index(line, col('.') - 1)]

FUNCTION  <SNR>303_ResolveGitDir()
    Defined: ~/.cache/vimfiles/repos/github.com/tpope/vim-fugitive/plugin/fugitive.vim:405
Called 2 times
Total time:   0.000037
 Self time:   0.000019

count  total (s)   self (s)
    2              0.000007   let type = getftype(a:git_dir)
    2   0.000021   0.000003   if type ==# 'dir' && FugitiveIsGitDir(a:git_dir)
    1              0.000000     return a:git_dir
    1              0.000001   elseif type ==# 'link' && FugitiveIsGitDir(a:git_dir)
                                return resolve(a:git_dir)
    1              0.000000   elseif type !=# ''
                                let line = get(s:ReadFile(a:git_dir, 1), 0, '')
                                let file_dir = s:Slash(FugitiveVimPath(matchstr(line, '^gitdir: \zs.*')))
                                if file_dir !~# '^/\|^\a:\|^$' && a:git_dir =~# '/\.git$' && FugitiveIsGitDir(a:git_dir[0:-5] . file_dir)
                                  return simplify(a:git_dir[0:-5] . file_dir)
                                elseif file_dir =~# '^/\|^\a:' && FugitiveIsGitDir(file_dir)
                                  return file_dir
                                endif
    1              0.000000   endif
    1              0.000000   return ''

FUNCTION  <SNR>236_root()
    Defined: ~/.cache/vimfiles/repos/github.com/airblade/vim-rooter/plugin/rooter.vim:137
Called 1 time
Total time:   0.000415
 Self time:   0.000128

count  total (s)   self (s)
    1   0.000015   0.000002   let dir = s:current()
                            
    1              0.000003   let patterns = g:rooter_ignore      ? s:remove_ignored(g:rooter_patterns, dir, s:current_file())      : g:rooter_patterns
                            
                              " breadth-first search
    2              0.000001   while 1
   16              0.000007     for pattern in patterns
   15              0.000007       if pattern[0] == '!'
                                    let [p, exclude] = [pattern[1:], 1]
   15              0.000002       else
   15              0.000010         let [p, exclude] = [pattern, 0]
   15              0.000002       endif
   15   0.000301   0.000028       if s:match(dir, p)
    1              0.000000         if exclude
                                      break
    1              0.000000         else
    1              0.000000           return dir
                                    endif
   14              0.000002       endif
   15              0.000028     endfor
                            
    1   0.000004   0.000003     let [current, dir] = [dir, s:parent(dir)]
    1              0.000001     if current == dir | break | endif
    1              0.000001   endwhile
                            
                              return ''

FUNCTION  matchup#loader#bufwinenter()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup/loader.vim:82
Called 4 times
Total time:   0.001424
 Self time:   0.000027

count  total (s)   self (s)
    4              0.000007   if get(b:, 'matchup_delim_enabled', 0)
    2              0.000001     return
    2              0.000001   endif
    2   0.001412   0.000016   call matchup#loader#init_buffer()

FUNCTION  <SNR>500_expand()
    Defined: ~/.SpaceVim/bundle/neomru.vim/autoload/neomru.vim:19
Called 3 times
Total time:   0.000125
 Self time:   0.000118

count  total (s)   self (s)
    3   0.000124   0.000117   return s:substitute_path_separator(expand(a:path))

FUNCTION  airline#util#doautocmd()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/util.vim:200
Called 2 times
Total time:   0.000091
 Self time:   0.000021

count  total (s)   self (s)
    2              0.000004     if !exists('#airline') && a:event !=? 'AirlineToggledOff'
                                  " airline disabled
                                  return
    2              0.000000     endif
    2              0.000001     try
    2   0.000081   0.000011       exe printf("silent doautocmd %s User %s", s:nomodeline, a:event)
                                catch /^Vim\%((\a\+)\)\=:E48:/
                                  " Catch: Sandbox mode
                                  " no-op
    2              0.000001     endtry

FUNCTION  <SNR>296_setup()
    Defined: ~/.cache/vimfiles/repos/github.com/Raimondi/delimitMate/plugin/delimitMate.vim:219
Called 3 times
Total time:   0.005841
 Self time:   0.000079

count  total (s)   self (s)
    3              0.000003   let swap = a:0 && a:1 == 2
    3              0.000002   let enable = a:0 && a:1
    3              0.000002   let disable = a:0 && !a:1
                              " First, remove all magic, if needed:
    3              0.000003   if get(b:, 'delimitMate_enabled', 0)
    1   0.000375   0.000003     call s:Unmap()
                                " Switch
    1              0.000000     if swap
                                  echo "delimitMate is disabled."
                                  return
    1              0.000000     endif
    3              0.000001   endif
    3              0.000001   if disable
                                " Just disable the mappings.
                                return
    3              0.000001   endif
    3              0.000001   if !a:0
                                " Check if this file type is excluded:
    3              0.000008     if exists("g:delimitMate_excluded_ft") && index(split(g:delimitMate_excluded_ft, ','), &filetype, 0, 1) >= 0
                                  " Finish here:
                                  return 1
    3              0.000001     endif
                                " Check if user tried to disable using b:loaded_delimitMate
    3              0.000003     if exists("b:loaded_delimitMate")
                                  return 1
    3              0.000001     endif
    3              0.000001   endif
                              " Initialize settings:
    3   0.002312   0.000009   if ! s:init()
                                " Something went wrong.
                                return
    3              0.000001   endif
    3              0.000005   if enable || swap || !get(g:, 'delimitMate_offByDefault', 0)
                                " Now, add magic:
    3   0.003094   0.000007     call s:Map()
    3              0.000001     if a:0
                                  echo "delimitMate is enabled."
    3              0.000001     endif
    3              0.000001   endif

FUNCTION  coc#util#editor_infos()
    Defined: ~/.cache/vimfiles/repos/github.com/neoclide/coc.nvim_release/autoload/coc/util.vim:461
Called 14 times
Total time:   0.001955
 Self time:   0.000712

count  total (s)   self (s)
   14              0.000012   let result = []
   60              0.000141   for info in getwininfo()
   46   0.000453   0.000144     if !coc#window#is_float(info['winid'])
   28              0.000019       let bufnr = info['bufnr']
   28              0.000040       let buftype = getbufvar(bufnr, '&buftype')
   28              0.000022       if buftype !=# '' && buftype !=# 'acwrite'
   14              0.000007         continue
   14              0.000003       endif
   14   0.001063   0.000129       call add(result, { 'winid': info['winid'], 'bufnr': bufnr, 'tabid': coc#compat#tabnr_id(info['tabnr']), 'fullpath': coc#util#get_fullpath(bufnr), })
   32              0.000007     endif
   46              0.000023   endfor
   14              0.000006   return result

FUNCTION  <SNR>532_parse_args()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup/pos.vim:124
Called 1638 times
Total time:   0.015500
 Self time:   0.009477

count  total (s)   self (s)
                              "
                              " The arguments should be in one of the following forms (when unpacked):
                              "
                              "   [lnum, cnum]
                              "   [bufnum, lnum, cnum, ...]
                              "   {'lnum' : lnum, 'cnum' : cnum}
                              "
                            
 1638              0.001032   if len(a:args) > 1
  782              0.000951     return s:parse_args([a:args])
  856              0.000510   elseif len(a:args) == 1
  856              0.001013     if type(a:args[0]) == type({})
   37              0.000050       return [get(a:args[0], 'lnum'), get(a:args[0], 'cnum')]
  819              0.000180     else
  819              0.000496       if len(a:args[0]) == 2
                                    return a:args[0]
  819              0.000155       else
  819              0.000655         return a:args[0][1:]
                                  endif
                                endif
                              else
                                return a:args
                              endif

FUNCTION  FugitiveIsGitDir()
    Defined: ~/.cache/vimfiles/repos/github.com/tpope/vim-fugitive/plugin/fugitive.vim:317
Called 2 times
Total time:   0.000036
 Self time:   0.000036

count  total (s)   self (s)
    2              0.000002   if !a:0 || type(a:1) !=# type('')
                                return !empty(call('FugitiveGitDir', a:000))
    2              0.000000   endif
    2              0.000005   let path = substitute(a:1, '[\/]$', '', '') . '/'
    2              0.000026   return len(path) && getfsize(path.'HEAD') > 10 && ( isdirectory(path.'objects') && isdirectory(path.'refs') || getftype(path.'commondir') ==# 'file')

FUNCTION  <SNR>521_pumvisible()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup/matchparen.vim:510
Called 393 times
Total time:   0.264234
 Self time:   0.264234

count  total (s)   self (s)
  393              0.264016     return pumvisible() || luaeval('(function() local ok, cmp = pcall(require, "cmp") if ok and type(cmp.visible) == "function" then return cmp.visible() else return false end end)()')

FUNCTION  SpaceVim#plugins#history#savepos()
    Defined: ~/.SpaceVim/autoload/SpaceVim/plugins/history.vim:38
Called 1 time
Total time:   0.000008
 Self time:   0.000004

count  total (s)   self (s)
    1   0.000007   0.000003   if empty(s:BUF.bufname()) || &buftype == 'nofile'
    1              0.000000     return
                              endif
                              call s:LOG.debug('save pos for:' . s:BUF.bufname())
                              let [_, l, c, _] = getpos('.')
                              call s:LOG.debug(printf('line %d, col %d', l, c))
                              if l != 0 && c != 0 && filereadable(s:BUF.bufname())
                                let s:filepos[expand('%:p')] = [l, c]
                              endif

FUNCTION  matchup#matchparen#init_module()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup/matchparen.vim:12
Called 1 time
Total time:   0.000062
 Self time:   0.000028

count  total (s)   self (s)
    1              0.000001   if !g:matchup_matchparen_enabled | return | endif
                            
    1   0.000038   0.000003   call matchup#matchparen#enable()
                            
    1              0.000022   nnoremap <silent> <plug>(matchup-hi-surround) :<c-u>call matchup#matchparen#highlight_surrounding()<cr>

FUNCTION  <SNR>387_get_separator_change_with_end()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/tabline/builder.vim:76
Called 4 times
Total time:   0.000079
 Self time:   0.000037

count  total (s)   self (s)
    4              0.000002   let sep_change = 0
    4              0.000003   if !empty(a:new_end_group) " Separator between title and the end
    2   0.000051   0.000009     let sep_change += airline#builder#should_change_group(a:new_group, a:new_end_group) ? a:sep_size : a:alt_sep_size
    4              0.000001   endif
    4              0.000002   if !empty(a:old_group) " Separator between the title and the one adjacent
                                let sep_change += airline#builder#should_change_group(a:new_group, a:old_group) ? a:sep_size : a:alt_sep_size
                                if !empty(a:old_end_group) " Remove mis-predicted separator
                                  let sep_change -= airline#builder#should_change_group(a:old_group, a:old_end_group) ? a:sep_size : a:alt_sep_size
                                endif
    4              0.000001   endif
    4              0.000002   return sep_change

FUNCTION  matchup#util#in_syntax()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup/util.vim:39
Called 183 times
Total time:   0.001490
 Self time:   0.001490

count  total (s)   self (s)
                              " usage: matchup#util#in_syntax(name, [line, col])
  183              0.000289   let l:pos = a:0 > 0 ? [a:1, a:2] : [line('.'), col('.')]
                            
                              " check syntax at position (same as matchit's s: method)
  183              0.000706   let l:syn = synIDattr(synID(l:pos[0], l:pos[1], 1), 'name')
  183              0.000355   return l:syn =~? a:name

FUNCTION  coc#window#is_float()
    Defined: ~/.cache/vimfiles/repos/github.com/neoclide/coc.nvim_release/autoload/coc/window.vim:73
Called 50 times
Total time:   0.000354
 Self time:   0.000354

count  total (s)   self (s)
   50              0.000035   if s:is_vim
                                return index(popup_list(), a:winid) != -1
   50              0.000014   else
   50              0.000056     if nvim_win_is_valid(a:winid)
   50              0.000111       let config = nvim_win_get_config(a:winid)
   50              0.000065       return !empty(get(config, 'relative', ''))
                                endif
                              endif
                              return 0

FUNCTION  airline#extensions#tabline#new_builder()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/tabline.vim:237
Called 2 times
Total time:   0.000072
 Self time:   0.000034

count  total (s)   self (s)
    2              0.000011     let builder_context = { 'active'        : 1, 'tabline'       : 1, 'right_sep'     : get(g:, 'airline#extensions#tabline#right_sep'    , g:airline_right_sep), 'right_alt_sep' : get(g:, 'airline#extensions#tabline#right_alt_sep', g:airline_right_alt_sep), }
    2              0.000002     if get(g:, 'airline_powerline_fonts', 0)
    2              0.000004       let builder_context.left_sep     = get(g:, 'airline#extensions#tabline#left_sep'     , g:airline_left_sep)
    2              0.000004       let builder_context.left_alt_sep = get(g:, 'airline#extensions#tabline#left_alt_sep' , g:airline_left_alt_sep)
                                else
                                  let builder_context.left_sep     = get(g:, 'airline#extensions#tabline#left_sep'     , ' ')
                                  let builder_context.left_alt_sep = get(g:, 'airline#extensions#tabline#left_alt_sep' , '|')
    2              0.000000     endif
                            
    2   0.000045   0.000008     return airline#extensions#tabline#builder#new(builder_context)

FUNCTION  <SNR>534_add_methods()
    Defined: ~/.cache/vimfiles/repos/github.com/tpope/vim-fugitive/autoload/fugitive.vim:452
Called 4 times
Total time:   0.000749
 Self time:   0.000328

count  total (s)   self (s)
   18              0.000015   for name in a:method_names
   14   0.000486   0.000065     let s:{a:namespace}_prototype[name] = s:function('s:'.a:namespace.'_'.name)
   18              0.000238   endfor

FUNCTION  <SNR>296_get()
    Defined: ~/.cache/vimfiles/repos/github.com/Raimondi/delimitMate/plugin/delimitMate.vim:148
Called 115 times
Total time:   0.001458
 Self time:   0.000456

count  total (s)   self (s)
  115   0.001328   0.000326   let bufoptions = delimitMate#Get()
  115              0.000111   return get(bufoptions, a:name, a:default)

FUNCTION  <SNR>529_on_stderr()
    Defined: ~/.cache/vimfiles/repos/github.com/RRethy/vim-hexokinase/autoload/hexokinase/v2/scraper.vim:123
Called 1 time
Total time:   0.000003
 Self time:   0.000003

count  total (s)   self (s)
    1              0.000001     if get(g:, 'Hexokinase_logging', 0)
                                    echohl Error | echom string(a:data) | echohl None
    1              0.000000     endif

FUNCTION  <SNR>520_init_delim_lists_fast()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup/loader.vim:506
Called 4 times
Total time:   0.000430
 Self time:   0.000430

count  total (s)   self (s)
    4              0.000009   let l:lists = { 'delim_tex': { 'regex': [], 'regex_capture': [] } }
                            
    4              0.000018   let l:sets = split(a:mps, ',')
    4              0.000003   let l:seen = {}
                            
   16              0.000012   for l:s in l:sets
   20              0.000031     if l:s =~# '^\s*$' | continue | endif
                            
   12              0.000012     if l:s ==# '[:]' || l:s ==# '\[:\]'
    4              0.000002       let l:s = '\[:]'
   12              0.000003     endif
                            
   20              0.000019     if has_key(l:seen, l:s) | continue | endif
   12              0.000012     let l:seen[l:s] = 1
                            
   12              0.000024     let l:words = split(l:s, ':')
   20              0.000014     if len(l:words) < 2 | continue | endif
                            
   12              0.000043     call add(l:lists.delim_tex.regex, { 'open'     : l:words[0], 'close'    : l:words[-1], 'mid'      : '', 'mid_list' : [], 'augments' : {},})
   12              0.000067     call add(l:lists.delim_tex.regex_capture, { 'open'     : l:words[0], 'close'    : l:words[-1], 'mid'      : '', 'mid_list' : [], 'need_grp' : {}, 'grp_renu' : {}, 'aug_comp' : {}, 'has_zs'   : 0, 'extra_list' : [{}, {}], 'extra_info' : { 'has_zs': 0, },})
   16              0.000008   endfor
                            
                              " TODO if this is empty!
                            
                              " generate combined lists
    4              0.000007   let l:lists.delim_all = {}
    4              0.000003   let l:lists.all = {}
   12              0.000009   for l:k in ['regex', 'regex_capture']
    8              0.000013     let l:lists.delim_all[l:k] = l:lists.delim_tex[l:k]
    8              0.000010     let l:lists.all[l:k] = l:lists.delim_all[l:k]
   12              0.000004   endfor
                            
    4              0.000002   return l:lists

FUNCTION  hexokinase#utils#tmpname()
    Defined: ~/.cache/vimfiles/repos/github.com/RRethy/vim-hexokinase/autoload/hexokinase/utils.vim:80
Called 2 times
Total time:   0.000040
 Self time:   0.000040

count  total (s)   self (s)
    2              0.000001     let l:clear_tempdir = 0
                            
    2              0.000004     if exists('$TMPDIR') && empty($TMPDIR)
                                    let l:clear_tempdir = 1
                                    let $TMPDIR = '/tmp'
    2              0.000000     endif
                            
    2              0.000000     try
    2              0.000025         let l:name = tempname()
    2              0.000001     finally
    2              0.000001         if l:clear_tempdir
                                        let $TMPDIR = ''
    2              0.000000         endif
    2              0.000000     endtry
                            
    2              0.000001     return l:name

FUNCTION  <SNR>535_on_exit_clean()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/async.vim:87
Called 1 time
Total time:   0.000051
 Self time:   0.000014

count  total (s)   self (s)
    1              0.000002   let buf=self.buf
    1   0.000044   0.000007   call s:set_clean_variables(self.file, self.vcs, !empty(buf))
    1              0.000002   if has_key(get(s:clean_jobs, self.vcs, {}), self.file)
    1              0.000002     call remove(s:clean_jobs[self.vcs], self.file)
    1              0.000000   endif

FUNCTION  <SNR>365_open_buffer()
    Defined: ~/.cache/vimfiles/repos/github.com/mhinz/vim-startify/autoload/startify.vim:527
Called 1 time
Total time:   0.135557
 Self time:   0.013617

count  total (s)   self (s)
    1              0.000001   if a:entry.type == 'special'
                                execute a:entry.cmd
    1              0.000001   elseif a:entry.type == 'session'
                                execute a:entry.cmd a:entry.path
    1              0.000001   elseif a:entry.type == 'file'
    1              0.000002     if line2byte('$') == -1
                                  execute 'edit' a:entry.path
    1              0.000000     else
    1              0.000001       if a:entry.cmd == 'tabnew'
                                    wincmd =
    1              0.000000       endif
    1   0.135508   0.013597       execute a:entry.cmd a:entry.path
    1              0.000000     endif
    1   0.000034   0.000005     call s:check_user_options(a:entry.path)
    1              0.000000   endif
    1              0.000005   if exists('#User#StartifyBufferOpened')
                                doautocmd <nomodeline> User StartifyBufferOpened
    1              0.000000   endif

FUNCTION  airline#extensions#tabline#add_label()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/tabline.vim:30
Called 2 times
Total time:   0.000020
 Self time:   0.000010

count  total (s)   self (s)
    2              0.000002   if get(g:, 'airline#extensions#tabline#show_tab_type', 1)
    2   0.000017   0.000007     call a:dict.add_section_spaced('airline_tablabel'. (a:right ? '_right' : ''), get(g:, 'airline#extensions#tabline#'.a:type.'_label', a:type))
    2              0.000000   endif

FUNCTION  <SNR>357_hl_group_exists()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/highlighter.vim:99
Called 71 times
Total time:   0.000307
 Self time:   0.000307

count  total (s)   self (s)
   71              0.000064     if !hlexists(a:group)
                                  return 0
   71              0.000139     elseif empty(synIDattr(synIDtrans(hlID(a:group)), 'fg'))
                                  return 0
   71              0.000013     endif
   71              0.000021     return 1

FUNCTION  <SNR>360_get_separator()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/builder.vim:155
Called 28 times
Total time:   0.005147
 Self time:   0.000296

count  total (s)   self (s)
   28   0.001043   0.000134   if airline#builder#should_change_group(a:prev_group, a:group)
   27   0.004094   0.000151     return s:get_transitioned_separator(a:self, a:prev_group, a:group, a:side)
    1              0.000000   else
    1              0.000001     return a:side ? a:self._context.left_alt_sep : a:self._context.right_alt_sep
                              endif

FUNCTION  airline#extensions#fugitiveline#bufname()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/fugitiveline.vim:13
Called 1380 times
Total time:   0.069755
 Self time:   0.069755

count  total (s)   self (s)
 1380              0.001469   if !exists('b:fugitive_name')
    1              0.000001     let b:fugitive_name = ''
    1              0.000000     try
    1              0.000002       if bufname('%') =~? '^fugitive:' && exists('*FugitiveReal')
                                    let b:fugitive_name = FugitiveReal(bufname('%'))
    1              0.000000       endif
                                catch
    1              0.000000     endtry
 1380              0.000231   endif
                            
 1380              0.001925   let fmod = (exists("+autochdir") && &autochdir) ? ':p' : ':.'
 1380              0.000588   let result=''
 1380              0.000905   if empty(b:fugitive_name)
 1380              0.001301     if empty(bufname('%'))
                                  return &buftype ==# 'nofile' ? '[Scratch]' : '[No Name]'
 1380              0.000254     endif
 1380              0.056295     return s:has_percent_eval ? '%f' : fnamemodify(bufname('%'), fmod)
                              else
                                return s:has_percent_eval ? '%f [git]' : (fnamemodify(b:fugitive_name, fmod). " [git]")
                              endif

FUNCTION  <SNR>342_config_fugitive_branch()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/branch.vim:99
Called 1380 times
Total time:   0.147090
 Self time:   0.009348

count  total (s)   self (s)
 1380   0.143680   0.005938   let s:vcs_config['git'].branch =  FugitiveHead(s:sha1size)
 1380              0.001759   if s:vcs_config['git'].branch is# 'master' && airline#util#winwidth() < 81
                                " Shorten default a bit
                                let s:vcs_config['git'].branch='mas'
 1380              0.000213   endif

FUNCTION  FugitiveGitDir()
    Defined: ~/.cache/vimfiles/repos/github.com/tpope/vim-fugitive/plugin/fugitive.vim:18
Called 2760 times
Total time:   0.054364
 Self time:   0.053151

count  total (s)   self (s)
 2760              0.001492   if v:version < 704
                                return ''
 2760              0.004849   elseif !a:0 || type(a:1) == type(0) && a:1 < 0 || a:1 is# get(v:, 'true', -1)
 1380              0.001264     if exists('g:fugitive_event')
                                  return g:fugitive_event
 1380              0.000273     endif
 1380              0.001571     let dir = get(b:, 'git_dir', '')
 1380              0.002705     if empty(dir) && (empty(bufname('')) && &filetype !=# 'netrw' || &buftype =~# '^\%(nofile\|acwrite\|quickfix\|terminal\|prompt\)$')
                                  return FugitiveExtractGitDir(getcwd())
 1380              0.007052     elseif (!exists('b:git_dir') || b:git_dir =~# s:bad_git_dir) && &buftype =~# '^\%(nowrite\)\=$'
    1   0.000288   0.000005       let b:git_dir = FugitiveExtractGitDir(bufnr(''))
    1              0.000000       return b:git_dir
 1379              0.000236     endif
 1379              0.004327     return dir =~# s:bad_git_dir ? '' : dir
 1380              0.001282   elseif type(a:1) == type(0) && a:1 isnot# 0
                                if a:1 == bufnr('') && (!exists('b:git_dir') || b:git_dir =~# s:bad_git_dir) && &buftype =~# '^\%(nowrite\)\=$'
                                  let b:git_dir = FugitiveExtractGitDir(a:1)
                                endif
                                let dir = getbufvar(a:1, 'git_dir')
                                return dir =~# s:bad_git_dir ? '' : dir
 1380              0.001038   elseif type(a:1) == type('')
 1380   0.007724   0.006794     return substitute(s:Slash(a:1), '/$', '', '')
                              elseif type(a:1) == type({})
                                return get(a:1, 'fugitive_dir', get(a:1, 'git_dir', ''))
                              else
                                return ''
                              endif

FUNCTION  <SNR>342_init_buffer()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/branch.vim:51
Called 1 time
Total time:   0.000010
 Self time:   0.000010

count  total (s)   self (s)
    1              0.000001   let b:buffer_vcs_config = {}
    3              0.000002   for vcs in keys(s:vcs_config)
    2              0.000004     let b:buffer_vcs_config[vcs] = {     'branch': '',     'untracked': '',     'dirty': 0,   }
    3              0.000001   endfor
    1              0.000001   unlet! b:airline_head

FUNCTION  airline#extensions#tabline#get()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/tabline.vim:169
Called 427 times
Total time:   0.076123
 Self time:   0.011074

count  total (s)   self (s)
  427              0.001083     let show_buffers = get(g:, 'airline#extensions#tabline#show_buffers', 1)
  427              0.000513     let show_tabs = get(g:, 'airline#extensions#tabline#show_tabs', 1)
                            
  427              0.000447     let curtabcnt = tabpagenr('$')
  427              0.000468     if curtabcnt != s:current_tabcnt
                                  let s:current_tabcnt = curtabcnt
                                  call airline#extensions#tabline#tabs#invalidate()
                                  call airline#extensions#tabline#buffers#invalidate()
                                  call airline#extensions#tabline#ctrlspace#invalidate()
                                  call airline#extensions#tabline#tabws#invalidate()
  427              0.000101     endif
                            
  427              0.000865     if !exists('#airline#BufAdd#*')
                                  autocmd airline BufAdd * call <sid>update_tabline(0)
  427              0.000073     endif
  427              0.000500     if !exists('#airline#SessionLoadPost')
                                  autocmd airline SessionLoadPost * call <sid>update_tabline(1)
  427              0.000067     endif
  427              0.000160     if s:ctrlspace
                                  return airline#extensions#tabline#ctrlspace#get()
  427              0.000196     elseif s:tabws
                                  return airline#extensions#tabline#tabws#get()
  427              0.000374     elseif show_buffers && curtabcnt == 1 || !show_tabs
  427   0.068146   0.003097       return airline#extensions#tabline#buffers#get()
                                else
                                  return airline#extensions#tabline#tabs#get()
                                endif

FUNCTION  wilder#main#in_mode()
    Defined: ~/.cache/vimfiles/repos/github.com/Vim-Geek/wilder.nvim/autoload/wilder/main.vim:53
Called 4 times
Total time:   0.000047
 Self time:   0.000047

count  total (s)   self (s)
    4              0.000043   return mode(1) ==# 'c' && index(s:opts.modes, getcmdtype()) >= 0

FUNCTION  airline#async#nvim_vcs_untracked()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/async.vim:336
Called 2 times
Total time:   0.000660
 Self time:   0.000651

count  total (s)   self (s)
    2              0.000005   let cmd = a:cfg.cmd . shellescape(a:file)
    2              0.000001   let id = -1
    2   0.000025   0.000016   let config = { 'buf': '', 'vcs': a:vcs, 'cfg': a:cfg, 'file': a:file, 'cwd': s:valid_dir(fnamemodify(a:file, ':p:h')) }
    2              0.000002   if has("nvim")
    2              0.000018     call extend(config, { 'on_stdout': function('s:nvim_output_handler'), 'on_exit': function('s:nvim_untracked_job_handler')})
    2              0.000002     if has_key(s:untracked_jobs, config.file)
                                  " still running
    1              0.000000       return
    1              0.000000     endif
    1              0.000000     try
    1              0.000596     let id = jobstart(cmd, config)
                                catch
                                  " catch-all, jobstart() failed, fall back to system()
                                  let id=-1
    1              0.000001     endtry
    1              0.000001     let s:untracked_jobs[a:file] = id
    1              0.000000   endif
                              " vim without job feature or nvim jobstart failed
    1              0.000000   if id < 1
                                let output=system(cmd)
                                call s:untracked_output(config, output)
                                call airline#extensions#branch#update_untracked_config(a:file, a:vcs)
    1              0.000000   endif

FUNCTION  airline#extensions#term#inactive_apply()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/term.vim:39
Called 5 times
Total time:   0.000066
 Self time:   0.000066

count  total (s)   self (s)
    5              0.000010   if getbufvar(a:2.bufnr, '&buftype') ==? 'terminal'
                                let sections = s:GetAirlineSection()
                                let spc = g:airline_symbols.space
                                call a:1.add_section_spaced('airline_a', sections[0])
                                call a:1.add_section_spaced('airline_b', s:neoterm_id(a:2.bufnr))
                                call a:1.add_section('airline_term', spc.s:termname(a:2.bufnr))
                                call a:1.split()
                                call a:1.add_section('airline_y', '')
                                call a:1.add_section_spaced('airline_z', sections[1])
                                return 1
    5              0.000001   endif

FUNCTION  <SNR>363_skip_current_buf()
    Defined: ~/.SpaceVim/bundle/bookmarks.vim/autoload/bookmarks.vim:13
Called 1 time
Total time:   0.000005
 Self time:   0.000003

count  total (s)   self (s)
    1   0.000004   0.000002   if empty(s:BUF.bufname())
    1              0.000000     return v:true
                              elseif !empty(&buftype)
                                return v:true
                              endif

FUNCTION  <SNR>181_SynSet()
    Defined: /opt/homebrew/Cellar/neovim/0.12.6/share/nvim/runtime/syntax/synload.vim:27
Called 2 times
Total time:   0.005719
 Self time:   0.005620

count  total (s)   self (s)
                              " clear syntax for :set syntax=OFF  and any syntax name that doesn't exist
    2              0.000006   syn clear
    2              0.000005   if exists("b:current_syntax")
                                unlet b:current_syntax
    2              0.000001   endif
                            
    2              0.000008   0verbose let s = expand("<amatch>")
    2              0.000002   if s == "ON"
                                " :set syntax=ON
                                if &filetype == ""
                                  echohl ErrorMsg
                                  echo "filetype unknown"
                                  echohl None
                                endif
                                let s = &filetype
    2              0.000001   elseif s == "OFF"
                                let s = ""
    2              0.000000   endif
                            
    2              0.000001   if s != ""
                                " Load the syntax file(s).  When there are several, separated by dots,
                                " load each in sequence.  Skip empty entries.
    2              0.000005     for name in split(s, '\.')
    1              0.000001       if !empty(name)
                                    " XXX: "[.]" in the first pattern makes it a wildcard on Windows
    1   0.005656   0.005557         exe $'runtime! syntax/{name}[.]{{vim,lua}} syntax/{name}/*.{{vim,lua}}'
    1              0.000002       endif
    2              0.000002     endfor
    2              0.000001   endif

FUNCTION  airline#extensions#virtualenv#apply()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/virtualenv.vim:13
Called 3 times
Total time:   0.000032
 Self time:   0.000032

count  total (s)   self (s)
    3              0.000011   if match(get(g:, 'airline#extensions#virtualenv#ft', ['python']), &filetype) > -1
                                if get(g:, 'virtualenv_loaded', 0)
                                  let statusline = virtualenv#statusline()
                                else
                                  let statusline = fnamemodify($VIRTUAL_ENV, ':t')
                                endif
                                if !empty(statusline)
                                  call airline#extensions#append_to_section('x', s:spc.g:airline_right_alt_sep.s:spc.statusline)
                                endif
    3              0.000001   endif

FUNCTION  dein#util#_expand()
    Defined: ~/.SpaceVim/bundle/dein.vim/autoload/dein/util.vim:587
Called 5 times
Total time:   0.000041
 Self time:   0.000041

count  total (s)   self (s)
    5              0.000028   let path = (a:path =~# '^\~') ? fnamemodify(a:path, ':p') : (a:path =~# '^\$\h\w*') ? substitute(a:path,               '^\$\h\w*', '\=eval(submatch(0))', '') : a:path
    5              0.000010   return (s:is_windows && path =~# '\\') ? dein#util#_substitute_path(path) : path

FUNCTION  <SNR>500_substitute_path_separator()
    Defined: ~/.SpaceVim/bundle/neomru.vim/autoload/neomru.vim:16
Called 15 times
Total time:   0.000023
 Self time:   0.000023

count  total (s)   self (s)
   15              0.000020   return s:is_windows ? substitute(a:path, '\\', '/', 'g') : a:path

FUNCTION  SpaceVim#plugins#projectmanager#current_root()
    Defined: ~/.SpaceVim/autoload/SpaceVim/plugins/projectmanager.vim:49
Called 2 times
Total time:   0.001913
 Self time:   0.001913

count  total (s)   self (s)
    2              0.001912     return luaeval('require("spacevim.plugin.projectmanager").current_root()')

FUNCTION  airline#util#getwinvar()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/util.vim:118
Called 103 times
Total time:   0.000177
 Self time:   0.000177

count  total (s)   self (s)
  103              0.000160       return getwinvar(a:winnr, a:key, a:def)

FUNCTION  cursorword#matchadd()
    Defined: ~/.SpaceVim/bundle/vim-cursorword/autoload/cursorword.vim:18
Called 23 times
Total time:   0.000244
 Self time:   0.000244

count  total (s)   self (s)
   23              0.000154   let enable = get(b:, 'cursorword', get(g:, 'cursorword', 1)) && !has('vim_starting')
   23              0.000058   if !enable && !get(w:, 'cursorword_match') | return | endif
                              let i = (a:0 ? a:1 : mode() ==# 'i' || mode() ==# 'R') && col('.') > 1
                              let line = getline('.')
                              let word = matchstr(line[:(col('.')-i-1)], '\k*$') . matchstr(line[(col('.')-i-1):], '^\k*')[1:]
                              if get(w:, 'cursorword_state', []) ==# [ word, enable ] | return | endif
                              let w:cursorword_state = [ word, enable ]
                              if get(w:, 'cursorword_match')
                                silent! call matchdelete(w:cursorword_id)
                              endif
                              let w:cursorword_match = 0
                              if !enable || word ==# '' || len(word) !=# strchars(word) && word !~# s:alphabets || len(word) > 1000 | return | endif
                              let pattern = '\<' . escape(word, '~"\.^$[]*') . '\>'
                              let w:cursorword_id = matchadd('CursorWord', pattern, -100)
                              let w:cursorword_match = 1

FUNCTION  242()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/tabline/builder.vim:18
Called 2 times
Total time:   0.000014
 Self time:   0.000012

count  total (s)   self (s)
    2              0.000002   let self._first_title = a:first " lowest index
    2              0.000001   let self._last_title = a:last " highest index
    2              0.000001   let self._left_title = a:current " next index to add on the left
    2              0.000001   let self._right_title = a:current + 1 " next index to add on the right
    2   0.000006   0.000004   let self._left_position = self.get_position() " left end of titles
    2              0.000001   let self._right_position = self._left_position " right end of the titles

FUNCTION  <SNR>520_init_delim_regexes_generator()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup/loader.vim:599
Called 4 times
Total time:   0.001102
 Self time:   0.000970

count  total (s)   self (s)
    4              0.000007   let l:list = b:matchup_delim_lists[a:list_name].regex_capture
                            
                              " build the full regex strings: order matters here
    4              0.000003   let l:regexes = {}
   28              0.000031   for [l:key, l:sidelist] in items(s:sidedict)
   24              0.000018     let l:relist = []
                            
   96              0.000040     for l:set in l:list
  192              0.000085       for l:side in l:sidelist
  120              0.000106         if strlen(l:set[l:side])
   84              0.000094           call add(l:relist, l:set[l:side])
  120              0.000027         endif
  192              0.000055       endfor
   96              0.000036     endfor
                            
   24   0.000284   0.000152     let l:regexes[l:key] = matchup#loader#remove_capture_groups( '\%(' . join(l:relist, '\|') . '\)')
   28              0.000054   endfor
                            
    4              0.000002   return l:regexes

FUNCTION  airline#update_statusline_inactive()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline.vim:179
Called 3 times
Total time:   0.007521
 Self time:   0.000236

count  total (s)   self (s)
    3   0.000107   0.000042   if airline#util#stl_disabled(winnr())
                                return
    3              0.000001   endif
    8              0.000007   for nr in a:range
    5   0.000113   0.000020     if airline#util#stl_disabled(nr)
                                  continue
    5              0.000002     endif
    5              0.000009     call setwinvar(nr, 'airline_active', 0)
    5              0.000015     let context = { 'winnr': nr, 'active': 0, 'bufnr': winbufnr(nr) }
    5              0.000008     if get(g:, 'airline_inactive_alt_sep', 0)
                                  call extend(context, { 'left_sep': g:airline_left_alt_sep, 'right_sep': g:airline_right_alt_sep }, 'keep')
    5              0.000001     endif
    5              0.000002     try
    5   0.007165   0.000039       call s:invoke_funcrefs(context, g:airline_inactive_funcrefs)
                                catch /^Vim\%((\a\+)\)\=:E48:/
                                  " Catch: Sandbox mode
                                  " no-op
    5              0.000002     endtry
    8              0.000033   endfor

FUNCTION  <SNR>518_misc_init_module()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup.vim:381
Called 1 time
Total time:   0.000032
 Self time:   0.000015

count  total (s)   self (s)
    1   0.000003   0.000002   call matchup#perf#tic('loading_module')
    1              0.000007   command! MatchupReload          call matchup#misc#reload()
    1              0.000005   nnoremap <plug>(matchup-reload) :<c-u>MatchupReload<cr>
    1   0.000018   0.000002   call matchup#perf#toc('loading_module', 'misc')

FUNCTION  airline#extensions#tabline#group_of_bufnr()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/tabline.vim:255
Called 6 times
Total time:   0.000051
 Self time:   0.000051

count  total (s)   self (s)
    6              0.000004     let cur = bufnr('%')
    6              0.000003     if cur == a:bufnr
    3              0.000007       if g:airline_detect_modified && getbufvar(a:bufnr, '&modified')
                                    let group = 'airline_tabmod'
    3              0.000001       else
    3              0.000001         let group = 'airline_tabsel'
    3              0.000001       endif
    3              0.000001     else
    3              0.000005       if g:airline_detect_modified && getbufvar(a:bufnr, '&modified')
                                    let group = 'airline_tabmod_unsel'
    3              0.000003       elseif index(a:tab_bufs, a:bufnr) > -1
                                    let group = 'airline_tab'
    3              0.000001       else
    3              0.000002         let group = 'airline_tabhid'
    3              0.000001       endif
    6              0.000001     endif
    6              0.000002     return group

FUNCTION  airline#async#vcs_untracked()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/async.vim:57
Called 2 times
Total time:   0.000678
 Self time:   0.000017

count  total (s)   self (s)
    2              0.000001   if g:airline#init#vim_async
                                " Vim 8 with async support
                                noa call airline#async#vim_vcs_untracked(a:config, a:file)
    2              0.000000   else
                                " nvim async or vim without job-feature
    2   0.000670   0.000010     noa call airline#async#nvim_vcs_untracked(a:config, a:file, a:vcs)
    2              0.000000   endif

FUNCTION  <SNR>20_add_buffer_head()
    Defined: ~/.SpaceVim/autoload/SpaceVim/layers/edit.vim:996
Called 2 times
Total time:   0.000018
 Self time:   0.000018

count  total (s)   self (s)
    2              0.000008   if has_key(s:ft_head_tp, &ft) && getline(1) ==# '' && line('$')  == 1
                                let head = s:ft_head_tp[&ft]
                                call setline(1, map(head, 's:parse(v:val)'))
                                call cursor(len(head), 0)
    2              0.000001   endif

FUNCTION  dein#util#_convert2list()
    Defined: ~/.SpaceVim/bundle/dein.vim/autoload/dein/util.vim:600
Called 24 times
Total time:   0.000087
 Self time:   0.000087

count  total (s)   self (s)
   24              0.000082   return type(a:expr) ==# v:t_list ? copy(a:expr) : type(a:expr) ==# v:t_string ?   (a:expr ==# '' ? [] : split(a:expr, '\r\?\n', 1)) : [a:expr]

FUNCTION  <SNR>361_get_section()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/default.vim:21
Called 57 times
Total time:   0.001261
 Self time:   0.001049

count  total (s)   self (s)
   57              0.000071   if has_key(s:section_truncate_width, a:key)
   33   0.000238   0.000121     if airline#util#winwidth(a:winnr) < s:section_truncate_width[a:key]
                                  return ''
   33              0.000008     endif
   57              0.000013   endif
   57              0.000048   let spc = g:airline_symbols.space
   57              0.000119   if !exists('g:airline_section_{a:key}')
                                return ''
   57              0.000012   endif
   57   0.000383   0.000288   let text = airline#util#getwinvar(a:winnr, 'airline_section_'.a:key, g:airline_section_{a:key})
   57              0.000153   let [prefix, suffix] = [get(a:000, 0, '%('.spc), get(a:000, 1, spc.'%)')]
   57              0.000098   return empty(text) ? '' : prefix.text.suffix

FUNCTION  airline#builder#get_next_group()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/builder.vim:49
Called 2 times
Total time:   0.000014
 Self time:   0.000014

count  total (s)   self (s)
    2              0.000001   let x = a:i + 1
    2              0.000001   let l = len(a:sections)
    4              0.000002   while x < l
    4              0.000003     let group = a:sections[x][0]
    4              0.000003     if group != '' && group != '|'
    2              0.000001       return group
    2              0.000000     endif
    2              0.000001     let x = x + 1
    2              0.000000   endwhile
                              return ''

FUNCTION  fzf_preview#remote#util#uniq()
    Defined: ~/.config/coc/extensions/node_modules/coc-fzf-preview/autoload/fzf_preview/remote/util.vim:72
Called 3 times
Total time:   0.024258
 Self time:   0.024258

count  total (s)   self (s)
    3              0.000002   let result = []
 3006              0.000869   for item in a:list
 3003              0.020252     if index(result, item) == -1
 3000              0.001883       call add(result, item)
 3003              0.000464     endif
 3006              0.000503   endfor
    3              0.000002   return result

FUNCTION  coc#float#nvim_win_enter()
    Defined: ~/.cache/vimfiles/repos/github.com/neoclide/coc.nvim_release/autoload/coc/float.vim:976
Called 1 time
Total time:   0.000007
 Self time:   0.000007

count  total (s)   self (s)
    1              0.000002   let kind = getwinvar(a:winid, 'kind', '')
    1              0.000001   if kind == 'buttons' || kind == 'close'
                                if empty(maparg('<LeftRelease>', 'n'))
                                  nnoremap <buffer><silent> <LeftRelease> :call coc#float#nvim_float_click()<CR>
                                endif
    1              0.000000   endif

FUNCTION  bookmarks#on_leave_buffer()
    Defined: ~/.SpaceVim/bundle/bookmarks.vim/autoload/bookmarks.vim:21
Called 1 time
Total time:   0.000009
 Self time:   0.000004

count  total (s)   self (s)
    1   0.000008   0.000003   if s:skip_current_buf()
    1              0.000000     return
                              endif
                            
                              let file = s:FILE.unify_path(expand('%'), ':p')
                            
                              if has_key(s:bookmarks, file)
                                let sign_lnum_map = bookmarks#sign#get_lnums(s:BUF.bufnr())
                                let new_file_bms = {}
                                for lnum in keys(s:bookmarks[file])
                                  let signid = s:bookmarks[file][lnum].signid
                                  if has_key(sign_lnum_map, signid)
                                    let new_lnum = sign_lnum_map[signid]
                                    let new_file_bms[new_lnum] = s:bookmarks[file][lnum]
                                    let new_file_bms[new_lnum].lnum = new_lnum
                                  else
                                    " the signid does not exist, maybe that line has been removed
                                    if has_key(s:bookmarks[file][lnum], 'vtextid')
                                      call bookmarks#vtext#delete(file, s:bookmarks[file][lnum].vtextid)
                                    endif
                                  endif
                                endfor
                                let s:bookmarks[file] = new_file_bms
                                call bookmarks#cache#write(s:bookmarks)
                              endif

FUNCTION  <SNR>357_get_syn()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/highlighter.vim:44
Called 24 times
Total time:   0.000199
 Self time:   0.000199

count  total (s)   self (s)
   24              0.000011     let color = ''
   24              0.000017     if hlexists(a:group)
                                  let color = synIDattr(synIDtrans(hlID(a:group)), a:what, a:mode)
   24              0.000005     endif
   24              0.000017     if empty(color) || color == -1
                                  " should always exist
   24              0.000044       let color = synIDattr(synIDtrans(hlID('Normal')), a:what, a:mode)
                                  " however, just in case
   24              0.000019       if empty(color) || color == -1
   12              0.000006         let color = 'NONE'
   24              0.000005       endif
   24              0.000005     endif
   24              0.000010     return color

FUNCTION  WebDevIconsGetFileTypeSymbol()
    Defined: ~/.cache/vimfiles/repos/github.com/ryanoasis/vim-devicons/plugin/webdevicons.vim:503
Called 1808 times
Total time:   0.134139
 Self time:   0.128603

count  total (s)   self (s)
 1808              0.000893   if a:0 == 0
 1380              0.003030     let fileNodeExtension = !empty(expand('%:e')) ? expand('%:e') : &filetype
 1380              0.001095     let fileNode = expand('%:t')
 1380              0.000695     let isDirectory = 0
  428              0.000083   else
  428              0.000519     let fileNodeExtension = fnamemodify(a:1, ':e')
  428              0.000379     let fileNode = fnamemodify(a:1, ':t')
  428              0.000163     if a:0 > 1
                                  let isDirectory = a:2
  428              0.000091     else
  428              0.000215       let isDirectory = 0
  428              0.000078     endif
 1808              0.000318   endif
                            
 1808              0.001432   if isDirectory == 0 || g:DevIconsEnableFolderPatternMatching
                            
 1808              0.001744     let symbol = g:WebDevIconsUnicodeDecorateFileNodesDefaultSymbol
 1808              0.002042     let fileNodeExtension = tolower(fileNodeExtension)
 1808              0.001490     let fileNode = tolower(fileNode)
                            
18080              0.014775     for [pattern, glyph] in items(g:WebDevIconsUnicodeDecorateFileNodesPatternSymbols)
16272              0.038278       if match(fileNode, pattern) != -1
                                    let symbol = glyph
                                    break
16272              0.002484       endif
18080              0.013791     endfor
                            
 1808              0.001843     if symbol == g:WebDevIconsUnicodeDecorateFileNodesDefaultSymbol
 1808              0.002347       if has_key(g:WebDevIconsUnicodeDecorateFileNodesExactSymbols, fileNode)
                                    let symbol = g:WebDevIconsUnicodeDecorateFileNodesExactSymbols[fileNode]
 1808              0.004052       elseif ((isDirectory == 1 && g:DevIconsEnableFolderExtensionPatternMatching) || isDirectory == 0) && has_key(g:WebDevIconsUnicodeDecorateFileNodesExtensionSymbols, fileNodeExtension)
 1808              0.002046         let symbol = g:WebDevIconsUnicodeDecorateFileNodesExtensionSymbols[fileNodeExtension]
                                  elseif isDirectory == 1
                                    let symbol = g:WebDevIconsUnicodeDecorateFolderNodesDefaultSymbol
 1808              0.000360       endif
 1808              0.000342     endif
                            
                              else
                                let symbol = g:WebDevIconsUnicodeDecorateFolderNodesDefaultSymbol
 1808              0.000319   endif
                            
 1808   0.011659   0.006123   let artifactFix = s:DevIconsGetArtifactFix()
                            
 1808              0.001448   return symbol . artifactFix
                            

FUNCTION  coc#float#on_close()
    Defined: ~/.cache/vimfiles/repos/github.com/neoclide/coc.nvim_release/autoload/coc/float.vim:814
Called 16 times
Total time:   0.000788
 Self time:   0.000148

count  total (s)   self (s)
   16   0.000728   0.000088   let winids = coc#float#get_float_win_list()
   16              0.000010   for winid in winids
                                let target = getwinvar(winid, 'target_winid', -1)
                                if target == a:winid
                                  call coc#float#close(winid)
                                endif
   16              0.000006   endfor

FUNCTION  <SNR>342_display_git_branch()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/branch.vim:121
Called 2 times
Total time:   0.000055
 Self time:   0.000042

count  total (s)   self (s)
    2              0.000002   let name = b:buffer_vcs_config['git'].branch
    2              0.000001   try
    2   0.000025   0.000012     let commit = matchstr(FugitiveParse()[0], '^\x\+')
                            
    2              0.000002     if has_key(s:names, commit)
                                  let name = get(s:names, commit)."(".name.")"
    2              0.000001     elseif !empty(commit)
                                  if exists('*FugitiveExecute')
                                    let ref = FugitiveExecute(['describe', '--all', '--exact-match', commit], bufnr('')).stdout[0]
                                  else
                                    noautocmd let ref = fugitive#repo().git_chomp('describe', '--all', '--exact-match', commit)
                                    if ref =~# ':'
                                      let ref = ''
                                    endif
                                  endif
                                  if !empty(ref)
                                    let name = s:format_name(substitute(ref, '\v\C^%(heads/|remotes/|tags/)=','',''))."(".name.")"
                                  else
                                    let name = matchstr(commit, '.\{'.s:sha1size.'}')."(".name.")"
                                  endif
    2              0.000000     endif
                              catch
    2              0.000001   endtry
    2              0.000001   return name

FUNCTION  airline#util#ignore_next_focusgain()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/util.vim:228
Called 1380 times
Total time:   0.004387
 Self time:   0.004387

count  total (s)   self (s)
 1380              0.002154     if has('win32')
                                  " Setup an ignore for platforms that trigger FocusLost on calls to
                                  " system(). macvim (gui and terminal) and Linux terminal vim do not.
                                  let s:focusgained_ignore_time = localtime()
 1380              0.000257     endif

FUNCTION  CocActionAsync()
    Defined: ~/.cache/vimfiles/repos/github.com/neoclide/coc.nvim_release/plugin/coc.vim:90
Called 14 times
Total time:   0.000795
 Self time:   0.000054

count  total (s)   self (s)
   14   0.000790   0.000048   return s:AsyncRequest(a:name, a:000)

FUNCTION  airline#parts#get()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/parts.vim:49
Called 4146 times
Total time:   0.007566
 Self time:   0.007566

count  total (s)   self (s)
 4146              0.006699   return get(s:parts, a:key, {})

FUNCTION  airline#parts#paste()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/parts.vim:65
Called 1380 times
Total time:   0.001615
 Self time:   0.001615

count  total (s)   self (s)
 1380              0.001430   return g:airline_detect_paste && &paste ? g:airline_symbols.paste : ''

FUNCTION  matchup#loader#remove_capture_groups()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup/loader.vim:690
Called 135 times
Total time:   0.000590
 Self time:   0.000590

count  total (s)   self (s)
  135              0.000100   let l:sub_grp = '\(\\\@<!\(\\\\\)*\)\@<=\\('
  135              0.000458   return substitute(a:re, l:sub_grp, '\\%(', 'g')

FUNCTION  airline#update_statusline()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline.vim:144
Called 7 times
Total time:   0.017051
 Self time:   0.000187

count  total (s)   self (s)
    7   0.000290   0.000074   if airline#util#stl_disabled(winnr()) || airline#util#is_popup_window(winnr())
    4              0.000001     return
    3              0.000001   endif
                              " TODO: need to ignore popup windows here as well?
    3              0.000015   let range = filter(range(1, winnr('$')), 'v:val != winnr()')
                              " create inactive statusline
    3   0.007536   0.000016   call airline#update_statusline_inactive(range)
                            
    3              0.000005   unlet! w:airline_render_left w:airline_render_right
    3              0.000028   exe 'unlet! ' 'w:airline_section_'. join(s:sections, ' w:airline_section_')
                            
                              " Now create the active statusline
    3              0.000003   let w:airline_active = 1
    3              0.000008   let context = { 'winnr': winnr(), 'active': 1, 'bufnr': winbufnr(winnr()) }
    3              0.000001   try
    3   0.009148   0.000021     call s:invoke_funcrefs(context, g:airline_statusline_funcrefs)
                              catch /^Vim\%((\a\+)\)\=:E48:/
                                " Catch: Sandbox mode
                                " no-op
    3              0.000001   endtry

FUNCTION  <SNR>303_Slash()
    Defined: ~/.cache/vimfiles/repos/github.com/tpope/vim-fugitive/plugin/fugitive.vim:505
Called 1385 times
Total time:   0.000934
 Self time:   0.000934

count  total (s)   self (s)
 1385              0.000708     return a:path

FUNCTION  WebDevIconsGetFileFormatSymbol()
    Defined: ~/.cache/vimfiles/repos/github.com/ryanoasis/vim-devicons/plugin/webdevicons.vim:565
Called 1380 times
Total time:   0.023381
 Self time:   0.017358

count  total (s)   self (s)
 1380              0.000752   let fileformat = ''
 1380              0.000537   let bomb = ''
                            
 1380              0.001141   if (&bomb && g:WebDevIconsUnicodeByteOrderMarkerDefaultSymbol !=? '')
                                let bomb = g:WebDevIconsUnicodeByteOrderMarkerDefaultSymbol . ' '
 1380              0.000242   endif
                            
 1380              0.000853   if &fileformat ==? 'dos'
                                let fileformat = ''
 1380              0.000680   elseif &fileformat ==? 'unix'
 1380   0.006344   0.003997     let fileformat = s:isDarwin() ? '' : s:getDistro()
                              elseif &fileformat ==? 'mac'
                                let fileformat = ''
 1380              0.000238   endif
                            
 1380   0.007485   0.003810   let artifactFix = s:DevIconsGetArtifactFix()
                            
 1380              0.001282   return bomb . fileformat . artifactFix

FUNCTION  neomru#_append()
    Defined: ~/.SpaceVim/bundle/neomru.vim/autoload/neomru.vim:321
Called 3 times
Total time:   0.001404
 Self time:   0.000027

count  total (s)   self (s)
    3              0.000009   if &l:buftype =~ 'help\|nofile' || &l:previewwindow
                                return
    3              0.000001   endif
    3   0.001393   0.000015   call neomru#append(s:expand('%:p'))

FUNCTION  airline#extensions#tabline#redraw()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/tabline.vim:149
Called 1 time
Total time:   0.006974
 Self time:   0.006974

count  total (s)   self (s)
                                " sometimes, the tabline is not correctly updated see #1580
                                " so force redraw here
    1              0.000001     if exists(":redrawtabline") == 2
    1              0.006970       redrawtabline
                                else
                                " Have to set a property equal to itself to get airline to re-eval.
                                " Setting `let &tabline=&tabline` destroys the cursor position so we
                                " need something less invasive.
                                  let &ro = &ro
    1              0.000000     endif

FUNCTION  <SNR>349_update_tabline()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/tabline.vim:127
Called 1 time
Total time:   0.007080
 Self time:   0.000048

count  total (s)   self (s)
    1              0.000001     if get(g:, 'airline#extensions#tabline#disable_refresh', 0)
                                  return
    1              0.000000     endif
                                " loading a session file
                                " On SessionLoadPost, g:SessionLoad variable is still set :/
    1              0.000001     if !a:forceit && get(g:, 'SessionLoad', 0)
                                  return
    1              0.000000     endif
    1              0.000023     let match = expand('<afile>')
    1              0.000001     if pumvisible()
                                  return
    1              0.000001     elseif !get(g:, 'airline#extensions#tabline#enabled', 0)
                                  return
                                " return, if buffer matches ignore pattern or is directory (netrw)
    1   0.000029   0.000010     elseif empty(match) || airline#util#ignore_buf(match) || isdirectory(match)
                                  return
    1              0.000000     endif
    1   0.000043   0.000003     call airline#util#doautocmd('BufMRUChange')
    1   0.006978   0.000003     call airline#extensions#tabline#redraw()

FUNCTION  hexokinase#highlighters#virtual#highlightv2()
    Defined: ~/.cache/vimfiles/repos/github.com/RRethy/vim-hexokinase/autoload/hexokinase/highlighters/virtual.vim:8
Called 2 times
Total time:   0.000021
 Self time:   0.000021

count  total (s)   self (s)
    2              0.000002     for it in getbufvar(a:bufnr, 'hexokinase_colours', [])
                                    let it['hlname'] = hexokinase#utils#create_fg_hl(it.hex)
                            
                                    let chunks = [[g:Hexokinase_virtualText, it.hlname]]
                                    if exists('*nvim_buf_get_virtual_text')
                                        let chunks += nvim_buf_get_virtual_text(a:bufnr, it.lnum - 1)
                                    elseif exists('*nvim_buf_get_extmarks')
                                        let set_chunks = nvim_buf_get_extmarks(   a:bufnr,   s:namespace,   [it.lnum - 1, 0],   [it.lnum - 1, 0],   {'details': v:true} )
                                        if !empty(set_chunks)
                                            let chunks += set_chunks[0][3].virt_text
                                        endif
                                    endif
                                    call nvim_buf_set_virtual_text(   a:bufnr,   s:namespace,   it.lnum - 1,   chunks,   {} )
    2              0.000001     endfor

FUNCTION  coc#util#variables()
    Defined: ~/.cache/vimfiles/repos/github.com/neoclide/coc.nvim_release/autoload/coc/util.vim:263
Called 400 times
Total time:   0.032690
 Self time:   0.032690

count  total (s)   self (s)
  400              0.001222   let info = getbufinfo(a:bufnr)
  400              0.002602   let variables = empty(info) ? {} : copy(info[0]['variables'])
13807              0.005079   for key in keys(variables)
13407              0.010161     if key !~# '\v^coc'
12619              0.006842       unlet variables[key]
13407              0.002035     endif
13807              0.002617   endfor
  400              0.000183   return variables

FUNCTION  airline#highlighter#exec()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/highlighter.vim:226
Called 76 times
Total time:   0.004744
 Self time:   0.003011

count  total (s)   self (s)
   76              0.000042     if pumvisible()
                                  return
   76              0.000014     endif
   76              0.000043     let colors = a:colors
   76              0.000048     if len(colors) == 4
   45              0.000039       call add(colors, '')
   76              0.000016     endif
                                " colors should always be string values
   76              0.000548     let colors = map(copy(colors), 'type(v:val) != type("") ? string(v:val) : v:val')
   76              0.000033     if s:is_win32term
                                  let colors[2] = s:gui2cui(get(colors, 0, ''), get(colors, 2, ''))
                                  let colors[3] = s:gui2cui(get(colors, 1, ''), get(colors, 3, ''))
   76              0.000014     endif
   76   0.001026   0.000295     let old_hi = airline#highlighter#get_highlight(a:group)
   76              0.000198     let new_hi = [colors[0], colors[1], printf('%s', colors[2]), printf('%s', colors[3]), colors[4]]
   76   0.000804   0.000333     let colors = s:CheckDefined(colors)
   76   0.000624   0.000317     if old_hi != new_hi || !s:hl_group_exists(a:group)
    5   0.000282   0.000058       let cmd = printf('hi %s%s', a:group, s:GetHiCmd(colors))
    5              0.000002       try
    5              0.000027         exe cmd
                                  catch /^Vim\%((\a\+)\)\=:E421:/ " color definition not found
                                    let group=matchstr(v:exception, '\w\+\ze=')
                                    let color=matchstr(v:exception, '=\zs\w\+')
                                    let cmd=substitute(cmd, color, 'grey', 'g')
                                    exe cmd
                                    call airline#util#warning('color definition for group ' . a:group . ' not found, using grey as fallback')
                                  catch
                                    call airline#util#warning('Error when running command: '. cmd)
    5              0.000002       endtry
    5              0.000006       if has_key(s:hl_groups, a:group)
    5              0.000006         let s:hl_groups[a:group] = colors
    5              0.000001       endif
   76              0.000013     endif

FUNCTION  <SNR>365_set_cursor()
    Defined: ~/.cache/vimfiles/repos/github.com/mhinz/vim-startify/autoload/startify.vim:824
Called 3 times
Total time:   0.000141
 Self time:   0.000141

count  total (s)   self (s)
    3              0.000018   let b:startify.oldline = exists('b:startify.newline') ? b:startify.newline : s:fixed_column
    3              0.000005   let b:startify.newline = line('.')
                            
                              " going up (-1) or down (1)
    3              0.000008   if b:startify.oldline == b:startify.newline && col('.') != s:fixed_column && !b:startify.leftmouse
                                let movement = 2 * (col('.') > s:fixed_column) - 1
                                let b:startify.newline += movement
    3              0.000002   else
    3              0.000007     let movement = 2 * (b:startify.newline > b:startify.oldline) - 1
    3              0.000004     let b:startify.leftmouse = 0
    3              0.000001   endif
                            
                              " skip section headers lines until an entry is found
    6              0.000024   while index(b:startify.section_header_lines, b:startify.newline) != -1
    3              0.000006     let b:startify.newline += movement
    6              0.000004   endwhile
                            
                              " skip blank lines between lists
    3              0.000006   if empty(getline(b:startify.newline))
                                let b:startify.newline += movement
    3              0.000001   endif
                            
                              " don't go beyond first or last entry
    3              0.000014   let b:startify.newline = max([b:startify.firstline, min([b:startify.lastline, b:startify.newline])])
                            
    3              0.000009   call cursor(b:startify.newline, s:fixed_column)

FUNCTION  dein#autoload#_on_event()
    Defined: ~/.SpaceVim/bundle/dein.vim/autoload/dein/autoload.vim:129
Called 2 times
Total time:   0.073877
 Self time:   0.000036

count  total (s)   self (s)
    2   0.000103   0.000016   let lazy_plugins = filter(dein#util#_get_plugins(a:plugins), { _, val -> !val.sourced })
    2              0.000001   if empty(lazy_plugins)
    1              0.000003     execute 'autocmd! dein-events' a:event
    1              0.000000     return
    1              0.000000   endif
                            
    1   0.000023   0.000020   let plugins = filter(copy(lazy_plugins), { _, val -> !has_key(val, 'on_if') || eval(val.on_if) })
    1              0.021852   call s:source_events(a:event, plugins)

FUNCTION  <SNR>488_mru_append()
    Defined: ~/.config/coc/extensions/node_modules/coc-fzf-preview/plugin/fzf_preview.vim:176
Called 6 times
Total time:   0.044711
 Self time:   0.000247

count  total (s)   self (s)
    6   0.000081   0.000053   if s:enable_file(a:path)
    3   0.044610   0.000173     call fzf_preview#remote#mr#append(a:path, fzf_preview#remote#mr#mru_file_path())
    6              0.000010   endif

FUNCTION  airline#extensions#append_to_section()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions.vim:54
Called 3 times
Total time:   0.000032
 Self time:   0.000020

count  total (s)   self (s)
    3   0.000024   0.000013   call <sid>check_defined_section(a:name)
    3              0.000007   let w:airline_section_{a:name} .= a:value

FUNCTION  <SNR>236_match()
    Defined: ~/.cache/vimfiles/repos/github.com/airblade/vim-rooter/plugin/rooter.vim:185
Called 15 times
Total time:   0.000273
 Self time:   0.000081

count  total (s)   self (s)
   15              0.000007   if a:pattern[0] == '='
                                return s:is(a:dir, a:pattern[1:])
   15              0.000007   elseif a:pattern[0] == '^'
                                return s:sub(a:dir, a:pattern[1:])
   15              0.000006   elseif a:pattern[0] == '>'
                                return s:child(a:dir, a:pattern[1:])
   15              0.000002   else
   15   0.000218   0.000027     return s:has(a:dir, a:pattern)
                              endif

FUNCTION  <SNR>236_parent()
    Defined: ~/.cache/vimfiles/repos/github.com/airblade/vim-rooter/plugin/rooter.vim:264
Called 1 time
Total time:   0.000001
 Self time:   0.000001

count  total (s)   self (s)
    1              0.000001   return fnamemodify(a:dir, ':h')

FUNCTION  airline#util#is_popup_window()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/util.vim:236
Called 7 times
Total time:   0.000036
 Self time:   0.000036

count  total (s)   self (s)
                                " Keep the statusline active if it's a popup window
    7              0.000014     if exists('*win_gettype')
    7              0.000017       return win_gettype(a:winnr) ==# 'popup' || win_gettype(a:winnr) ==# 'autocmd'
                                else
                                    return airline#util#getwinvar(a:winnr, '&buftype', '') ==# 'popup'
                                endif

FUNCTION  <SNR>470_set_cursor_line_hl()
    Defined: ~/Workspace/dotfiles/SpaceVim/lib/coc/coc-explorer.after.nvim:50
Called 6 times
Total time:   0.000057
 Self time:   0.000057

count  total (s)   self (s)
    6              0.000021   let i = index(['coc-explorer', 'coctree'], &ft)
    6              0.000005   if i >= 0
                                hi CursorLine ctermbg=236 guibg=#33557E
    6              0.000002   else
    6              0.000018     hi CursorLine ctermbg=236 guibg=#073052
    6              0.000002   endif

FUNCTION  <SNR>352_map_keys()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/tabline/buffers.vim:209
Called 427 times
Total time:   0.051372
 Self time:   0.051372

count  total (s)   self (s)
  427              0.000639   let bidx_mode = get(g:, 'airline#extensions#tabline#buffer_idx_mode', 1)
  427              0.000204   if bidx_mode > 0
  427              0.000169     if bidx_mode == 1
 4697              0.001859       for i in range(1, 10)
 4270              0.033774         exe printf('noremap <silent> <Plug>AirlineSelectTab%d :call <SID>select_tab(%d)<CR>', i%10, i-1)
 4697              0.002466       endfor
                                else
                                  let start_idx = bidx_mode == 2 ? 11 : 1
                                  for i in range(start_idx, 99)
                                    exe printf('noremap <silent> <Plug>AirlineSelectTab%02d :call <SID>select_tab(%d)<CR>', i, i-start_idx)
                                  endfor
  427              0.000087     endif
  427              0.002410     noremap <silent> <Plug>AirlineSelectPrevTab :<C-u>call <SID>jump_to_tab(-v:count1)<CR>
  427              0.002157     noremap <silent> <Plug>AirlineSelectNextTab :<C-u>call <SID>jump_to_tab(v:count1)<CR>
  427              0.002112     noremap <silent> <Plug>AirlineSelectFirstTab :<C-u>call <SID>select_tab(0)<CR>
  427              0.002631     noremap <silent> <Plug>AirlineSelectLastTab :<C-u>call <SID>select_tab(len(airline#extensions#tabline#buflist#list()) - 1)<CR>
                                " Enable this for debugging
                                " com! AirlineBufferList :echo map(copy(s:current_visible_buffers), {i,k -> k.": ".bufname(k)})
  427              0.000099   endif

FUNCTION  <SNR>500_is_directory_exist()
    Defined: ~/.SpaceVim/bundle/neomru.vim/autoload/neomru.vim:421
Called 3 times
Total time:   0.000047
 Self time:   0.000047

count  total (s)   self (s)
    3              0.000036   let ignore = !empty(g:neomru#directory_mru_ignore_pattern) && a:path =~ g:neomru#directory_mru_ignore_pattern
    3              0.000010   return !ignore && (isdirectory(a:path) || a:path =~ '^\h\w\+:')

FUNCTION  hexokinase#v2#scraper#on()
    Defined: ~/.cache/vimfiles/repos/github.com/RRethy/vim-hexokinase/autoload/hexokinase/v2/scraper.vim:13
Called 2 times
Total time:   0.016827
 Self time:   0.016084

count  total (s)   self (s)
    2   0.000053   0.000019     call s:cancel_cur_job()
                            
    2              0.000001     let b:hexokinase_is_on = 1
    2              0.000001     let b:hexokinase_is_disabled = 0
    2   0.001155   0.000522     let tmpname = hexokinase#utils#tmpname()
    2              0.014123     let fail = writefile(getbufline(bufnr('%'), 1, '$'), tmpname)
    2              0.000005     if fail
                                    let b:hexokinase_is_on = 0
    2              0.000001     else
    2              0.000004         if has('nvim')
    2              0.000017             let opts = { 'tmpname': tmpname, 'on_stdout': function('s:on_stdout'), 'on_stderr': function('s:on_stderr'), 'on_exit': function('s:on_exit'), 'bufnr': bufnr('%'), 'colours': [] }
                                    else
                                        let opts = { 'out_cb': function('s:on_stdout_vim'), 'close_cb': function('s:on_exit_vim'), }
    2              0.000000         endif
    2              0.000004         let cmd = [g:Hexokinase_executable_path, '-simplified', '-files', tmpname]
                                    " Neovim has multiple sign columns, in which case we don't want a
                                    " reversed output.
    2              0.000010         if get(g:, 'Hexokinase_prioritizeHead', 1) && get(b:, 'Hexokinase_prioritizeHead', 1) && (index(g:Hexokinase_highlighters, 'sign_column') == -1 || &signcolumn !~# '\v(auto|yes):[2-9]')
    2              0.000003             call add(cmd, '-r')
    2              0.000000         endif
    2   0.000077   0.000020         call extend(cmd, hexokinase#utils#getPatModifications())
    2              0.000002         call add(cmd, '-bg')
    2   0.000057   0.000039         call add(cmd, hexokinase#utils#get_background_hex())
    2              0.000002         if !empty(g:Hexokinase_palettes)
                                        call add(cmd, '-palettes')
                                        call add(cmd, join(g:Hexokinase_palettes, ','))
    2              0.000000         endif
    2              0.000002         if get(g:, 'Hexokinase_checkBoundary', 1)
    2              0.000002             call add(cmd, '-boundary')
    2              0.000000         endif
                            
    2              0.000002         if has('nvim')
    2              0.001279             let b:hexokinase_job_id = jobstart(cmd, opts)
                                    else
                                        let b:hexokinase_job = job_start(cmd, opts)
                                        let s:chan_infos[ch_info(job_getchannel(b:hexokinase_job)).id] = {     'tmpname': tmpname,     'colours': [],     'bufnr': bufnr('%') }
    2              0.000000         endif
    2              0.000000     endif

FUNCTION  <SNR>192_HandleWinClosed()
    Defined: ~/.cache/vimfiles/repos/github.com/neoclide/coc.nvim_release/plugin/coc.vim:328
Called 16 times
Total time:   0.001714
 Self time:   0.000159

count  total (s)   self (s)
   16   0.000855   0.000067   call coc#float#on_close(a:winid)
   16   0.000097   0.000042   call coc#notify#on_close(a:winid)
   16   0.000756   0.000044   call s:Autocmd('WinClosed', a:winid)

FUNCTION  airline#extensions#searchcount#apply()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/searchcount.vim:15
Called 3 times
Total time:   0.000048
 Self time:   0.000016

count  total (s)   self (s)
    3   0.000047   0.000015   call airline#extensions#append_to_section('y', '%{v:hlsearch ? airline#extensions#searchcount#status() : ""}')

FUNCTION  airline#parts#spell()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/parts.vim:147
Called 1380 times
Total time:   0.023224
 Self time:   0.023224

count  total (s)   self (s)
 1380              0.006343   let spelllang = g:airline_detect_spelllang ? printf(" [%s]", toupper(substitute(&spelllang, ',', '/', 'g'))) : ''
 1380              0.003016   if g:airline_detect_spell && (&spell || (exists('g:airline_spell_check_command') && eval(g:airline_spell_check_command)))
                            
                                if g:airline_detect_spelllang !=? '0' && g:airline_detect_spelllang ==? 'flag'
                                  let spelllang = tolower(&spelllang)
                                  if has_key(s:flags, spelllang)
                                    return s:flags[spelllang]
                                  elseif has_key(s:flags_noregion, spelllang)
                                    return s:flags_noregion[spelllang]
                                  endif
                                endif
                            
                                let winwidth = airline#util#winwidth()
                                if winwidth >= 90
                                  return g:airline_symbols.spell . spelllang
                                elseif winwidth >= 70
                                  return g:airline_symbols.spell
                                elseif !empty(g:airline_symbols.spell)
                                  return split(g:airline_symbols.spell, '\zs')[0]
                                endif
 1380              0.000246   endif
 1380              0.000420   return ''

FUNCTION  matchup#loader#refresh_match_words()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup/loader.vim:90
Called 393 times
Total time:   0.006954
 Self time:   0.006954

count  total (s)   self (s)
  393              0.001099   if get(b:, 'match_words', ':') !~# ':'
                                call matchup#perf#tic('refresh')
                            
                                " protect the cursor from the match_words function
                                let l:save_pos = matchup#pos#get_cursor()
                                let l:match_words = ''
                                execute 'let l:match_words =' b:match_words
                                if l:save_pos != matchup#pos#get_cursor()
                                  call matchup#pos#set_cursor(l:save_pos)
                                endif
                            
                                call matchup#perf#toc('refresh', 'function')
                            
                                if has_key(s:match_word_cache, l:match_words)
                                  let b:matchup_delim_lists = s:match_word_cache[l:match_words].delim_lists
                                  let b:matchup_delim_re = s:match_word_cache[l:match_words].delim_regexes
                                  call matchup#perf#toc('refresh', 'cache_hit')
                                else
                                  " re-parse match words
                                  let b:matchup_delim_lists = s:init_delim_lists(0, 0)
                                  let b:matchup_delim_re = s:init_delim_regexes()
                                  let s:match_word_cache[l:match_words] = { 'delim_lists'  : b:matchup_delim_lists, 'delim_regexes': b:matchup_delim_re,}
                                  call matchup#perf#toc('refresh', 'parse')
                                endif
  393              0.000064   endif

FUNCTION  airline#extensions#term#apply()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/term.vim:25
Called 3 times
Total time:   0.000035
 Self time:   0.000035

count  total (s)   self (s)
    3              0.000007   if &buftype ==? 'terminal' || bufname(a:2.bufnr)[0] ==? '!'
                                let sections = s:GetAirlineSection()
                                let spc = g:airline_symbols.space
                                call a:1.add_section_spaced('airline_a', sections[0])
                                call a:1.add_section_spaced('airline_b', s:neoterm_id(a:2.bufnr))
                                call a:1.add_section('airline_term', spc.s:termname(a:2.bufnr))
                                call a:1.split()
                                call a:1.add_section('airline_y', '')
                                call a:1.add_section_spaced('airline_z', sections[1])
                                return 1
    3              0.000001   endif

FUNCTION  bookmarks#on_enter_buffer()
    Defined: ~/.SpaceVim/bundle/bookmarks.vim/autoload/bookmarks.vim:206
Called 2 times
Total time:   0.000068
 Self time:   0.000021

count  total (s)   self (s)
    2   0.000011   0.000007   if get(b:, 'bookmarks_init', v:false) || empty(s:BUF.bufname()) || !empty(&buftype)
    1              0.000000     return
    1              0.000000   endif
    1   0.000047   0.000003   let file = s:FILE.unify_path(expand('%'), ':p')
    1              0.000001   if has_key(s:bookmarks, file)
                                for lnum in keys(s:bookmarks[file])
                                  let s:bookmarks[file][lnum].signid = bookmarks#sign#add(file, lnum)
                                  if has_key(s:bookmarks[file][lnum], 'annotation') && !empty(s:bookmarks[file][lnum].annotation)
                                    call bookmarks#vtext#add(file, lnum, s:bookmarks[file][lnum].annotation)
                                  endif
                                endfor
    1              0.000000   endif
                            
    1              0.000001   let b:bookmarks_init = v:true

FUNCTION  <SNR>308_on_refresh_event()
    Defined: ~/.cache/vimfiles/repos/github.com/RRethy/vim-hexokinase/autoload/hexokinase/v2.vim:54
Called 2 times
Total time:   0.018053
 Self time:   0.000592

count  total (s)   self (s)
    2              0.000003     let b:hexokinase_is_on = get(b:, 'hexokinase_is_on', 0)
    2              0.000002     let b:hexokinase_is_disabled = get(b:, 'hexokinase_is_disabled', 0)
    2              0.000001     if b:hexokinase_is_on
    1   0.006790   0.000004         call hexokinase#v2#scraper#on()
    1              0.000000         return
    1              0.000000     endif
                            
    1              0.000000     if b:hexokinase_is_disabled
                                    return
    1              0.000000     endif
                            
    1              0.000001     if g:Hexokinase_termDisabled && &buftype ==# 'terminal'
                                    return
    1              0.000000     endif
                            
    1              0.000001     if !empty(g:Hexokinase_ftDisabled)
    1              0.000001         if index(g:Hexokinase_ftDisabled, &filetype) > -1
                                        return
    1              0.000000         endif
                                elseif has_key(g:, 'Hexokinase_ftEnabled')
                                    if index(g:Hexokinase_ftEnabled, &filetype) == -1
                                        return
                                    endif
    1              0.000000     endif
                            
    1   0.011245   0.000571     call hexokinase#v2#scraper#on()

FUNCTION  coc#notify#on_close()
    Defined: ~/.cache/vimfiles/repos/github.com/neoclide/coc.nvim_release/autoload/coc/notify.vim:275
Called 16 times
Total time:   0.000055
 Self time:   0.000055

count  total (s)   self (s)
   16              0.000022   if index(s:winids, a:winid) >= 0
                                call filter(s:winids, 'v:val != '.a:winid)
                                call coc#notify#reflow()
   16              0.000004   endif

FUNCTION  <SNR>277_update_oldfiles()
    Defined: ~/.cache/vimfiles/repos/github.com/mhinz/vim-startify/plugin/startify.vim:25
Called 2 times
Total time:   0.000019
 Self time:   0.000019

count  total (s)   self (s)
    2              0.000005   if g:startify_locked || !exists('v:oldfiles')
                                return
    2              0.000000   endif
    2              0.000004   let idx = index(v:oldfiles, a:file)
    2              0.000001   if idx != -1
    2              0.000003     call remove(v:oldfiles, idx)
    2              0.000000   endif
    2              0.000002   call insert(v:oldfiles, a:file, 0)

FUNCTION  airline#extensions#tabline#formatters#default#format()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/tabline/formatters/default.vim:7
Called 428 times
Total time:   0.014899
 Self time:   0.010577

count  total (s)   self (s)
  428              0.000683     let fnametruncate = get(g:, 'airline#extensions#tabline#fnametruncate', 0)
  428              0.000502     let fmod = get(g:, 'airline#extensions#tabline#fnamemod', ':~:.')
  428              0.000176     let _ = ''
                            
  428              0.000396     let name = bufname(a:bufnr)
  428              0.000263     if empty(name)
                                  let _ = '[No Name]'
  428              0.000782     elseif name =~ 'term://'
                                  " Neovim Terminal
                                  let _ = substitute(name, '\(term:\)//.*:\(.*\)', '\1 \2', '')
  428              0.000097     else
  428              0.000435       if get(g:, 'airline#extensions#tabline#fnamecollapse', 1)
                                    " Does not handle non-ascii characters like Cyrillic: 'D/Учёба/t.c'
                                    "let _ .= substitute(fnamemodify(name, fmod), '\v\w\zs.{-}\ze(\\|/)', '', 'g')
  428              0.000902         let _ = pathshorten(fnamemodify(name, fmod))
                                  else
                                    let _ = fnamemodify(name, fmod)
  428              0.000095       endif
  428              0.000624       if a:bufnr != bufnr('%') && fnametruncate && strlen(_) > fnametruncate
                                    let _ = airline#util#strcharpart(_, 0, fnametruncate)
  428              0.000075       endif
  428              0.000086     endif
                            
  428   0.007444   0.003122     return airline#extensions#tabline#formatters#default#wrap_name(a:bufnr, _)

FUNCTION  airline#extensions#branch#head()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/branch.vim:249
Called 1380 times
Total time:   0.395379
 Self time:   0.015656

count  total (s)   self (s)
 1380              0.001846   if !exists('b:buffer_vcs_config')
    1   0.000012   0.000003     call s:init_buffer()
 1380              0.000261   endif
                            
 1380   0.247868   0.004096   call s:update_branch()
 1380   0.139912   0.004029   call s:update_untracked()
                            
 1380              0.002232   if exists('b:airline_head') && !empty(b:airline_head)
 1378              0.000628     return b:airline_head
    2              0.000000   endif
                            
    2              0.000001   let b:airline_head = ''
    2              0.000003   let vcs_priority = get(g:, "airline#extensions#branch#vcs_priority", ["git", "mercurial"])
                            
    2              0.000001   let heads = []
    6              0.000003   for vcs in vcs_priority
    4              0.000004     if !empty(b:buffer_vcs_config[vcs].branch)
    2              0.000002       let heads += [vcs]
    4              0.000001     endif
    6              0.000001   endfor
                            
    4              0.000002   for vcs in heads
    2              0.000001     if !empty(b:airline_head)
                                  let b:airline_head .= ' | '
    2              0.000000     endif
    2              0.000002     if len(heads) > 1
                                  let b:airline_head .= s:vcs_config[vcs].exe .':'
    2              0.000000     endif
    2   0.000074   0.000017     let b:airline_head .= s:format_name({s:vcs_config[vcs].display_branch}())
    2              0.000002     let additional = b:buffer_vcs_config[vcs].untracked
    2              0.000004     if empty(additional) && has_key(b:buffer_vcs_config[vcs], 'dirty') && b:buffer_vcs_config[vcs].dirty
    1              0.000002       let additional = g:airline_symbols['dirty']
    2              0.000000     endif
    2              0.000002     let b:airline_head .= additional
    4              0.000001   endfor
                            
    2              0.000001   if empty(heads)
                                if airline#util#has_vcscommand()
                                  noa call VCSCommandEnableBufferSetup()
                                  if exists('b:VCSCommandBufferInfo')
                                    let b:airline_head = s:format_name(get(b:VCSCommandBufferInfo, 0, ''))
                                  endif
                                endif
    2              0.000000   endif
                            
    2              0.000001   if empty(heads)
                                if airline#util#has_custom_scm()
                                  try
                                    let Fn = function(g:airline#extensions#branch#custom_head)
                                    let b:airline_head = Fn()
                                  endtry
                                endif
    2              0.000000   endif
                            
    2              0.000003   if exists("g:airline#extensions#branch#displayed_head_limit")
                                let w:displayed_head_limit = g:airline#extensions#branch#displayed_head_limit
                                if strwidth(b:airline_head) > w:displayed_head_limit - 1
                                  let b:airline_head = airline#util#strcharpart(b:airline_head, 0, w:displayed_head_limit - 1) . (&encoding ==? 'utf-8' ?  '…' : '.')
                                endif
    2              0.000000   endif
                            
    2              0.000001   return b:airline_head

FUNCTION  SpaceVim#plugins#windowsmanager#MarkBaseWin()
    Defined: ~/.SpaceVim/autoload/SpaceVim/plugins/windowsmanager.vim:74
Called 1 time
Total time:   0.000013
 Self time:   0.000013

count  total (s)   self (s)
    1              0.000001   if s:unmarked
                                let win_data = s:restore_windows_stack[-1]
                                if win_data.same_w
                                  " split
                                  if win_data.oldwinid == winnr()
                                    let win_data.open_command = 'topleft split ' . win_data.bufname
                                  else
                                    let win_data.open_command = 'rightbelow split ' . win_data.bufname
                                  endif
                                else
                                  " vsplit
                                  if win_data.oldwinid == winnr()
                                    let win_data.open_command = 'topleft vsplit ' . win_data.bufname
                                  else
                                    let win_data.open_command = 'rightbelow vsplit ' . win_data.bufname
                                  endif
                                endif
                                let s:unmarked = 0
    1              0.000000   endif

FUNCTION  <SNR>366_ExcludeOther()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/tabline/buflist.vim:32
Called 2 times
Total time:   0.000011
 Self time:   0.000011

count  total (s)   self (s)
    2              0.000009   if (getbufvar(a:nr, 'current_syntax') == 'qf') ||  (a:exclude_preview && getbufvar(a:nr, '&bufhidden') == 'wipe'  && getbufvar(a:nr, '&buftype') == 'nofile')
    2              0.000001     return 1 | endif

FUNCTION  api#utils#stop_profile()
    Defined: ~/Workspace/dotfiles/SpaceVim/autoload/api/utils.vim:173
Called 1 time
Total time:   0.000000
 Self time:   0.000000

count  total (s)   self (s)
                              profile pause
                              noautocmd qall!

FUNCTION  airline#parts#mode()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/parts.vim:55
Called 1383 times
Total time:   0.040264
 Self time:   0.019159

count  total (s)   self (s)
 1383   0.014938   0.011484   let part = airline#parts#get('mode')
 1383              0.001475   let minwidth = get(part, 'minwidth', 79)
 1383   0.023243   0.005592   return airline#util#shorten(get(w:, 'airline_current_mode', ''), minwidth, 1)

FUNCTION  <SNR>236_activate()
    Defined: ~/.cache/vimfiles/repos/github.com/airblade/vim-rooter/plugin/rooter.vim:102
Called 4 times
Total time:   0.000275
 Self time:   0.000185

count  total (s)   self (s)
    4              0.000009   if index(g:rooter_buftypes, &buftype) == -1 | return 0 | endif
                            
    4              0.000006   if type(g:rooter_targets) == type([])
                                let patterns = g:rooter_targets
    4              0.000001   else
    4              0.000010     let patterns = split(g:rooter_targets, ',')
    4              0.000001   endif
    4   0.000102   0.000012   let fn = s:current_file()
                            
                              " directory
    4              0.000012   if empty(fn) || isdirectory(fn)
                                return index(patterns, '/') != -1
    4              0.000001   endif
                            
                              " file
    4              0.000063   if !filereadable(fn) | return 0 | endif
    4              0.000007   if !exists('*glob2regpat') | return 1 | endif
                            
    4              0.000014   for p in filter(copy(patterns), 'v:val != "/"')
    4              0.000003     if p[0] == '!'
                                  let [p, verdict] = [p[1:], 0]
    4              0.000001     else
    4              0.000005       let [p, verdict] = [p, 1]
    4              0.000001     endif
    4              0.000019     if fn =~ glob2regpat(p)
    4              0.000002       return verdict
                                endif
                              endfor
                            
                              return 0

FUNCTION  <SNR>126_tsort_impl()
    Defined: ~/.SpaceVim/bundle/dein.vim/autoload/dein/util.vim:683
Called 8 times
Total time:   0.000056
 Self time:   0.000056

count  total (s)   self (s)
    8              0.000015   if empty(a:target) || has_key(a:mark, a:target.name)
                                return
    8              0.000001   endif
                            
    8              0.000007   let a:mark[a:target.name] = 1
    8              0.000005   if has_key(a:target, 'depends')
                                for depend in a:target.depends
                                  call s:tsort_impl(dein#get(depend), a:mark, a:sorted)
                                endfor
    8              0.000001   endif
                            
    8              0.000006   call add(a:sorted, a:target)

FUNCTION  airline#extensions#hunks#get_raw_hunks()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/hunks.vim:104
Called 1383 times
Total time:   0.035158
 Self time:   0.021211

count  total (s)   self (s)
 1383              0.002286   if !exists('b:source_func') || get(b:, 'source_func', '') is# 's:get_hunks_empty'
    1              0.000001     if get(g:, 'loaded_signify') && sy#buffer_is_active()
                                  let b:source_func = 's:get_hunks_signify'
    1              0.000001     elseif exists('*GitGutterGetHunkSummary') && get(g:, 'gitgutter_enabled')
                                  let b:source_func = 's:get_hunks_gitgutter'
    1              0.000001     elseif exists('*changes#GetStats')
                                  let b:source_func = 's:get_hunks_changes'
    1              0.000001     elseif exists('*quickfixsigns#vcsdiff#GetHunkSummary')
                                  let b:source_func = 'quickfixsigns#vcsdiff#GetHunkSummary'
    1              0.000003     elseif exists(':Gitsigns')
    1              0.000001       let b:source_func = 's:get_hunks_gitsigns'
                                elseif s:git2_enabled()
                                  let b:source_func = 's:get_hunks_git2'
                                elseif s:coc_git_enabled()
                                  let b:source_func = 's:get_hunks_coc'
                                else
                                  let b:source_func = 's:get_hunks_empty'
    1              0.000000     endif
 1383              0.000222   endif
 1383   0.020722   0.006775   return {b:source_func}()

FUNCTION  <SNR>241_abbrev()
    Defined: ~/.cache/vimfiles/repos/github.com/Vim-Geek/vim-endwise/plugin/endwise.vim:97
Called 2 times
Total time:   0.000012
 Self time:   0.000012

count  total (s)   self (s)
    2              0.000003   if get(g:, 'endwise_abbreviations', 0) && &buftype =~# '^\%(nowrite\)\=$'
                                for word in split(get(b:, 'endwise_words', ''), ',')
                                  execute 'iabbrev <buffer><script>' word word.'<CR><SID>(endwise-append)<Space><C-U><BS>'
                                endfor
    2              0.000000   endif

FUNCTION  coc#util#get_bufoptions()
    Defined: ~/.cache/vimfiles/repos/github.com/neoclide/coc.nvim_release/autoload/coc/util.vim:489
Called 400 times
Total time:   0.089007
 Self time:   0.033599

count  total (s)   self (s)
  400              0.000624   if !bufloaded(a:bufnr)
                                return v:null
  400              0.000103   endif
  400              0.000435   let bufname = bufname(a:bufnr)
  400              0.000575   let buftype = getbufvar(a:bufnr, '&buftype')
  400              0.003492   let commandline = get(getbufinfo(a:bufnr)[0], 'command', 0) || bufname(a:bufnr) == '[Command Line]'
  400   0.003012   0.001293   let size = coc#util#bufsize(a:bufnr)
  400              0.000281   let lines = v:null
  400              0.001031   if getbufvar(a:bufnr, 'coc_enabled', 1) && (buftype == '' || buftype == 'acwrite' || getbufvar(a:bufnr, 'coc_force_attach', 0)) && size != -2 && size < a:max
  400              0.018233     let lines = getbufline(a:bufnr, 1, '$')
  400              0.000101   endif
  400   0.060312   0.006623   return { 'bufnr': a:bufnr, 'commandline': commandline, 'size': size, 'lines': lines, 'winid': bufwinid(a:bufnr), 'winids': win_findbuf(a:bufnr), 'bufname': bufname, 'buftype': buftype, 'previewwindow': v:false, 'eol': getbufvar(a:bufnr, '&eol'), 'variables': coc#util#variables(a:bufnr), 'filetype': getbufvar(a:bufnr, '&filetype'), 'lisp': getbufvar(a:bufnr, '&lisp'), 'iskeyword': getbufvar(a:bufnr, '&iskeyword'), 'changedtick': getbufvar(a:bufnr, 'changedtick'), 'fullpath': coc#util#get_fullpath(a:bufnr)}

FUNCTION  airline#util#strchars()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/util.vim:131
Called 10 times
Total time:   0.000015
 Self time:   0.000015

count  total (s)   self (s)
   10              0.000004     if s:has_strchars
   10              0.000008       return strchars(a:str)
                                else
                                  return strlen(substitute(a:str, '.', 'a', 'g'))
                                endif

FUNCTION  matchup#delim#set_invert_skip()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup/delim.vim:918
Called 430 times
Total time:   0.000467
 Self time:   0.000467

count  total (s)   self (s)
  430              0.000378   let s:invert_skip = a:val

FUNCTION  airline#builder#get_prev_group()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/builder.vim:37
Called 73 times
Total time:   0.000383
 Self time:   0.000383

count  total (s)   self (s)
   73              0.000047   let x = a:i - 1
   86              0.000044   while x >= 0
   70              0.000061     let group = a:sections[x][0]
   70              0.000057     if group != '' && group != '|'
   57              0.000027       return group
   13              0.000002     endif
   13              0.000006     let x = x - 1
   29              0.000048   endwhile
   16              0.000006   return ''

FUNCTION  airline#extensions#wordcount#apply()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/wordcount.vim:98
Called 3 times
Total time:   0.000062
 Self time:   0.000062

count  total (s)   self (s)
    3              0.000011   let filetypes = get(g:, 'airline#extensions#wordcount#filetypes', ['asciidoc', 'help', 'mail', 'markdown', 'rmd', 'nroff', 'org', 'rst', 'plaintex', 'tex', 'text'])
                              " export current filetypes settings to global namespace
    3              0.000004   let g:airline#extensions#wordcount#filetypes = filetypes
                            
                              " Check if filetype needs testing
    3              0.000003   if did_filetype()
                                " correctly test for compound filetypes (e.g. markdown.pandoc)
    1              0.000002     let ft = substitute(&filetype, '\.', '\\|', 'g')
                            
                                " Select test based on type of "filetypes": new=list, old=string
    1              0.000007     if type(filetypes) == get(v:, 't_list', type([])) ? match(filetypes, '\<'. ft. '\>') > -1 || index(filetypes, 'all') > -1 : match(&filetype, filetypes) > -1
                                  let b:airline_changedtick = -1
                                  call s:update_wordcount(1) " force update: ensures initial worcount exists
    1              0.000001     elseif exists('b:airline_wordcount') " cleanup when filetype is removed
                                  unlet b:airline_wordcount
    1              0.000000     endif
    3              0.000001   endif
                            
    3              0.000004   if exists('b:airline_wordcount')
                                call airline#extensions#prepend_to_section( 'z', '%{airline#extensions#wordcount#get()}')
    3              0.000001   endif

FUNCTION  <SNR>342_update_git_branch()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/branch.vim:87
Called 1380 times
Total time:   0.177377
 Self time:   0.022521

count  total (s)   self (s)
 1380   0.009273   0.004885   call airline#util#ignore_next_focusgain()
 1380   0.006815   0.003436   if airline#util#has_fugitive()
 1380   0.157119   0.010029     call s:config_fugitive_branch()
                              elseif airline#util#has_gina()
                                call s:config_gina_branch()
                              else
                                let s:vcs_config['git'].branch = ''
                                return
 1380              0.000235   endif

FUNCTION  CheckOutline()
    Defined: ~/Workspace/dotfiles/SpaceVim/lib/plugins/neoclide:coc.after.nvim:40
Called 2 times
Total time:   0.000009
 Self time:   0.000009

count  total (s)   self (s)
    2              0.000002   if &filetype ==# 'coctree' && winnr('$') == 1
                                if tabpagenr('$') != 1
                                  close
                                else
                                  bdelete
                                endif
    2              0.000000   endif

FUNCTION  <SNR>501_get_files_with_create_directory()
    Defined: ~/.config/coc/extensions/node_modules/coc-fzf-preview/autoload/fzf_preview/remote/mr.vim:16
Called 3 times
Total time:   0.000586
 Self time:   0.000586

count  total (s)   self (s)
    3              0.000021   if !isdirectory(g:fzf_preview_cache_directory)
                                call mkdir(g:fzf_preview_cache_directory, 'p')
    3              0.000001   endif
                            
    3              0.000001   try
    3              0.000551     let files = readfile(a:cache_path)
                              catch
                                let files = []
    3              0.000001   endtry
                            
    3              0.000002   return files

FUNCTION  <SNR>342_update_branch()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/branch.vim:183
Called 1380 times
Total time:   0.243772
 Self time:   0.037259

count  total (s)   self (s)
 4140              0.003570   for vcs in keys(s:vcs_config)
 2760   0.218954   0.012441     call {s:vcs_config[vcs].update_branch}()
 2760              0.004192     if b:buffer_vcs_config[vcs].branch != s:vcs_config[vcs].branch
    1              0.000001       let b:buffer_vcs_config[vcs].branch = s:vcs_config[vcs].branch
    1              0.000001       unlet! b:airline_head
 2760              0.000573     endif
 4140              0.007857   endfor

FUNCTION  CursorHoldTimer()
    Defined: ~/.cache/vimfiles/repos/github.com/antoinemadec/FixCursorHold.nvim/plugin/fix_cursorhold_nvim.vim:37
Called 395 times
Total time:   0.002476
 Self time:   0.002476

count  total (s)   self (s)
  395              0.000760   call timer_stop(g:fix_cursorhold_nvim_timer)
  395              0.000331   if mode() == 'n'
  395              0.000992     let g:fix_cursorhold_nvim_timer = timer_start(g:cursorhold_updatetime, 'CursorHold_Cb')
  395              0.000095   endif

FUNCTION  airline#async#nvim_vcs_clean()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/async.vim:305
Called 2 times
Total time:   0.000430
 Self time:   0.000419

count  total (s)   self (s)
    2   0.000029   0.000022     let config = { 'buf': '', 'vcs': a:vcs, 'file': a:file, 'cwd': s:valid_dir(fnamemodify(a:file, ':p:h')), 'on_stdout': function('s:nvim_output_handler'), 'on_stderr': function('s:nvim_output_handler'), 'on_exit': function('s:on_exit_clean')}
    2              0.000002     if g:airline#init#is_windows && &shell =~ 'cmd\|powershell'
                                  let cmd = a:cmd
    2              0.000000     else
    2              0.000003       let cmd = [&shell, &shellcmdflag, a:cmd]
    2              0.000000     endif
                            
    2              0.000002     if !has_key(s:clean_jobs, a:vcs)
    1              0.000001       let s:clean_jobs[a:vcs] = {}
    2              0.000000     endif
    2              0.000002     if has_key(s:clean_jobs[a:vcs], a:file)
                                  " still running
    1              0.000000       return
                                  " jobs dict should be cleaned on exit, so not needed here
                                  " call remove(s:clean_jobs[a:vcs], a:file)
    1              0.000000     endif
    1              0.000376     let id = jobstart(cmd, config)
    1   0.000009   0.000005     call s:set_clean_jobs_variable(a:vcs, a:file, id)

FUNCTION  <SNR>535_valid_dir()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/async.vim:50
Called 4 times
Total time:   0.000017
 Self time:   0.000017

count  total (s)   self (s)
    4              0.000011   if empty(a:dir) || !isdirectory(a:dir)
                                return getcwd()
    4              0.000001   endif
    4              0.000002   return a:dir

FUNCTION  airline#statusline()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline.vim:218
Called 1384 times
Total time:   0.013540
 Self time:   0.013540

count  total (s)   self (s)
 1384              0.006272   if has_key(s:contexts, a:winnr)
 1384              0.005919     return '%{airline#check_mode('.a:winnr.')}'.s:contexts[a:winnr].line
                              endif
                              " in rare circumstances this happens...see #276
                              return ''

FUNCTION  <SNR>533_parser_delim_new()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup/delim.vim:527
Called 37 times
Total time:   0.011714
 Self time:   0.011003

count  total (s)   self (s)
   37              0.000031   let l:cursorpos = a:opts.cursorpos
   37              0.000016   let l:found = 0
                            
   37   0.000161   0.000133   let l:sides = matchup#loader#sidedict()[a:opts.side]
   37              0.000042   let l:rebrs = b:matchup_delim_lists[a:opts.type].regex_capture
                            
                              " use b:match_ignorecase
   37              0.000041   let l:ic = get(b:, 'match_ignorecase', 0) ? '\c' : '\C'
                            
                              " loop through all (index, side) pairs,
   37              0.000027   let l:ns = len(l:sides)
   37              0.000015   let l:found = 0
  333              0.000147   for l:i in range(len(l:rebrs)*l:ns)
  333              0.000252     let l:side = l:sides[ l:i % l:ns ]
                            
  333              0.000148     if l:side ==# 'mid'
  111              0.000098       let l:res = l:rebrs[l:i / l:ns].mid_list
  222              0.000085       if empty(l:res) | continue | end
  222              0.000043     else
  222              0.000255       let l:res = [ l:rebrs[l:i / l:ns][l:side] ]
  407              0.000186       if empty(l:res[0]) | continue | end
  222              0.000037     endif
                            
                                " if pattern may contain \zs, extra processing is required
  222              0.000201     let l:extra_info = l:rebrs[l:i / l:ns].extra_info
  222              0.000208     let l:has_zs = get(l:extra_info, 'has_zs', 0)
                            
  222              0.000083     let l:mid_id = 0
  407              0.000165     for l:re in l:res
  222              0.000100       let l:mid_id += 1
                            
                                  " check whether hlend needs to be handled
  222              0.000228       let l:id = l:side ==# 'mid' ? l:mid_id : l:side ==# 'open' ? 0 : -1
  222              0.000248       let l:extra_entry = l:rebrs[l:i / l:ns].extra_list[l:id]
  222              0.000197       let l:has_hlend = has_key(l:extra_entry, 'hlend')
                            
  222              0.000152       if l:has_hlend && get(a:opts, 'highlighting', 0)
                                    let l:re = s:process_hlend(l:re, l:cursorpos)
  222              0.000052       endif
                            
                                  " prepend the column number and append the cursor column
                                  " to anchor the match; we don't use {start} for matchlist
                                  " because there may be zero-width look behinds
  222   0.001444   0.000761       let l:re_anchored = l:ic . s:anchor_regex(l:re, a:cnum, l:has_zs)
                            
                                  " for current we want the first match which the cursor is inside
  222              0.000115       if a:opts.direction ==# 'current'
  222              0.000241         let l:re_anchored .= '\%>'.(l:cursorpos).'c'
  222              0.000042       endif
                            
  222              0.000483       let l:matches = matchlist(getline(a:lnum), l:re_anchored)
  407              0.000180       if empty(l:matches) | continue | endif
                            
                                  " reject matches which the cursor is outside of
                                  " this matters only for \ze
   37              0.000065       if !l:has_hlend && a:opts.direction ==# 'current' && a:cnum + strlen(l:matches[0]) <= l:cursorpos
                                    continue
   37              0.000005       endif
                            
                                  " if pattern contains \zs we need to re-check the starting column
   37              0.000037       if l:has_zs && match(getline(a:lnum), l:re_anchored) != a:cnum-1
                                    continue
   37              0.000005       endif
                            
                                  " handle syntax check- currently used for 'same' matches
   37              0.000024       if has_key(l:extra_entry, 'syn')
                                    let [l:pat; l:args] = split(l:extra_entry.syn, ';')
                                    let l:offs = str2nr(get(l:args, 0, 0))
                                    let l:invert = 0
                                    if l:pat[0] ==? '!'
                                      let l:invert = 1
                                      let l:pat = l:pat[1:]
                                    endif
                                    let l:res = matchup#util#in_synstack( l:pat, a:lnum, a:cnum + l:offs)
                                    if l:invert && l:res || !l:invert && !l:res
                                      continue
                                    endif
   37              0.000005       endif
                            
   37              0.000016       let l:found = 1
   37              0.000008       break
  222              0.000050     endfor
                            
  407              0.000161     if !l:found | continue | endif
                            
   37              0.000008     break
   37              0.000061   endfor
                            
   37              0.000013   if !l:found
                                return {}
   37              0.000007   endif
                            
   37              0.000025   let l:match = l:matches[0]
                            
   37              0.000037   let l:list = b:matchup_delim_lists[a:opts.type]
   37              0.000039   let l:thisregex  = l:list.regex[l:i / l:ns]
   37              0.000033   let l:thisrecap = l:list.regex_capture[l:i / l:ns]
                            
   37              0.000021   let l:augment = {}
                            
                              " these are the capture groups indexed by their 'open' id
   37              0.000019   let l:groups = {}
   37              0.000013   let l:id = 0
                            
   37              0.000017   if l:side ==# 'open'
   37              0.000043     for l:br in keys(l:thisrecap.need_grp)
                                  if empty(l:matches[l:br]) | continue | endif
                                  let l:groups[l:br] = l:matches[l:br]
   37              0.000012     endfor
                              else
                                let l:id = (l:side ==# 'close') ? len(l:thisrecap.mid_list)+1 : l:mid_id
                            
                                " groups here must be renumbered to match the open pattern
                                if has_key(l:thisrecap.grp_renu, l:id)
                                  for [l:br, l:to] in items(l:thisrecap.grp_renu[l:id])
                                    let l:groups[l:to] = l:matches[l:br]
                                  endfor
                                  " let l:groups[0] = l:matches[0]
                                endif
                            
                                " fill in augment pattern
                                " TODO all the augment patterns should match,
                                " but checking might be too slow
                                if has_key(l:thisrecap.aug_comp, l:id)
                                  let l:aug = l:thisrecap.aug_comp[l:id][0]
                                  let l:augment.str = matchup#delim#fill_backrefs( l:aug.str, l:groups, 0)
                                  let l:augment.unresolved = deepcopy(l:aug.outputmap)
                                endif
   37              0.000007   endif
                            
   37              0.000244   let l:result = { 'type'         : 'delim_tex', 'match'        : l:match, 'augment'      : l:augment, 'groups'       : l:groups, 'side'         : l:side, 'class'        : [(l:i / l:ns), l:id], 'get_matching' : s:engines.classic.get_matching, 'regexone'     : l:thisregex, 'regextwo'     : l:thisrecap, 'midmap'       : get(l:list, 'midmap', {}), 'highlighting' : get(a:opts, 'highlighting', 0),}
                            
   37              0.000016   return l:result

FUNCTION  coc#highlight#clear_highlight()
    Defined: ~/.cache/vimfiles/repos/github.com/neoclide/coc.nvim_release/autoload/coc/highlight.vim:50
Called 396 times
Total time:   0.011565
 Self time:   0.001980

count  total (s)   self (s)
  396   0.011438   0.001853   call s:call('clear_highlights', a:000)

FUNCTION  coc#util#win32unix_to_node()
    Defined: ~/.cache/vimfiles/repos/github.com/neoclide/coc.nvim_release/autoload/coc/util.vim:632
Called 409 times
Total time:   0.002611
 Self time:   0.002611

count  total (s)   self (s)
  409              0.000372   if s:is_win32unix
                                let fullpath = coc#util#fix_home(a:filepath)
                                if strpart(fullpath, 0, s:win32unix_prefix_len) ==# s:win32unix_prefix
                                  let part = strpart(fullpath, s:win32unix_prefix_len)
                                  return toupper(part[0]) . ':' . substitute(part[1:], '/', '\', 'g')
                                endif
  409              0.000066   endif
  409              0.000214   return a:filepath

FUNCTION  airline#extensions#apply()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions.vim:72
Called 8 times
Total time:   0.000499
 Self time:   0.000277

count  total (s)   self (s)
    8              0.000020   let filetype_overrides = get(s:, 'filetype_overrides', {})
    8              0.000049   call extend(filetype_overrides, get(g:, 'airline_filetype_overrides', {}), 'force')
                            
    8   0.000256   0.000035   if s:is_excluded_window()
                                return -1
    8              0.000002   endif
                            
    8              0.000006   if &buftype == 'terminal'
                                let w:airline_section_x = ''
                                let w:airline_section_y = ''
    8              0.000002   endif
                            
    8              0.000011   if &previewwindow && empty(get(w:, 'airline_section_a', ''))
                                let w:airline_section_a = 'Preview'
                                let w:airline_section_b = ''
                                let w:airline_section_c = bufname(winbufnr(winnr()))
    8              0.000002   endif
                            
    8              0.000018   if has_key(filetype_overrides, &ft) && ((&filetype == 'help' && &buftype == 'help') || &filetype !~ 'help')
                                " for help files only override it, if the buftype is also of type 'help',
                                " else it would trigger when editing Vim help files
                                let args = filetype_overrides[&ft]
                                call airline#extensions#apply_left_override(args[0], args[1])
    8              0.000002   endif
                            
    8              0.000005   if &buftype == 'help'
                                let w:airline_section_x = ''
                                let w:airline_section_y = ''
                                let w:airline_render_right = 1
    8              0.000002   endif
                            
    8              0.000015   for item in items(s:filetype_regex_overrides)
                                if match(&ft, item[0]) >= 0
                                  call airline#extensions#apply_left_override(item[1][0], item[1][1])
                                endif
    8              0.000003   endfor

FUNCTION  coc#highlight#match_ranges()
    Defined: ~/.cache/vimfiles/repos/github.com/neoclide/coc.nvim_release/autoload/coc/highlight.vim:137
Called 3 times
Total time:   0.000165
 Self time:   0.000165

count  total (s)   self (s)
    3              0.000003   if s:is_vim
                                return coc#vim9#Match_ranges(a:winid, a:bufnr, a:ranges, a:hlGroup, a:priority)
    3              0.000001   endif
    3              0.000154   return v:lua.require('coc.highlight').match_ranges(a:winid, a:bufnr, a:ranges, a:hlGroup, a:priority)

FUNCTION  airline#highlighter#get_highlight()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/highlighter.vim:68
Called 226 times
Total time:   0.001805
 Self time:   0.001587

count  total (s)   self (s)
                                " only check for the cterm reverse attribute
                                " TODO: do we need to check all modes (gui, term, as well)?
  226              0.000483     let reverse = synIDattr(synIDtrans(hlID(a:group)), 'reverse', 'cterm')
  226              0.000376     if get(g:, 'airline_highlighting_cache', 0) && has_key(s:hl_groups, a:group)
  220              0.000179       let res = s:hl_groups[a:group]
  220              0.000246       return reverse ? [ res[1], res[0], res[3], res[2], res[4] ] : res
    6              0.000001     else
    6   0.000077   0.000019       let ctermfg = s:get_syn(a:group, 'fg', 'cterm')
    6   0.000064   0.000017       let ctermbg = s:get_syn(a:group, 'bg', 'cterm')
    6   0.000065   0.000016       let guifg = s:get_syn(a:group, 'fg', 'gui')
    6   0.000061   0.000016       let guibg = s:get_syn(a:group, 'bg', 'gui')
    6              0.000009       let bold = synIDattr(synIDtrans(hlID(a:group)), 'bold')
    6              0.000003       if reverse
                                    let res = s:get_array(guibg, guifg, ctermbg, ctermfg, bold ? ['bold'] : a:000)
    6              0.000002       else
    6   0.000046   0.000027         let res = s:get_array(guifg, guibg, ctermfg, ctermbg, bold ? ['bold'] : a:000)
    6              0.000001       endif
    6              0.000001     endif
    6              0.000007     let s:hl_groups[a:group] = res
    6              0.000002     return res

FUNCTION  airline#util#shorten()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/util.vim:64
Called 5523 times
Total time:   0.058691
 Self time:   0.041932

count  total (s)   self (s)
 5523   0.036345   0.019586     if airline#util#winwidth() < a:winwidth && len(split(a:text, '\zs')) > a:minwidth
                                  if get(a:000, 0, 0)
                                    " shorten from tail
                                    return '…'.matchstr(a:text, '.\{'.a:minwidth.'}$')
                                  else
                                    " shorten from beginning of string
                                    return matchstr(a:text, '^.\{'.a:minwidth.'}').'…'
                                  endif
 5523              0.001111     else
 5523              0.002107       return a:text
                                endif

FUNCTION  <SNR>520_init_delim_skip()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup/loader.vim:697
Called 4 times
Total time:   0.000013
 Self time:   0.000013

count  total (s)   self (s)
    4              0.000006   let l:skip = get(b:, 'match_skip', '')
    4              0.000006   if empty(l:skip) | return '' | endif
                            
                              " s:foo becomes (current syntax item) =~ foo
                              " S:foo becomes (current syntax item) !~ foo
                              " r:foo becomes (line before cursor) =~ foo
                              " R:foo becomes (line before cursor) !~ foo
                              let l:cursyn = "synIDattr(synID(s:effline('.'),s:effcol('.'),1),'name')"
                              let l:preline = "strpart(s:geteffline('.'),0,s:effcol('.'))"
                            
                              if l:skip =~# '^[sSrR]:'
                                let l:syn = strpart(l:skip, 2)
                            
                                let l:skip = { 's': l:cursyn."=~?'".l:syn."'", 'S': l:cursyn."!~?'".l:syn."'", 'r': l:preline."=~?'".l:syn."'", 'R': l:preline."!~?'".l:syn."'",}[l:skip[0]]
                              endif
                            
                              for [l:pat, l:str] in [ [ '\<col\ze(', 's:effcol'   ], [ '\<line\ze(', 's:effline' ], [ '\<getline\ze(', 's:geteffline' ],]
                                let l:skip = substitute(l:skip, l:pat, l:str, 'g')
                              endfor
                            
                              return l:skip

FUNCTION  airline#highlighter#highlight_modified_inactive()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/highlighter.vim:212
Called 1 time
Total time:   0.000202
 Self time:   0.000014

count  total (s)   self (s)
    1              0.000001     if getbufvar(a:bufnr, '&modified')
                                  let colors = exists('g:airline#themes#{g:airline_theme}#palette.inactive_modified.airline_c') ? g:airline#themes#{g:airline_theme}#palette.inactive_modified.airline_c : []
    1              0.000000     else
    1              0.000004       let colors = exists('g:airline#themes#{g:airline_theme}#palette.inactive.airline_c') ? g:airline#themes#{g:airline_theme}#palette.inactive.airline_c : []
    1              0.000000     endif
                            
    1              0.000001     if !empty(colors)
    1   0.000192   0.000005       call airline#highlighter#exec('airline_c'.(a:bufnr).'_inactive', colors)
    1              0.000000     endif

FUNCTION  <SNR>387_evaluate_tabline()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/tabline/builder.vim:209
Called 10 times
Total time:   0.005019
 Self time:   0.000178

count  total (s)   self (s)
   10              0.000006   let tabline = a:tabline
   10   0.004885   0.000044   let tabline = substitute(tabline, '%{\([^}]\+\)}', '\=eval(submatch(1))', 'g')
   10              0.000033   let tabline = substitute(tabline, '%#[^#]\+#', '', 'g')
   10              0.000022   let tabline = substitute(tabline, '%(\([^)]\+\)%)', '\1', 'g')
   10              0.000015   let tabline = substitute(tabline, '%\d\+[TX]', '', 'g')
   10              0.000012   let tabline = substitute(tabline, '%=', '', 'g')
   10              0.000012   let tabline = substitute(tabline, '%\d*\*', '', 'g')
   10              0.000009   if has('tablineat')
   10              0.000013     let tabline = substitute(tabline, '%@[^@]\+@', '', 'g')
   10              0.000002   endif
   10              0.000004   return tabline

FUNCTION  244()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/tabline/builder.vim:96
Called 2 times
Total time:   0.008130
 Self time:   0.000213

count  total (s)   self (s)
    2              0.000003   if has_key(self, '_left_position') && self._first_title <= self._last_title
    2   0.001129   0.000011     let self._remaining_space = &columns - s:tabline_evaluated_length(self._build())
                            
    2              0.000003     let center_active = get(g:, 'airline#extensions#tabline#center_active', 0)
                            
    2   0.000043   0.000007     let sep_size = s:tabline_evaluated_length(self._context.left_sep)
    2   0.000041   0.000007     let alt_sep_size = s:tabline_evaluated_length(self._context.left_alt_sep)
                            
    2   0.000015   0.000007     let outer_left_group = airline#builder#get_prev_group(self._sections, self._left_position)
    2   0.000021   0.000007     let outer_right_group = airline#builder#get_next_group(self._sections, self._right_position)
                            
    2              0.000004     let overflow_marker = get(g:, 'airline#extensions#tabline#overflow_marker', g:airline_symbols.ellipsis)
    2   0.000041   0.000007     let overflow_marker_size = s:tabline_evaluated_length(overflow_marker)
                                " Allow space for the markers before we begin filling in titles.
    2              0.000001     if self._left_title > self._first_title
                                  let self._remaining_space -= overflow_marker_size + s:get_separator_change(self.overflow_group, "", outer_left_group, sep_size, alt_sep_size)
    2              0.000000     endif
    2              0.000001     if self._left_title < self._last_title
                                  let self._remaining_space -= overflow_marker_size + s:get_separator_change(self.overflow_group, "", outer_right_group, sep_size, alt_sep_size)
    2              0.000000     endif
                            
                                " Add the current title
    2   0.000070   0.000029     let group = self.get_group(self._left_title)
    2              0.000001     if self._left_title == self._first_title
    2   0.000037   0.000009       let sep_change = s:get_separator_change(group, "", outer_left_group, sep_size, alt_sep_size)
                                else
                                  let sep_change = s:get_separator_change(group, "", self.overflow_group, sep_size, alt_sep_size)
    2              0.000000     endif
    2              0.000001     if self._left_title == self._last_title
    2   0.000079   0.000008       let sep_change += s:get_separator_change(group, "", outer_right_group, sep_size, alt_sep_size)
                                else
                                  let sep_change += s:get_separator_change(group, "", self.overflow_group, sep_size, alt_sep_size)
    2              0.000000     endif
    2              0.000001     let left_group = group
    2              0.000001     let right_group = group
    2   0.005113   0.000006     let self._left_title -= self.try_insert_title(self._left_title, group, self._left_position, sep_change, 1)
                            
    2              0.000002     if get(g:, 'airline#extensions#tabline#current_first', 0)
                                  " always have current title first
                                  let self._left_position += 1
    2              0.000000     endif
                            
    2              0.000002     if !center_active && self._right_title <= self._last_title
                                  " Add the title to the right
                                  let group = self.get_group(self._right_title)
                                  if self._right_title == self._last_title
                                    let sep_change = s:get_separator_change_with_end(group, right_group, outer_right_group, self.overflow_group, sep_size, alt_sep_size) - overflow_marker_size
                                  else
                                    let sep_change = s:get_separator_change(group, right_group, self.overflow_group, sep_size, alt_sep_size)
                                  endif
                                  let right_group = group
                                  let self._right_title += self.try_insert_title(self._right_title, group, self._right_position, sep_change, 1)
    2              0.000000     endif
                            
    2              0.000002     while self._remaining_space > 0
    2              0.000001       let done = 0
    2              0.000001       if self._left_title >= self._first_title
                                    " Insert next title to the left
                                    let group = self.get_group(self._left_title)
                                    if self._left_title == self._first_title
                                      let sep_change = s:get_separator_change_with_end(group, left_group, outer_left_group, self.overflow_group, sep_size, alt_sep_size) - overflow_marker_size
                                    else
                                      let sep_change = s:get_separator_change(group, left_group, self.overflow_group, sep_size, alt_sep_size)
                                    endif
                                    let left_group = group
                                    let done = self.try_insert_title(self._left_title, group, self._left_position, sep_change, 0)
                                    let self._left_title -= done
    2              0.000000       endif
                                  " If center_active is set, this |if| operates as an independent |if|,
                                  " otherwise as an |elif|.
    2              0.000002       if self._right_title <= self._last_title && (center_active || !done)
                                    " Insert next title to the right
                                    let group = self.get_group(self._right_title)
                                    if self._right_title == self._last_title
                                      let sep_change = s:get_separator_change_with_end(group, right_group, outer_right_group, self.overflow_group, sep_size, alt_sep_size) - overflow_marker_size
                                    else
                                      let sep_change = s:get_separator_change(group, right_group, self.overflow_group, sep_size, alt_sep_size)
                                    endif
                                    let right_group = group
                                    let done = self.try_insert_title(self._right_title, group, self._right_position, sep_change, 0)
                                    let self._right_title += done
    2              0.000000       endif
    2              0.000001       if !done
    2              0.000001         break
                                  endif
    2              0.000002     endwhile
                            
    2              0.000001     if self._left_title >= self._first_title
                                  if get(g:, 'airline#extensions#tabline#current_first', 0)
                                    let self._left_position -= 1
                                  endif
                                  call self.insert_section(self.overflow_group, overflow_marker, self._left_position)
                                  let self._right_position += 1
    2              0.000000     endif
                            
    2              0.000001     if self._right_title <= self._last_title
                                  call self.insert_section(self.overflow_group, overflow_marker, self._right_position)
    2              0.000000     endif
    2              0.000000   endif
                            
    2   0.001429   0.000003   return self._build()

FUNCTION  airline#extensions#branch#get_head()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/branch.vim:318
Called 1380 times
Total time:   0.439699
 Self time:   0.027632

count  total (s)   self (s)
 1380   0.404984   0.009606   let head = airline#extensions#branch#head()
 1380   0.006092   0.004036   let winwidth = get(airline#parts#get('branch'), 'minwidth', 120)
 1380              0.001921   let minwidth = empty(get(b:, 'airline_hunks', '')) ? 14 : 7
 1380   0.018585   0.003953   let head = airline#util#shorten(head, winwidth, minwidth)
 1380              0.002518   let symbol = get(g:, 'airline#extensions#branch#symbol', g:airline_symbols.branch)
 1380              0.004547   return empty(head) ? get(g:, 'airline#extensions#branch#empty_message', '') : printf('%s%s', empty(symbol) ? '' : symbol.(g:airline_symbols.space), head)

FUNCTION  <SNR>360_get_accented_line()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/builder.vim:163
Called 49 times
Total time:   0.001035
 Self time:   0.001035

count  total (s)   self (s)
   49              0.000029   if a:self._context.active
                                " active window
   32              0.000018     let contents = []
   32              0.000082     let content_parts = split(a:contents, '__accent')
   80              0.000045     for cpart in content_parts
   48              0.000117       let accent = matchstr(cpart, '_\zs[^#]*\ze')
   48              0.000047       call add(contents, cpart)
   80              0.000065     endfor
   32              0.000048     let line = join(contents, a:group)
   32              0.000088     let line = substitute(line, '__restore__', a:group, 'g')
   17              0.000005   else
                                " inactive window
   17              0.000117     let line = substitute(a:contents, '%#__accent[^#]*#', '', 'g')
   17              0.000058     let line = substitute(line, '%#__restore__#', '', 'g')
   49              0.000012   endif
   49              0.000023   return line

FUNCTION  hexokinase#highlighters#foregroundfull#highlightv2()
    Defined: ~/.cache/vimfiles/repos/github.com/RRethy/vim-hexokinase/autoload/hexokinase/highlighters/foregroundfull.vim:34
Called 2 times
Total time:   0.000020
 Self time:   0.000020

count  total (s)   self (s)
    2              0.000003     for it in getbufvar(a:bufnr, 'hexokinase_colours', [])
                                    let it['hlname'] = hexokinase#utils#create_fg_hl(it.hex)
                                    if s:isNvim040
                                        call nvim_buf_add_highlight(     a:bufnr,     s:namespace,     it.hlname,     str2nr(it.lnum)-1,     str2nr(it.start)-1,     str2nr(it.end) )
                                    else
                                        let it['positions'] = [[it.lnum, it.start, it.end - it.start + 1]]
                                        let it['fgfull_check'] = 1
                                    endif
    2              0.000001     endfor
                            
    2              0.000002     if a:bufnr == bufnr('%') && !s:isNvim040
                                    call s:showhl()
    2              0.000000     endif

FUNCTION  <SNR>518_init_option()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup.vim:90
Called 40 times
Total time:   0.000075
 Self time:   0.000075

count  total (s)   self (s)
   40              0.000030   if !has_key(g:, a:option)
   36              0.000030     let g:[a:option] = a:default
   40              0.000007   endif

FUNCTION  <SNR>236_current_file()
    Defined: ~/.cache/vimfiles/repos/github.com/airblade/vim-rooter/plugin/rooter.vim:255
Called 5 times
Total time:   0.000098
 Self time:   0.000098

count  total (s)   self (s)
    5              0.000059   let fn = expand('%:p', 1)
    5              0.000021   if fn =~ 'NERD_tree_\d\+$' | let fn = b:NERDTree.root.path.str().'/' | endif
    5              0.000007   if fn[:5] == 'oil://' | let fn = fn[5:] | endif
    5              0.000006   if g:rooter_resolve_links | let fn = resolve(fn) | endif
    5              0.000002   return fn

FUNCTION  FugitiveParse()
    Defined: ~/.cache/vimfiles/repos/github.com/tpope/vim-fugitive/plugin/fugitive.vim:89
Called 2 times
Total time:   0.000013
 Self time:   0.000011

count  total (s)   self (s)
    2   0.000008   0.000006   let path = s:Slash(a:0 ? a:1 : @%)
    2              0.000003   if path !~# '^fugitive://'
    2              0.000001     return ['', '']
                              endif
                              let [rev, dir] = fugitive#Parse(path)
                              if !empty(dir)
                                return [rev, dir]
                              endif
                              throw 'fugitive: invalid Fugitive URL ' . path

FUNCTION  matchup#pos#get_cursor()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup/pos.vim:17
Called 1607 times
Total time:   0.001479
 Self time:   0.001479

count  total (s)   self (s)
 1607              0.001196     return getcurpos()

FUNCTION  <SNR>518_init_modules()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup.vim:96
Called 1 time
Total time:   0.005292
 Self time:   0.001461

count  total (s)   self (s)
    3              0.000002   for l:mod in [ 'loader', 'matchparen' ]
    2              0.000003     if !get(g:, 'matchup_'.l:mod.'_enabled', 1)
                                  continue
    2              0.000000     endif
    2   0.000007   0.000004     call matchup#perf#tic('loading_module')
    2   0.004887   0.001421     call matchup#{l:mod}#init_module()
    2   0.000031   0.000006     call matchup#perf#toc('loading_module', l:mod)
    3              0.000001   endfor
                            
    1   0.000162   0.000004   call s:motion_init_module()
    1   0.000061   0.000003   call s:text_obj_init_module()
    1   0.000034   0.000003   call s:misc_init_module()
    1   0.000038   0.000003   call s:surround_init_module()
    1   0.000009   0.000003   call s:where_init_module()
    1   0.000051   0.000003   call s:treesitter_init_module()

FUNCTION  airline#util#prepend()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/util.vim:99
Called 11040 times
Total time:   0.025017
 Self time:   0.025017

count  total (s)   self (s)
11040              0.008050     if a:minwidth > 0 && airline#util#winwidth() < a:minwidth
                                  return ''
11040              0.001725     endif
11040              0.010320     return empty(a:text) ? '' : a:text.s:spc.g:airline_right_alt_sep.s:spc

FUNCTION  matchup#init()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup.vim:12
Called 1 time
Total time:   0.008057
 Self time:   0.000824

count  total (s)   self (s)
    1   0.001606   0.000811   call matchup#perf#tic('loading')
                            
    1   0.000224   0.000004   call s:init_options()
    1   0.005294   0.000003   call s:init_modules()
    1   0.000918   0.000003   call s:init_default_mappings()
                            
    1   0.000015   0.000003   call matchup#perf#toc('loading', 'init_done')

FUNCTION  airline#extensions#tabline#buflist#invalidate()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/tabline/buflist.vim:6
Called 5 times
Total time:   0.000007
 Self time:   0.000007

count  total (s)   self (s)
    5              0.000005   unlet! s:current_buffer_list

FUNCTION  <SNR>129_source_plugin()
    Defined: ~/.SpaceVim/bundle/dein.vim/autoload/dein/autoload.vim:282
Called 4 times
Total time:   0.002167
 Self time:   0.000442

count  total (s)   self (s)
    4              0.000009   if a:plugin.sourced || index(a:sourced, a:plugin) >= 0 || (has_key(a:plugin, 'if') && !eval(a:plugin.if))
                                return
    4              0.000001   endif
                            
    4              0.000004   call insert(a:sourced, a:plugin)
                            
    4              0.000002   let index = a:index
                            
                              " Note: on_source must sourced after depends
    4   0.001983   0.000272   for on_source in filter(dein#util#_get_lazy_plugins(), { _, val -> index(get(val, 'on_source', []), a:plugin.name) >= 0 })
                                if s:source_plugin(a:rtps, index, on_source, a:sourced)
                                  let index += 1
                                endif
    4              0.000002   endfor
                            
                              " Load dependencies
    4              0.000004   for name in get(a:plugin, 'depends', [])
                                if !has_key(g:dein#_plugins, name)
                                  call dein#util#_error(printf( 'Plugin name "%s" is not found.', name))
                                  continue
                                endif
                            
                                if !a:plugin.lazy && g:dein#_plugins[name].lazy
                                  call dein#util#_error(printf( 'Not lazy plugin "%s" depends lazy "%s" plugin.', a:plugin.name, name))
                                  continue
                                endif
                            
                                if s:source_plugin(a:rtps, index, g:dein#_plugins[name], a:sourced)
                                  let index += 1
                                endif
    4              0.000002   endfor
                            
    4              0.000003   let a:plugin.sourced = 1
                            
    4              0.000003   if has_key(a:plugin, 'dummy_commands')
                                for command in a:plugin.dummy_commands
                                  silent! execute 'delcommand' command[0]
                                endfor
                                let a:plugin.dummy_commands = []
    4              0.000001   endif
                            
    4              0.000003   if has_key(a:plugin, 'dummy_mappings')
                                for map in a:plugin.dummy_mappings
                                  silent! execute map[0].'unmap' map[1]
                                endfor
                                let a:plugin.dummy_mappings = []
    4              0.000001   endif
                            
    4              0.000004   if !a:plugin.merged || get(a:plugin, 'local', 0)
    4              0.000006     call insert(a:rtps, a:plugin.rtp, index)
    4              0.000040     if isdirectory(a:plugin.rtp.'/after')
    1   0.000018   0.000003       call dein#util#_add_after(a:rtps, a:plugin.rtp.'/after')
    4              0.000001     endif
    4              0.000001   endif
                            
    4              0.000007   if get(g:, 'dein#lazy_rplugins', v:false) && !g:dein#_loaded_rplugins && isdirectory(a:plugin.rtp.'/rplugin')
                                " Enable remote plugin
                                unlet! g:loaded_remote_plugins
                            
                                runtime! plugin/rplugin.vim
                            
                                let g:dein#_loaded_rplugins = v:true
    4              0.000001   endif

FUNCTION  <SNR>261_append()
    Defined: ~/.SpaceVim/bundle/neomru.vim/plugin/neomru.vim:32
Called 6 times
Total time:   0.001429
 Self time:   0.000024

count  total (s)   self (s)
    6              0.000012   if bufnr('%') != expand('<abuf>') || a:path == ''
    3              0.000001     return
    3              0.000001   endif
                            
    3   0.001411   0.000007   call neomru#_append()

FUNCTION  <SNR>533_anchor_regex()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup/delim.vim:959
Called 259 times
Total time:   0.000809
 Self time:   0.000809

count  total (s)   self (s)
  259              0.000095   if a:method
                                " trick to re-match at a particular column
                                " handles the case where pattern contains \ze, \zs, and assertions
                                " but doesn't work with overlapping matches and is possibly slower
                                return '\%<'.(a:cnum+1).'c\%('.a:re.'\)\%>'.(a:cnum).'c'
  259              0.000052   else
                                " fails to match with \zs
  259              0.000264     return '\%'.(a:cnum).'c\%('.a:re.'\)'
                              endif

FUNCTION  <SNR>68_SelectFlow()
    Defined: ~/Workspace/dotfiles/SpaceVim/ftdetect/flow.vim:3
Called 2 times
Total time:   0.000007
 Self time:   0.000007

count  total (s)   self (s)
                              " if getline(1) =~# '^#!.*/bin/\%(env\s\+\)\?node\>' || getline(7) =~# ''
    2              0.000004   if getline(7) ==# ' * @flow' || getline(1) ==# '// @flow'
                                set ft=flow
    2              0.000000   endif

FUNCTION  coc#vtext#set()
    Defined: ~/.cache/vimfiles/repos/github.com/neoclide/coc.nvim_release/autoload/coc/vtext.vim:16
Called 1 time
Total time:   0.000543
 Self time:   0.000543

count  total (s)   self (s)
    1              0.000001   try
    1              0.000001     if s:is_vim
                                  call coc#vim9#Set_virtual_texts(a:bufnr, a:ns, a:items, a:indent, a:priority)
    1              0.000000     else
    1              0.000534       call v:lua.require('coc.vtext').set(a:bufnr, a:ns, a:items, a:indent, a:priority)
    1              0.000001     endif
                              catch /.*/
                                call coc#compat#send_error('coc#vtext#set', s:is_vim)
    1              0.000001   endtry

FUNCTION  <SNR>296_option_init()
    Defined: ~/.cache/vimfiles/repos/github.com/Raimondi/delimitMate/plugin/delimitMate.vim:31
Called 69 times
Total time:   0.001321
 Self time:   0.000645

count  total (s)   self (s)
   69              0.000067   let opt_name = "delimitMate_" . a:name
                              " Find value to use.
   69              0.000109   if !has_key(b:, opt_name) && !has_key(g:, opt_name)
   48              0.000027     let value = a:default
   21              0.000017   elseif has_key(b:, opt_name)
                                let value = b:[opt_name]
   21              0.000005   else
   21              0.000018     let value = g:[opt_name]
   69              0.000013   endif
   69   0.000927   0.000251   call s:set(a:name, value)

FUNCTION  <SNR>535_nvim_output_handler()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/async.vim:232
Called 5 times
Total time:   0.000043
 Self time:   0.000043

count  total (s)   self (s)
    5              0.000019     if a:event == 'stdout' || a:event == 'stderr'
    5              0.000018       let self.buf .=  join(a:data)
    5              0.000002     endif

FUNCTION  airline#extensions#tabline#builder#new()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/tabline/builder.vim:227
Called 2 times
Total time:   0.000037
 Self time:   0.000016

count  total (s)   self (s)
    2   0.000028   0.000006   let builder = airline#builder#new(a:context)
    2              0.000002   let builder._build = builder.build
    2              0.000007   call extend(builder, s:prototype, 'force')
    2              0.000001   return builder

FUNCTION  airline#extensions#get_loaded_extensions()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions.vim:551
Called 1383 times
Total time:   0.001606
 Self time:   0.001606

count  total (s)   self (s)
 1383              0.001260   return s:loaded_ext

FUNCTION  neomru#append()
    Defined: ~/.SpaceVim/bundle/neomru.vim/autoload/neomru.vim:334
Called 3 times
Total time:   0.001253
 Self time:   0.000231

count  total (s)   self (s)
    3   0.000059   0.000028   let path = s:fnamemodify(a:filename, ':p')
    3              0.000018   if path !~ '\a\+:'
    3   0.000030   0.000022     let path = s:substitute_path_separator( simplify(s:resolve(path)))
    3              0.000001   endif
                            
                              " Append the current buffer to the mru list.
    3   0.000103   0.000009   if s:is_file_exist(path)
    3   0.000476   0.000048     call s:file_mru.append(path)
    3              0.000001   endif
                            
    3              0.000024   let filetype = getbufvar(bufnr(a:filename), '&filetype')
    3              0.000006   if filetype ==# 'vimfiler' && type(getbufvar(bufnr(a:filename), 'vimfiler')) == type({})
                                let path = getbufvar(bufnr(a:filename), 'vimfiler').current_dir
    3              0.000004   elseif filetype ==# 'vimshell' && type(getbufvar(bufnr(a:filename), 'vimshell')) == type({})
                                let path = getbufvar(bufnr(a:filename), 'vimshell').current_dir
    3              0.000001   else
    3   0.000036   0.000010     let path = s:fnamemodify(path, ':p:h')
    3              0.000001   endif
                            
    3   0.000025   0.000018   let path = s:substitute_path_separator(simplify(s:resolve(path)))
                              " Chomp last /.
    3              0.000008   let path = substitute(path, '/$', '', '')
                            
                              " Append the current buffer to the mru list.
    3   0.000057   0.000010   if s:is_directory_exist(path)
    3   0.000386   0.000007     call s:directory_mru.append(path)
    3              0.000001   endif

FUNCTION  fzf_preview#remote#mr#mru_file_path()
    Defined: ~/.config/coc/extensions/node_modules/coc-fzf-preview/autoload/fzf_preview/remote/mr.vim:8
Called 3 times
Total time:   0.000006
 Self time:   0.000006

count  total (s)   self (s)
    3              0.000005   return g:fzf_preview_cache_directory . '/mru'

FUNCTION  airline#extensions#vista#currenttag()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/vista.vim:10
Called 1380 times
Total time:   0.026463
 Self time:   0.013008

count  total (s)   self (s)
 1380              0.001247   if get(w:, 'airline_active', 0)
 1380   0.024839   0.011383     return airline#util#shorten(get(b:, 'vista_nearest_method_or_function', ''), 91, 9)
                              endif

FUNCTION  <SNR>284_CursorHoldUpdate()
    Defined: ~/.cache/vimfiles/repos/github.com/ryanoasis/vim-devicons/plugin/webdevicons.vim:409
Called 14 times
Total time:   0.000080
 Self time:   0.000080

count  total (s)   self (s)
   14              0.000032   if g:NERDTreeUpdateOnCursorHold != 1 || g:NERDTreeGitStatusUpdateOnCursorHold != 1
                                return
   14              0.000003   endif
                            
   14              0.000023   if !exists('g:NERDTree') || !g:NERDTree.IsOpen()
   14              0.000005     return
                              endif
                            
                              " Do not update when a special buffer is selected
                              if !empty(&l:buftype)
                                return
                              endif
                            
                              " winnr need to make focus go to opened file
                              " CursorToTreeWin needed to avoid error on opening file
                              let l:winnr = winnr()
                              let l:altwinnr = winnr('#')
                            
                              call g:NERDTree.CursorToTreeWin()
                              call b:NERDTree.root.refreshFlags()
                              call NERDTreeRender()
                            
                              exec l:altwinnr . 'wincmd w'
                              exec l:winnr . 'wincmd w'

FUNCTION  coc#client#get_channel()
    Defined: ~/.cache/vimfiles/repos/github.com/neoclide/coc.nvim_release/autoload/coc/client.vim:168
Called 1267 times
Total time:   0.002650
 Self time:   0.002650

count  total (s)   self (s)
 1267              0.000616   if s:is_vim
                                return a:client['channel']
 1267              0.000226   endif
 1267              0.000781   return a:client['chan_id']

FUNCTION  airline#util#exec_funcrefs()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/util.vim:25
Called 8 times
Total time:   0.004299
 Self time:   0.000508

count  total (s)   self (s)
   58              0.000046     for Fn in a:list
   58   0.004063   0.000273       let code = call(Fn, a:000)
   58              0.000028       if code != 0
    8              0.000004         return code
   50              0.000012       endif
   50              0.000113     endfor
                                return 0

FUNCTION  <SNR>339_get_hunks_gitsigns()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/hunks.vim:86
Called 1383 times
Total time:   0.013947
 Self time:   0.007347

count  total (s)   self (s)
 1383              0.001965   let hunks = get(b:, 'gitsigns_status_dict', {})
 1383   0.011638   0.005038   return s:parse_hunk_status_dict(hunks)

FUNCTION  <SNR>518_surround_init_module()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup.vim:389
Called 1 time
Total time:   0.000035
 Self time:   0.000026

count  total (s)   self (s)
    1              0.000001   if !g:matchup_surround_enabled | return | endif
                            
    1   0.000003   0.000002   call matchup#perf#tic('loading_module')
                            
    2              0.000002   for [l:map, l:name, l:opt] in [ ['%', 'delimited', 'delim_all'],]
    1              0.000001     let l:p1 = 'noremap <silent> <plug>(matchup-'
    1              0.000001     let l:p2 = l:map . ') :<c-u>call matchup#surround#' . l:name
    1              0.000001     let l:p3 = empty(l:opt) ? ')<cr>' : ', ''' . l:opt . ''')<cr>'
    1              0.000007     execute 'n' . l:p1 . 'ds' . l:p2 . '(0, "d"' . l:p3
    1              0.000006     execute 'n' . l:p1 . 'cs' . l:p2 . '(0, "c"' . l:p3
    2              0.000001   endfor
                            
    1   0.000010   0.000002   call matchup#perf#toc('loading_module', 'surround')

FUNCTION  dein#util#_get_lazy_plugins()
    Defined: ~/.SpaceVim/bundle/dein.vim/autoload/dein/util.vim:625
Called 28 times
Total time:   0.012135
 Self time:   0.009840

count  total (s)   self (s)
   28   0.012125   0.009830   return filter(values(g:dein#_plugins), { _, val -> !val.sourced && val.rtp !=# '' })

FUNCTION  AirlineWebDevIcons()
    Defined: ~/.cache/vimfiles/repos/github.com/ryanoasis/vim-devicons/plugin/webdevicons.vim:590
Called 3 times
Total time:   0.000070
 Self time:   0.000037

count  total (s)   self (s)
    3              0.000009   let w:airline_section_x = get(w:, 'airline_section_x', get(g:, 'airline_section_x', ''))
    3              0.000005   let w:airline_section_x .= ' %{WebDevIconsGetFileTypeSymbol()} '
    3   0.000044   0.000012   let hasFileFormatEncodingPart = airline#parts#ffenc() !=? ''
    3              0.000005   if g:webdevicons_enable_airline_statusline_fileformat_symbols && hasFileFormatEncodingPart
    3              0.000004     let w:airline_section_y = ' %{&fenc . " " . WebDevIconsGetFileFormatSymbol()} '
    3              0.000001   endif

FUNCTION  airline#parts#iminsert()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/parts.vim:172
Called 1380 times
Total time:   0.003683
 Self time:   0.003683

count  total (s)   self (s)
 1380              0.001695   if g:airline_detect_iminsert && &iminsert && exists('b:keymap_name')
                                return toupper(b:keymap_name)
 1380              0.000248   endif
 1380              0.000378   return ''

FUNCTION  <SNR>342_format_name()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/branch.vim:65
Called 2 times
Total time:   0.000002
 Self time:   0.000002

count  total (s)   self (s)
    2              0.000002     return fnamemodify(a:name, ':t')

FUNCTION  <SNR>533_get_matching_delims()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup/delim.vim:681
Called 37 times
Total time:   0.009209
 Self time:   0.005362

count  total (s)   self (s)
                              " called as:   a:delim.get_matching(...)
                              " called from: matchup#delim#get_matching <- matchparen, motion
                              "   from: matchup#delim#get_surrounding <- matchparen, motion, text_obj
                            
   37   0.000164   0.000102   call matchup#perf#tic('get_matching_delims')
                            
                              " first, we figure out what the furthest match is, which will be
                              " either the open or close depending on the direction
   37              0.000133   let [l:re, l:flags, l:stopline] = a:down ? [self.regextwo.close, 'W', line('.') + a:stopline] : [self.regextwo.open, 'bW', max([line('.') - a:stopline, 1])]
                            
                              " these are the anchors for searchpairpos
                              " default to the backref '\1' patterns which will be filled in
   37              0.000024   let l:open = self.regexone.open
   37              0.000027   let l:close = self.regexone.close
                            
                              " if we're searching up, we anchor by the augment string, if it exists
   37              0.000031   if !a:down && !empty(self.augment)
                                let l:open = self.augment.str
   37              0.000007   endif
                            
                              " if going down from mid, we might not have all the groups yet
                              " TODO this could be improved via close augment strings
   37              0.000043   if a:down && self.side ==# 'mid' && !empty(self.augment.unresolved)
                                let l:open = self.regextwo.open
                                let l:close = self.regextwo.close
   37              0.000006   endif
                            
                              " turn \(\) into \%(\) for searchpairpos
   37   0.000365   0.000157   let l:open  = matchup#loader#remove_capture_groups(l:open)
   37   0.000328   0.000207   let l:close = matchup#loader#remove_capture_groups(l:close)
                            
                              " fill in necessary back-references
   37   0.000292   0.000136   let l:open = matchup#delim#fill_backrefs(l:open, self.groups, 0)
   37   0.000204   0.000108   let l:close = matchup#delim#fill_backrefs(l:close, self.groups, 0)
                            
   37   0.000134   0.000105   call matchup#delim#set_invert_skip(self.skip)
   37              0.000027   if empty(b:matchup_delim_skip)
   37              0.000022     let l:skip = 'matchup#delim#skip_default()'
                              else
                                let l:skip = 'matchup#delim#skip0()'
   37              0.000007   endif
                            
                              " disambiguate matches for languages like julia, matlab, ruby, etc
   37              0.000023   if !empty(self.midmap)
                                let l:midmap = self.midmap.elements
                                if self.side ==# 'mid'
                                  let l:idx = filter(range(len(l:midmap)), 'self.match =~# l:midmap[v:val][1]')
                                else
                                  let l:syn = synIDattr(synID(self.lnum, self.cnum, 0), 'name')
                                  let l:idx = filter(range(len(l:midmap)), 'l:syn =~# l:midmap[v:val][0]')
                                endif
                                if len(l:idx)
                                  let l:valid = l:midmap[l:idx[0]]
                                  let l:skip = printf('matchup#delim#skip1(%s, %s)', string(l:midmap[l:idx[0]]), string(l:skip))
                                else
                                  let l:skip = printf('matchup#delim#skip2(%s, %s)', string(self.midmap.strike), string(l:skip))
                                endif
   37              0.000006   endif
                            
   37   0.000334   0.000129   if matchup#perf#timeout_check() | return [['', 0, 0]] | endif
                            
                              " improves perceptual performance in insert mode
   37              0.000035   if mode() ==# 'i' || mode() ==# 'R'
                                if !g:matchup_matchparen_deferred && exists('*state') && state('s') ==# ''
                                  sleep 1m
                                endif
   37              0.000006   endif
                            
                              " use b:match_ignorecase
   37              0.000041   let l:ic = get(b:, 'match_ignorecase', 0) ? '\c' : '\C'
   37              0.000032   let l:open = l:ic . l:open
   37              0.000025   let l:close = l:ic . l:close
                            
                              " handle 'same' matches (TODO refactor to separate parser)
   37              0.000021   if l:open == l:close
                                let [l:lnum_corr, l:cnum_corr] = searchpos(l:open, 'n'.l:flags, l:stopline, matchup#perf#timeout()) " , l:skip)
   37              0.000008   else
   37   0.002866   0.001037     let [l:lnum_corr, l:cnum_corr] = searchpairpos(l:open, '', l:close, 'n'.l:flags, l:skip, l:stopline, matchup#perf#timeout())
   37              0.000009   endif
                            
   37   0.000701   0.000292   call matchup#perf#toc('get_matching_delims', 'initial_pair')
                            
                              " if nothing found, bail immediately
   37              0.000019   if l:lnum_corr == 0
                                return [['', 0, 0]]
   37              0.000006   endif
                            
                              " when highlighting, respect hlend
   37              0.000048   let l:extra_entry = self.regextwo.extra_list[a:down ? -1 : 0]
   37              0.000041   if self.highlighting && has_key(l:extra_entry, 'hlend')
                                let l:re = s:process_hlend(l:re, -1)
   37              0.000006   endif
                            
                              " get the corresponding match and (additional) groups
   37              0.000029   let l:has_zs = self.regextwo.extra_info.has_zs
   37   0.000273   0.000147   let l:re_anchored = l:ic . s:anchor_regex(l:re, l:cnum_corr, l:has_zs)
                            
   37              0.000112   let l:matches = matchlist(getline(l:lnum_corr), l:re_anchored)
   37              0.000038   let l:match_corr = l:matches[0]
                            
                              " store these in these groups
   37              0.000012   if a:down
   37              0.000037     let l:id = len(self.regextwo.mid_list) + 1
   37              0.000069     for [l:from, l:to] in items(get(self.regextwo.grp_renu, l:id, {}))
                                  if !has_key(self.groups, l:to) && !empty(l:matches[l:from])
                                    let self.groups[l:to] = l:matches[l:from]
                                  endif
   37              0.000013     endfor
                              else
                                for l:to in keys(self.regextwo.need_grp)
                                  if !has_key(self.groups, l:to) && !empty(l:matches[l:to])
                                    " TODO mark context
                                    let self.groups[l:to] = l:matches[l:to]
                                  endif
                                  " let self.groups[0] = l:matches[0]
                                endfor
   37              0.000006   endif
                            
   37   0.000449   0.000095   call matchup#perf#toc('get_matching_delims', 'get_matches')
                            
                              " fill in additional groups
   37   0.000280   0.000151   let l:mids = matchup#loader#remove_capture_groups(self.regexone.mid)
   37   0.000657   0.000535   let l:mids = matchup#delim#fill_backrefs(l:mids, self.groups, 1)
                            
                              " if there are no mids, we're done
   37              0.000032   if empty(l:mids) || g:matchup_delim_nomids
   37              0.000039     return [[l:match_corr, l:lnum_corr, l:cnum_corr]]
                              endif
                            
                              let l:re = l:mids
                            
                              " when highlighting, respect hlend
                              if get(self.regextwo.extra_info, 'mid_hlend') && self.highlighting
                                let l:re = s:process_hlend(l:re, -1)
                              endif
                            
                              " use b:match_ignorecase
                              let l:mid = l:ic . l:mids
                              let l:re = l:ic . l:re
                            
                              let l:list = []
                              while 1
                                if matchup#perf#timeout_check() | break | endif
                            
                                let [l:lnum, l:cnum] = searchpairpos(l:open, l:mids, l:close, l:flags, l:skip, l:lnum_corr, matchup#perf#timeout())
                                if l:lnum <= 0 | break | endif
                            
                                if a:down
                                  if l:lnum > l:lnum_corr || l:lnum == l:lnum_corr && l:cnum >= l:cnum_corr | break | endif
                                else
                                  if l:lnum < l:lnum_corr || l:lnum == l:lnum_corr && l:cnum <= l:cnum_corr | break | endif
                                endif
                            
                                let l:re_anchored = s:anchor_regex(l:re, l:cnum, l:has_zs)
                                let l:matches = matchlist(getline(l:lnum), l:re_anchored)
                                if empty(l:matches)
                                  " this should never happen
                                  continue
                                endif
                                let l:match = l:matches[0]
                            
                                call add(l:list, [l:match, l:lnum, l:cnum])
                              endwhile
                            
                              call add(l:list, [l:match_corr, l:lnum_corr, l:cnum_corr])
                            
                              if !a:down
                                call reverse(l:list)
                              endif
                            
                              return l:list

FUNCTION  <SNR>296_Unmap()
    Defined: ~/.cache/vimfiles/repos/github.com/Raimondi/delimitMate/plugin/delimitMate.vim:183
Called 1 time
Total time:   0.000372
 Self time:   0.000317

count  total (s)   self (s)
    1   0.000071   0.000025   let imaps = s:get('right_delims', []) + s:get('left_delims', []) + s:get('quotes_list', []) + s:get('apostrophes_list', []) + ['<BS>', '<C-h>', '<S-BS>', '<Del>', '<CR>', '<Space>', '<S-Tab>', '<Esc>'] + ['<Up>', '<Down>', '<Left>', '<Right>', '<LeftMouse>', '<RightMouse>'] + ['<C-Left>', '<C-Right>'] + ['<Home>', '<End>', '<PageUp>', '<PageDown>', '<S-Down>', '<S-Up>', '<C-G>g']
                            
   35              0.000009   for map in imaps
   34              0.000205     if maparg(map, "i") =~# '^<Plug>delimitMate'
   15              0.000005       if map == '|'
                                    let map = '<Bar>'
   15              0.000002       endif
   15              0.000020       exec 'silent! iunmap <buffer> ' . map
   34              0.000004     endif
   35              0.000018   endfor
    1   0.000011   0.000003   silent! doautocmd <nomodeline> User delimitMate_unmap
    1              0.000001   let b:delimitMate_enabled = 0

FUNCTION  matchup#util#in_comment_or_string()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup/util.vim:33
Called 183 times
Total time:   0.002992
 Self time:   0.001502

count  total (s)   self (s)
  183   0.002962   0.001472   return call('matchup#util#in_syntax', ['\%(String\|Comment\)'] + a:000)

FUNCTION  airline#util#getbufvar()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/util.vim:107
Called 15 times
Total time:   0.000026
 Self time:   0.000026

count  total (s)   self (s)
   15              0.000023       return getbufvar(a:bufnr, a:key, a:def)

FUNCTION  coc#float#get_float_win_list()
    Defined: ~/.cache/vimfiles/repos/github.com/neoclide/coc.nvim_release/autoload/coc/float.vim:625
Called 405 times
Total time:   0.013851
 Self time:   0.013851

count  total (s)   self (s)
  405              0.000251   let res = []
  405              0.000687   let list_all = get(a:, 1, 0)
  405              0.000193   if s:is_vim
                                return filter(popup_list(), 'popup_getpos(v:val)["visible"]'.(list_all ? '' : '&& getwinvar(v:val, "float", 0)'))
  405              0.000096   else
  405              0.000194     let res = []
 1884              0.001213     for id in nvim_list_wins()
 1479              0.003802       let config = nvim_win_get_config(id)
 1479              0.001532       if empty(config) || empty(config['relative'])
  810              0.001057         continue
  669              0.000136       endif
                                  " ignore border & button window & others
  669              0.000939       if list_all == 0 && !getwinvar(id, 'float', 0)
  651              0.000129         continue
   18              0.000003       endif
   18              0.000019       call add(res, id)
  423              0.000313     endfor
  405              0.000174     return res
                              endif
                              return []

FUNCTION  dein#call_hook()
    Defined: ~/.SpaceVim/bundle/dein.vim/autoload/dein.vim:90
Called 2 times
Total time:   0.004212
 Self time:   0.000011

count  total (s)   self (s)
    2   0.004211   0.000010   return call('dein#util#_call_hook', [a:hook_name] + a:000)

FUNCTION  airline#util#append()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/util.vim:85
Called 11040 times
Total time:   0.042194
 Self time:   0.042194

count  total (s)   self (s)
11040              0.009894     if a:minwidth > 0 && airline#util#winwidth() < a:minwidth
                                  return ''
11040              0.001877     endif
11040              0.013193     let prefix = s:spc == "\ua0" ? s:spc : s:spc.s:spc
11040              0.011407     return empty(a:text) ? '' : prefix.g:airline_left_alt_sep.s:spc.a:text

FUNCTION  <SNR>387_tabline_evaluated_length()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/tabline/builder.vim:223
Called 10 times
Total time:   0.005107
 Self time:   0.000074

count  total (s)   self (s)
   10   0.005106   0.000073   return airline#util#strchars(s:evaluate_tabline(a:tabline))

FUNCTION  <SNR>518_motion_init_module()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup.vim:251
Called 1 time
Total time:   0.000158
 Self time:   0.000146

count  total (s)   self (s)
    1              0.000001   if !g:matchup_motion_enabled | return | endif
                            
    1   0.000017   0.000015   call matchup#perf#tic('loading_module')
                            
                              " gets the current forced motion type
    1              0.000006   nnoremap <silent><expr> <sid>(wise) empty(g:v_motion_force) ? 'v' : g:v_motion_force
                            
                              " the basic motions % and g%
    1              0.000012   if has('patch-8.2.1978') || has('nvim')
    1              0.000006     nnoremap <silent> <plug>(matchup-%) <cmd>call matchup#motion#find_matching_pair(0, 1)<cr>
    1              0.000004     nnoremap <silent> <plug>(matchup-g%) <cmd>call matchup#motion#find_matching_pair(0, 0)<cr>
                              else
                                nnoremap <silent> <plug>(matchup-%) :<c-u>call matchup#motion#find_matching_pair(0, 1)<cr>
                                nnoremap <silent> <plug>(matchup-g%) :<c-u>call matchup#motion#find_matching_pair(0, 0)<cr>
    1              0.000000   endif
                            
                              " visual and operator-pending
    1              0.000006   xnoremap <silent> <sid>(matchup-%) :<c-u>call matchup#motion#find_matching_pair(1, 1)<cr>
    1              0.000004   xmap     <silent> <plug>(matchup-%) <sid>(matchup-%)
    1              0.000004   onoremap <silent> <plug>(matchup-%) :<c-u>call matchup#motion#op('%')<cr>
                            
    1              0.000004   xnoremap <silent> <sid>(matchup-g%) :<c-u>call matchup#motion#find_matching_pair(1, 0)<cr>
    1              0.000003   xmap     <silent> <plug>(matchup-g%) <sid>(matchup-g%)
    1              0.000003   onoremap <silent> <plug>(matchup-g%) :<c-u>call matchup#motion#op('g%')<cr>
                            
                              " ]% and [%
    1              0.000001   if has('patch-8.2.1978') || has('nvim')
    1              0.000004     nnoremap <silent> <plug>(matchup-]%) <cmd>call matchup#motion#find_unmatched(0, 1)<cr>
    1              0.000004     nnoremap <silent> <plug>(matchup-[%) <cmd>call matchup#motion#find_unmatched(0, 0)<cr>
                              else
                                nnoremap <silent> <plug>(matchup-]%) :<c-u>call matchup#motion#find_unmatched(0, 1)<cr>
                                nnoremap <silent> <plug>(matchup-[%) :<c-u>call matchup#motion#find_unmatched(0, 0)<cr>
    1              0.000000   endif
                            
    1              0.000004   xnoremap <silent> <sid>(matchup-]%) :<c-u>call matchup#motion#find_unmatched(1, 1)<cr>
    1              0.000004   xnoremap <silent> <sid>(matchup-[%) :<c-u>call matchup#motion#find_unmatched(1, 0)<cr>
    1              0.000003   xmap     <plug>(matchup-]%) <sid>(matchup-]%)
    1              0.000003   xmap     <plug>(matchup-[%) <sid>(matchup-[%)
    1              0.000003   onoremap <silent> <plug>(matchup-]%) :<c-u>call matchup#motion#op(']%')<cr>
    1              0.000003   onoremap <silent> <plug>(matchup-[%) :<c-u>call matchup#motion#op('[%')<cr>
                            
                              " jump inside z%
    1              0.000001   if has('patch-8.2.1978') || has('nvim')
    1              0.000004     nnoremap <silent> <plug>(matchup-z%) <cmd>call matchup#motion#jump_inside(0)<cr>
                              else
                                nnoremap <silent> <plug>(matchup-z%) :<c-u>call matchup#motion#jump_inside(0)<cr>
    1              0.000000   endif
                            
    1              0.000004   xnoremap <silent> <sid>(matchup-z%) :<c-u>call matchup#motion#jump_inside(1)<cr>
    1              0.000003   xmap     <silent> <plug>(matchup-z%) <sid>(matchup-z%)
    1              0.000004   onoremap <silent> <plug>(matchup-z%) :<c-u>call matchup#motion#op('z%')<cr>
                            
                              " 'opposite' of z%
    1              0.000001   if has('patch-8.2.1978') || has('nvim')
    1              0.000004     nnoremap <silent> <plug>(matchup-Z%) <cmd>call matchup#motion#jump_inside_prev(0)<cr>
                              else
                                nnoremap <silent> <plug>(matchup-Z%) :<c-u>call matchup#motion#jump_inside_prev(0)<cr>
    1              0.000000   endif
                            
    1              0.000004   xnoremap <silent> <sid>(matchup-Z%) :<c-u>call matchup#motion#jump_inside_prev(1)<cr>
    1              0.000003   xmap     <silent> <plug>(matchup-Z%) <sid>(matchup-Z%)
    1              0.000003   onoremap <silent> <plug>(matchup-Z%) :<c-u>call matchup#motion#op('Z%')<cr>
                            
    1              0.000005   inoremap <silent> <plug>(matchup-c_g%) <c-\><c-o>:call matchup#motion#insert_mode()<cr>
                            
    1   0.000012   0.000002   call matchup#perf#toc('loading_module', 'motion')

FUNCTION  airline#themes#get_highlight()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/themes.vim:35
Called 90 times
Total time:   0.001137
 Self time:   0.000517

count  total (s)   self (s)
   90   0.001124   0.000503     return call('airline#highlighter#get_highlight', [a:group] + a:000)

FUNCTION  matchup#perf#timeout()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup/perf.vim:79
Called 430 times
Total time:   0.000421
 Self time:   0.000421

count  total (s)   self (s)
  430              0.000344   return float2nr(s:timeout)

FUNCTION  <SNR>518_snr()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup.vim:347
Called 1 time
Total time:   0.000013
 Self time:   0.000013

count  total (s)   self (s)
    1              0.000013   return str2nr(matchstr(expand('<sfile>'), '<SNR>\zs\d\+\ze_snr$'))

FUNCTION  airline#extensions#coc#get_status()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/coc.vim:39
Called 1380 times
Total time:   0.019742
 Self time:   0.006790

count  total (s)   self (s)
                              " Shorten text for windows < 91 characters
 1380   0.017933   0.004982   let status = airline#util#shorten(get(g:, 'coc_status', ''), 91, 9)
 1380              0.001130   return (s:show_coc_status ? status : '')

FUNCTION  coc#util#timer()
    Defined: ~/.cache/vimfiles/repos/github.com/neoclide/coc.nvim_release/autoload/coc/util.vim:287
Called 6 times
Total time:   0.000089
 Self time:   0.000089

count  total (s)   self (s)
    6              0.000082   call timer_start(0, { -> s:Call(a:method, a:args)})

FUNCTION  airline#extensions#quickfix#apply()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/quickfix.vim:14
Called 3 times
Total time:   0.000012
 Self time:   0.000012

count  total (s)   self (s)
    3              0.000002   if &buftype == 'quickfix'
                                let w:airline_section_a = airline#extensions#quickfix#get_type()
                                let w:airline_section_b = '%{get(w:, "quickfix_title", "")}'
                                let w:airline_section_c = ''
                                let w:airline_section_x = ''
    3              0.000001   endif

FUNCTION  coc#float#check_related()
    Defined: ~/.cache/vimfiles/repos/github.com/neoclide/coc.nvim_release/autoload/coc/float.vim:851
Called 14 times
Total time:   0.000863
 Self time:   0.000281

count  total (s)   self (s)
   14              0.000021   let invalids = []
   14   0.000688   0.000107   let ids = coc#float#get_float_win_list(1)
   32              0.000014   for id in ids
   18              0.000033     let target = getwinvar(id, 'target_winid', 0)
   18              0.000014     if target && index(ids, target) == -1
                                  call add(invalids, id)
   18              0.000003     endif
   32              0.000009   endfor
   14              0.000009   for id in invalids
                                call coc#float#close(id)
   14              0.000004   endfor

FUNCTION  coc#util#get_editoroption()
    Defined: ~/.cache/vimfiles/repos/github.com/neoclide/coc.nvim_release/autoload/coc/util.vim:436
Called 4 times
Total time:   0.000502
 Self time:   0.000062

count  total (s)   self (s)
    4              0.000022   let info = get(getwininfo(a:winid), 0, v:null)
    4   0.000064   0.000019   if empty(info) || coc#window#is_float(a:winid)
    3              0.000001     return v:null
    1              0.000000   endif
    1              0.000001   let bufnr = info['bufnr']
    1              0.000002   let buftype = getbufvar(bufnr, '&buftype')
                              " avoid window for other purpose.
    1              0.000001   if buftype !=# '' && buftype !=# 'acwrite'
                                return v:null
    1              0.000000   endif
    1   0.000407   0.000012   return { 'bufnr': bufnr, 'winid': a:winid, 'tabpageid': coc#compat#tabnr_id(info['tabnr']), 'winnr': winnr(), 'visibleRanges': s:visible_ranges(a:winid), 'formatOptions': coc#util#get_format_opts(bufnr), }

FUNCTION  <SNR>360_get_transitioned_separator()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/builder.vim:140
Called 36 times
Total time:   0.005369
 Self time:   0.000609

count  total (s)   self (s)
   36              0.000021   let line = ''
   36              0.000072   if get(a:self._context, 'tabline', 0) && get(g:, 'airline#extensions#tabline#alt_sep', 0) && a:group ==# 'airline_tabsel' && a:side
                                call airline#highlighter#add_separator(a:prev_group, a:group, 0)
                                let line .= '%#'.a:prev_group.'_to_'.a:group.'#'
                                let line .=  a:self._context.right_sep.'%#'.a:group.'#'
   36              0.000011   else
   36   0.004934   0.000175     call airline#highlighter#add_separator(a:prev_group, a:group, a:side)
   36              0.000067     let line .= '%#'.a:prev_group.'_to_'.a:group.'#'
   36              0.000060     let line .= a:side ? a:self._context.left_sep : a:self._context.right_sep
   36              0.000041     let line .= '%#'.a:group.'#'
   36              0.000009   endif
   36              0.000017   return line

FUNCTION  dein#util#_get_plugins()
    Defined: ~/.SpaceVim/bundle/dein.vim/autoload/dein/util.vim:630
Called 4 times
Total time:   0.000131
 Self time:   0.000079

count  total (s)   self (s)
    4   0.000130   0.000077   return empty(a:plugins) ? values(dein#get()) : filter(map(dein#util#_convert2list(a:plugins),   { _, val -> type(val) == v:t_dict ? val : dein#get(val) }),   { _, val -> !empty(val) })

FUNCTION  <SNR>1_LoadFTPlugin()
    Defined: /opt/homebrew/Cellar/neovim/0.12.6/share/nvim/runtime/ftplugin.vim:15
Called 2 times
Total time:   0.013066
 Self time:   0.012581

count  total (s)   self (s)
    2              0.000006     if exists("b:undo_ftplugin")
                                  exe b:undo_ftplugin
                                  unlet! b:undo_ftplugin b:did_ftplugin
    2              0.000001     endif
                            
    2              0.000004     let s = expand("<amatch>")
    2              0.000002     if s != ""
    2              0.000015       if &cpo =~# "S" && exists("b:did_ftplugin")
                            	" In compatible mode options are reset to the global values, need to
                            	" set the local values also when a plugin was already used.
                            	unlet b:did_ftplugin
    2              0.000001       endif
                            
                                  " When there is a dot it is used to separate filetype names.  Thus for
                                  " "aaa.bbb" load "aaa" and then "bbb".
    4              0.000007       for name in split(s, '\.')
                                    " Load Lua ftplugins after Vim ftplugins _per directory_
                                    " TODO(clason): use nvim__get_runtime when supports globs and modeline
                                    " XXX: "[.]" in the first pattern makes it a wildcard on Windows
    2   0.013007   0.012523         exe $'runtime! ftplugin/{name}[.]{{vim,lua}} ftplugin/{name}_*.{{vim,lua}} ftplugin/{name}/*.{{vim,lua}}'
    4              0.000004       endfor
    2              0.000001     endif

FUNCTION  dein#autoload#_on_default_event()
    Defined: ~/.SpaceVim/bundle/dein.vim/autoload/dein/autoload.vim:104
Called 5 times
Total time:   0.004687
 Self time:   0.001309

count  total (s)   self (s)
    5   0.002449   0.000023   let lazy_plugins = dein#util#_get_lazy_plugins()
    5              0.000007   let plugins = []
                            
    5              0.000261   let path = expand('<afile>')
                              " For ":edit ~".
    5              0.000010   if fnamemodify(path, ':t') ==# '~'
                                let path = '~'
    5              0.000002   endif
    5   0.000058   0.000017   let path = dein#util#_expand(path)
                            
    8              0.000022   for filetype in split(&l:filetype, '\.')
    3   0.000368   0.000234     let plugins += filter(copy(lazy_plugins), { _, val -> index(get(val, 'on_ft', []), filetype) >= 0 })
    8              0.000004   endfor
                            
    5   0.000927   0.000378   let plugins += filter(copy(lazy_plugins), { _, val -> !empty(filter(copy(get(val, 'on_path', [])),                { _, val -> path =~? val })) })
    5   0.000509   0.000290   let plugins += filter(copy(lazy_plugins), { _, val -> !has_key(val, 'on_event') && has_key(val, 'on_if')             && eval(val.on_if) })
                            
    5   0.000039   0.000031   call s:source_events(a:event, plugins)

FUNCTION  SpaceVim#plugins#scrollbar#clear()
    Defined: ~/.SpaceVim/autoload/SpaceVim/plugins/scrollbar.vim:27
Called 17 times
Total time:   0.000210
 Self time:   0.000210

count  total (s)   self (s)
   17              0.000205     lua require('spacevim.plugin.scrollbar').clear()

FUNCTION  <SNR>518_map()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup.vim:183
Called 21 times
Total time:   0.000785
 Self time:   0.000785

count  total (s)   self (s)
   21              0.000721     if !hasmapto(a:rhs, a:mode) && ((a:0 > 0) || (maparg(a:lhs, a:mode) ==# ''))
   21              0.000055       silent execute a:mode . 'map <silent> ' a:lhs a:rhs
   21              0.000003     endif

FUNCTION  DetectNode()
    Defined: ~/Workspace/dotfiles/SpaceVim/ftdetect/javascript.vim:3
Called 2 times
Total time:   0.000004
 Self time:   0.000004

count  total (s)   self (s)
    2              0.000001   if !did_filetype()
                                if getline(1) =~ '\v^#.*(<node>|<iojs>)'
                                  setfiletype javascript
                                endif
    2              0.000000   endif

FUNCTION  CapsLockStatusline()
    Defined: ~/.cache/vimfiles/repos/github.com/tpope/vim-capslock/plugin/capslock.vim:72
Called 1380 times
Total time:   0.007979
 Self time:   0.005322

count  total (s)   self (s)
 1380   0.007344   0.004687   return s:enabled('i') ? (a:0 == 1 ? a:1 : '[Caps]') : ''

FUNCTION  <SNR>165_DetectShebang()
    Defined: ~/.cache/vimfiles/repos/github.com/dart-lang/dart-vim-plugin/ftdetect/dart.vim:7
Called 2 times
Total time:   0.000002
 Self time:   0.000002

count  total (s)   self (s)
    2              0.000002   if did_filetype() | return | endif
                              if getline(1) ==# '#!/usr/bin/env dart'
                                setlocal filetype=dart
                              endif

FUNCTION  hexokinase#highlighters#virtual#tearDownv2()
    Defined: ~/.cache/vimfiles/repos/github.com/RRethy/vim-hexokinase/autoload/hexokinase/highlighters/virtual.vim:37
Called 2 times
Total time:   0.000009
 Self time:   0.000009

count  total (s)   self (s)
    2              0.000002     if !bufexists(a:bufnr)
                                    return
    2              0.000000     endif
                            
    2              0.000002     if exists('*nvim_buf_clear_namespace')
    2              0.000003         call nvim_buf_clear_namespace(a:bufnr, s:namespace, 0, -1)
    2              0.000000     endif

FUNCTION  matchup#pos#set_cursor()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup/pos.vim:10
Called 74 times
Total time:   0.000797
 Self time:   0.000265

count  total (s)   self (s)
   74   0.000783   0.000252   call cursor(s:parse_args(a:000))

FUNCTION  airline#extensions#coc#get()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/coc.vim:17
Called 6 times
Total time:   0.000038
 Self time:   0.000038

count  total (s)   self (s)
    6              0.000013   if !exists(':CocCommand') | return '' | endif
                            
    6              0.000006   let is_err = (a:type  is# 'error')
    6              0.000008   let info = get(b:, 'coc_diagnostic_info', {})
    6              0.000007   if empty(info) | return '' | endif
                            
                              let cnt = get(info, a:type, 0)
                              if empty(cnt) | return '' | endif
                            
                              let error_symbol = get(g:, 'airline#extensions#coc#error_symbol', 'E:')
                              let warning_symbol = get(g:, 'airline#extensions#coc#warning_symbol', 'W:')
                              let error_format = get(g:, 'airline#extensions#coc#stl_format_err', '%C(L%L)')
                              let warning_format = get(g:, 'airline#extensions#coc#stl_format_warn', '%C(L%L)')
                            
                              " replace %C with error count and %L with line number
                              return (is_err ? error_symbol : warning_symbol) . substitute(substitute(is_err ? error_format : warning_format, '%C', cnt, 'g'), '%L', (info.lnums)[is_err ? 0 : 1], 'g')

FUNCTION  <SNR>211_init()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/plugin/airline.vim:15
Called 7 times
Total time:   0.000011
 Self time:   0.000011

count  total (s)   self (s)
    7              0.000006   if s:airline_initialized
    7              0.000003     return
                              endif
                              let s:airline_initialized = 1
                            
                              call airline#extensions#load()
                              call airline#init#sections()
                            
                              let s:theme_in_vimrc = exists('g:airline_theme')
                              if s:theme_in_vimrc
                                try
                                  if g:airline_theme is# 'random'
                                    let g:airline_theme = s:random_theme()
                                  endif
                                  let palette = g:airline#themes#{g:airline_theme}#palette
                                catch
                                  call airline#util#warning(printf('Could not resolve airline theme "%s".', g:airline_theme))
                                  let g:airline_theme = 'dark'
                                endtry
                                try
                                  silent call airline#switch_theme(g:airline_theme)
                                catch
                                  call airline#util#warning(printf('Could not find airline theme "%s".', g:airline_theme))
                                  let g:airline_theme = 'dark'
                                  silent call airline#switch_theme(g:airline_theme)
                                endtry
                              else
                                let g:airline_theme = 'dark'
                                silent call s:on_colorscheme_changed()
                              endif
                            
                              call airline#util#doautocmd('AirlineAfterInit')

FUNCTION  peekaboo#on()
    Defined: ~/.cache/vimfiles/repos/github.com/Vim-Geek/vim-peekaboo/plugin/peekaboo.vim:27
Called 2 times
Total time:   0.000023
 Self time:   0.000023

count  total (s)   self (s)
    2              0.000002   if get(b:, 'peekaboo_on', 0)
    1              0.000000     return
    1              0.000000   endif
                            
    1              0.000001   let prefix = get(g:, 'peekaboo_prefix', '')
    1              0.000001   let ins_prefix = get(g:, 'peekaboo_ins_prefix', '')
    1              0.000006   execute 'nmap <buffer> <expr> '.prefix.    '"     peekaboo#peek(v:count1, ''"'',  0)'
    1              0.000003   execute 'xmap <buffer> <expr> '.prefix.    '"     peekaboo#peek(v:count1, ''"'',  1)'
    1              0.000002   execute 'nmap <buffer> <expr> '.prefix.    '@     peekaboo#peek(v:count1, ''@'', 0)'
    1              0.000004   execute 'imap <buffer> <expr> '.ins_prefix.'<c-r> peekaboo#peek(1, "\<c-r>",  0)'
    1              0.000001   let b:peekaboo_on = 1
    1              0.000000   return ''

FUNCTION  <SNR>371_read_cache()
    Defined: ~/.SpaceVim/autoload/SpaceVim/plugins/history.vim:52
Called 2 times
Total time:   0.000001
 Self time:   0.000001

count  total (s)   self (s)
    2              0.000001   return
                              if filereadable(s:history_cache_path)
                                let his = s:JSON.json_decode(join(readfile(s:history_cache_path, ''), ''))
                                if type(his) ==# type({})
                                  call map(deepcopy(his.cmd), 'histadd("cmd", v:val)')
                                  call map(deepcopy(his.search), 'histadd("search", v:val)')
                                  let s:filepos = get(his, 'filepos', {})
                                endif
                              endif

FUNCTION  airline#extensions#tabline#buflist#list()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/tabline/buflist.vim:39
Called 430 times
Total time:   0.001238
 Self time:   0.001196

count  total (s)   self (s)
  430              0.000636   if exists('s:current_buffer_list')
  428              0.000208     return s:current_buffer_list
    2              0.000000   endif
                            
    2              0.000003   let exclude_buffers = get(g:, 'airline#extensions#tabline#exclude_buffers', [])
    2              0.000003   let exclude_paths = get(g:, 'airline#extensions#tabline#excludes', [])
    2              0.000003   let exclude_preview = get(g:, 'airline#extensions#tabline#exclude_preview', 1)
    2              0.000002   let l:CustomFilter = get(g:, 'airline#extensions#tabline#filter_function')
                            
    2              0.000006   let list = (exists('g:did_bufmru') && g:did_bufmru) ? BufMRUList() : range(1, bufnr("$"))
                            
    2              0.000001   let buffers = []
                              " If this is too slow, we can switch to a different algorithm.
                              " Basically branch 535 already does it, but since it relies on
                              " BufAdd autocommand, I'd like to avoid this if possible.
   19              0.000006   for nr in list
   17              0.000012     if buflisted(nr)
                                  " Do not add to the bufferlist, if either
                                  " 1) bufnr is exclude_buffers list
                                  " 2) buffername matches one of exclude_paths patterns
                                  " 3) buffer is a quickfix buffer
                                  " 4) when excluding preview windows:
                                  "     'bufhidden' == wipe
                                  "     'buftype' == nofile
                                  " 5) ignore buffers matching airline#extensions#tabline#ignore_bufadd_pat
                                  " 6) airline#extensions#tabline#filter_function is defined and returns
                                  " empty value
                            
                                  " check buffer numbers first
    2              0.000002       if index(exclude_buffers, nr) >= 0
                                    continue
                                  " check paths second
    2              0.000002       elseif !empty(exclude_paths) && s:ExcludePaths(nr, exclude_paths)
                                    continue
                                  " ignore buffers matching airline#extensions#tabline#ignore_bufadd_pat
    2   0.000038   0.000006       elseif airline#util#ignore_buf(bufname(nr))
                                    continue
                                  " check other types last
    2   0.000044   0.000034       elseif s:ExcludeOther(nr, exclude_preview)
                                    continue
    2              0.000002       elseif !empty(l:CustomFilter) && !call(l:CustomFilter, [nr])
                                    continue
    2              0.000000       endif
                            
    2              0.000003       call add(buffers, nr)
   17              0.000003     endif
   19              0.000004   endfor
                            
    2              0.000002   let s:current_buffer_list = buffers
    2              0.000001   return buffers

FUNCTION  airline#highlighter#add_separator()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/highlighter.vim:184
Called 36 times
Total time:   0.004759
 Self time:   0.000330

count  total (s)   self (s)
   36              0.000105     let s:separators[a:from.a:to] = [a:from, a:to, a:inverse]
   36   0.004645   0.000216     call <sid>exec_separator({}, a:from, a:to, a:inverse, '')

FUNCTION  <SNR>2_LoadIndent()
    Defined: /opt/homebrew/Cellar/neovim/0.12.6/share/nvim/runtime/indent.vim:14
Called 2 times
Total time:   0.003862
 Self time:   0.003862

count  total (s)   self (s)
    2              0.000004     if exists("b:undo_indent")
                                  exe b:undo_indent
                                  unlet! b:undo_indent b:did_indent
    2              0.000001     endif
    2              0.000005     let s = expand("<amatch>")
    2              0.000002     if s != ""
    2              0.000002       if exists("b:did_indent")
                            	unlet b:did_indent
    2              0.000001       endif
                            
                                  " When there is a dot it is used to separate filetype names.  Thus for
                                  " "aaa.bbb" load "indent/aaa.vim" and then "indent/bbb.vim".
    4              0.000007       for name in split(s, '\.')
                                    " XXX: "[.]" in the pattern makes it a wildcard on Windows
    2              0.003824         exe $'runtime! indent/{name}[.]{{vim,lua}}'
    4              0.000003       endfor
    2              0.000001     endif

FUNCTION  <SNR>488_enable_file()
    Defined: ~/.config/coc/extensions/node_modules/coc-fzf-preview/plugin/fzf_preview.vim:188
Called 6 times
Total time:   0.000027
 Self time:   0.000027

count  total (s)   self (s)
    6              0.000016   if bufnr('%') != expand('<abuf>') || a:path == ''
    3              0.000003     return v:false
    3              0.000001   else
    3              0.000002     return v:true
                              endif

FUNCTION  airline#extensions#po#apply()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/po.vim:64
Called 3 times
Total time:   0.000010
 Self time:   0.000010

count  total (s)   self (s)
    3              0.000002   if &ft ==# 'po'
                                call airline#extensions#prepend_to_section('z', '%{airline#extensions#po#stats()}')
                                " Also reset the cache variable, if a window has been split, e.g. the winwidth changed
                                autocmd airline BufWritePost * call s:autocmd_handler()
                                autocmd airline WinEnter * call airline#extensions#po#on_winenter()
    3              0.000001   endif

FUNCTION  <SNR>196_notify()
    Defined: ~/.cache/vimfiles/repos/github.com/neoclide/coc.nvim_release/autoload/coc/client.vim:218
Called 1267 times
Total time:   0.037246
 Self time:   0.034596

count  total (s)   self (s)
 1267   0.009382   0.006732   let channel = coc#client#get_channel(self)
 1267              0.000702   if empty(channel)
                                return ''
 1267              0.000207   endif
 1267              0.000387   try
 1267              0.000427     if s:is_vim
                                  call ch_sendraw(channel, json_encode([0, [a:method, a:args]])."\n")
 1267              0.000320     else
 1267              0.007950       call call('rpcnotify', [channel, a:method] + a:args)
 1267              0.000298     endif
                              catch /.*/
                                if v:exception =~# 'E475'
                                  if get(g:, 'coc_vim_leaving', 0)
                                    return
                                  endif
                                  if coc#client#is_running(self.name)
                                    " The connection is still alive, E475 is an argument error rather
                                    " than a lost connection, don't reset the client.
                                    echohl Error | echo 'Error on notify ('.a:method.'): '.v:exception | echohl None
                                    return
                                  endif
                                  echohl Error | echom '['.self.name.'] server connection lost' | echohl None
                                  let name = self.name
                                  call s:on_exit(name, 0)
                                  execute 'silent do User ConnectionLost'.toupper(name[0]).name[1:]
                                elseif v:exception =~# 'E12'
                                  " neovim's bug, ignore it
                                else
                                  echohl Error | echo 'Error on notify ('.a:method.'): '.v:exception | echohl None
                                endif
 1267              0.000459   endtry

FUNCTION  airline#extensions#tabline#formatters#webdevicons#format()
    Defined: ~/.cache/vimfiles/repos/github.com/ryanoasis/vim-devicons/autoload/airline/extensions/tabline/formatters/webdevicons.vim:6
Called 428 times
Total time:   0.074009
 Self time:   0.007691

count  total (s)   self (s)
                              " Call original formatter.
  428   0.040778   0.004379   let originalFormatter = airline#extensions#tabline#formatters#{g:_webdevicons_airline_orig_formatter}#format(a:bufnr, a:buffers)
  428   0.032910   0.002991   return originalFormatter . g:WebDevIconsTabAirLineBeforeGlyphPadding . WebDevIconsGetFileTypeSymbol(bufname(a:bufnr)) . g:WebDevIconsTabAirLineAfterGlyphPadding

FUNCTION  matchup#loader#init_module()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup/loader.vim:10
Called 1 time
Total time:   0.000021
 Self time:   0.000021

count  total (s)   self (s)
    1              0.000002   augroup matchup_filetype
    1              0.000009     au!
    1              0.000005     autocmd FileType * call matchup#loader#init_buffer()
    1              0.000001     if g:matchup_delim_start_plaintext
    1              0.000003       autocmd BufWinEnter,CmdWinEnter * call matchup#loader#bufwinenter()
    1              0.000000     endif
    1              0.000000   augroup END

FUNCTION  SpaceVim#plugins#scrollbar#show()
    Defined: ~/.SpaceVim/autoload/SpaceVim/plugins/scrollbar.vim:24
Called 773 times
Total time:   0.029431
 Self time:   0.029431

count  total (s)   self (s)
  773              0.029212     lua require('spacevim.plugin.scrollbar').show()

FUNCTION  <SNR>518_init_options()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup.vim:22
Called 1 time
Total time:   0.000220
 Self time:   0.000145

count  total (s)   self (s)
    1   0.000009   0.000004   call s:init_option('matchup_matchparen_enabled', !(&t_Co < 8 && !has('gui_running')))
    1              0.000001   let l:offs = {'method': 'status'}
    1              0.000001   if !get(g:, 'matchup_matchparen_status_offscreen', 1)
    1              0.000001     let l:offs = {}
    1              0.000000   endif
    1              0.000001   if get(g:, 'matchup_matchparen_status_offscreen_manual', 0)
                                let l:offs.method = 'status_manual'
    1              0.000000   endif
    1              0.000001   if exists('g:matchup_matchparen_scrolloff')
                                let l:offs.scrolloff = g:matchup_matchparen_scrolloff
    1              0.000000   endif
    1   0.000004   0.000002   call s:init_option('matchup_matchparen_offscreen', l:offs)
    1   0.000004   0.000002   call s:init_option('matchup_matchparen_singleton', 0)
    1   0.000004   0.000002   call s:init_option('matchup_matchparen_deferred', 0)
    1   0.000004   0.000002   call s:init_option('matchup_matchparen_deferred_show_delay', 50)
    1   0.000004   0.000002   call s:init_option('matchup_matchparen_deferred_hide_delay', 700)
    1   0.000004   0.000002   call s:init_option('matchup_matchparen_deferred_fade_time', 0)
    1   0.000023   0.000021   call s:init_option('matchup_matchparen_stopline', 400)
    1   0.000004   0.000002   call s:init_option('matchup_matchparen_pumvisible', 1)
    1   0.000004   0.000002   call s:init_option('matchup_matchparen_nomode', '')
    1   0.000004   0.000002   call s:init_option('matchup_matchparen_hi_surround_always', 0)
    1   0.000004   0.000002   call s:init_option('matchup_matchparen_hi_background', 0)
    1   0.000004   0.000002   call s:init_option('matchup_matchparen_start_sign', '▶')
    1   0.000004   0.000002   call s:init_option('matchup_matchparen_end_sign', '◀')
                            
    1   0.000005   0.000003   call s:init_option('matchup_matchparen_timeout', get(g:, 'matchparen_timeout', 300))
    1   0.000005   0.000003   call s:init_option('matchup_matchparen_insert_timeout', get(g:, 'matchparen_insert_timeout', 60))
                            
    1   0.000004   0.000002   call s:init_option('matchup_delim_count_fail', 0)
    1   0.000004   0.000002   call s:init_option('matchup_delim_count_max', 8)
    1   0.000004   0.000002   call s:init_option('matchup_delim_start_plaintext', 1)
    1   0.000004   0.000002   call s:init_option('matchup_delim_noskips', 0)
    1   0.000004   0.000002   call s:init_option('matchup_delim_nomids', 0)
                            
    1   0.000004   0.000002   call s:init_option('matchup_motion_enabled', 1)
    1   0.000004   0.000002   call s:init_option('matchup_motion_cursor_end', 1)
    1   0.000017   0.000014   call s:init_option('matchup_motion_override_Npercent', 6)
    1   0.000004   0.000002   call s:init_option('matchup_motion_keepjumps', 0)
                            
    1   0.000004   0.000002   call s:init_option('matchup_text_obj_enabled', 1)
    1   0.000004   0.000002   call s:init_option('matchup_text_obj_linewise_operators', ['d', 'y'])
                            
    1   0.000003   0.000002   call s:init_option('matchup_transmute_enabled', 0)
    1   0.000004   0.000002   call s:init_option('matchup_transmute_breakundo', 0)
                            
    1   0.000004   0.000002   call s:init_option('matchup_mouse_enabled', 1)
                            
    1   0.000003   0.000002   call s:init_option('matchup_surround_enabled', 0)
                            
    1   0.000004   0.000002   call s:init_option('matchup_where_enabled', 1)
    1   0.000004   0.000002   call s:init_option('matchup_where_separator', '')
                            
    1   0.000004   0.000002   call s:init_option('matchup_matchpref', {})
                            
    1              0.000001   if has('nvim')
    1   0.000005   0.000003     call s:init_option('matchup_treesitter_enabled', has('nvim-0.11.2') ? v:true : v:false)
    1   0.000004   0.000002     call s:init_option('matchup_treesitter_disabled', [])
    1   0.000004   0.000002     call s:init_option('matchup_treesitter_include_match_words', v:false)
    1   0.000004   0.000002     call s:init_option('matchup_treesitter_enable_quotes', v:true)
    1   0.000004   0.000002     call s:init_option('matchup_treesitter_disable_virtual_text', v:false)
    1   0.000016   0.000014     call s:init_option('matchup_treesitter_stopline', 400)
    1              0.000000   endif

FUNCTION  <SNR>357_GetHiCmd()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/highlighter.vim:140
Called 5 times
Total time:   0.000224
 Self time:   0.000224

count  total (s)   self (s)
                                " a:list needs to have 5 items!
    5              0.000005     let res = ''
    5              0.000003     let i = -1
   30              0.000012     while i < 4
   25              0.000011       let i += 1
   25              0.000025       let item = get(a:list, i, '')
   25              0.000011       if item is ''
    4              0.000001         continue
   21              0.000004       endif
   21              0.000007       if i == 0
    5              0.000006         let res .= ' guifg='.item
   16              0.000005       elseif i == 1
    5              0.000005         let res .= ' guibg='.item
   11              0.000003       elseif i == 2
    5              0.000005         let res .= ' ctermfg='.item
    6              0.000002       elseif i == 3
    5              0.000004         let res .= ' ctermbg='.item
    1              0.000000       elseif i == 4
    1              0.000002         let res .= printf(' gui=%s cterm=%s term=%s', item, item, item)
   21              0.000004       endif
   26              0.000008     endwhile
    5              0.000003     return res

FUNCTION  airline#util#winwidth()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/util.vim:53
Called 16612 times
Total time:   0.046426
 Self time:   0.046426

count  total (s)   self (s)
16612              0.014769     let nr = get(a:000, 0, 0)
                                " When statusline is on top, or using global statusline for Neovim
                                " always return the number of columns
16612              0.016845     if get(g:, 'airline_statusline_ontop', 0) || &laststatus > 2
16612              0.005799       return &columns
                                else
                                  return winwidth(nr)
                                endif

FUNCTION  <SNR>195_visible_ranges()
    Defined: ~/.cache/vimfiles/repos/github.com/neoclide/coc.nvim_release/autoload/coc/util.vim:696
Called 1 time
Total time:   0.000380
 Self time:   0.000380

count  total (s)   self (s)
    1              0.000002   let info = getwininfo(a:winid)[0]
    1              0.000000   let res = []
    1              0.000001   if !has_key(info, 'topline') || !has_key(info, 'botline')
                                return res
    1              0.000000   endif
    1              0.000000   let begin = 0
    1              0.000001   let curr = info['topline']
    1              0.000000   let max = info['botline']
    1              0.000001   if win_getid() != a:winid
                                return [[curr, max]]
    1              0.000000   endif
   68              0.000022   while curr <= max
   67              0.000041     let closedend = foldclosedend(curr)
   67              0.000021     if closedend == -1
   67              0.000037       let begin = begin == 0 ? curr : begin
   67              0.000021       if curr == max
    1              0.000002         call add(res, [begin, curr])
   67              0.000011       endif
   67              0.000026       let curr = curr + 1
                                else
                                  if begin != 0
                                    call add(res, [begin, curr - 1])
                                    let begin = closedend + 1
                                  endif
                                  let curr = closedend + 1
   67              0.000010     endif
   68              0.000012   endwhile
    1              0.000000   return res

FUNCTION  35()
    Defined: ~/.SpaceVim/autoload/SpaceVim/api/file.vim:381
Called 1 time
Total time:   0.000044
 Self time:   0.000044

count  total (s)   self (s)
    1              0.000001   if empty(a:path)
                                return ''
    1              0.000000   endif
    1              0.000001   let mod = a:0 > 0 ? a:1 : ':p'
    1              0.000035   let path = fnamemodify(a:path, mod . ':gs?[\\/]?/?')
    1              0.000003   if isdirectory(path) && path[-1:] !=# '/'
                                return path . '/'
    1              0.000001   elseif a:path[-1:] ==# '/' && path[-1:] !=# '/'
                                return path . '/'
    1              0.000000   else
    1              0.000000     return path
                              endif

FUNCTION  dein#autoload#_on_func()
    Defined: ~/.SpaceVim/bundle/dein.vim/autoload/dein/autoload.vim:169
Called 19 times
Total time:   0.011477
 Self time:   0.001874

count  total (s)   self (s)
   19              0.000134   let function_prefix = substitute(a:name, '[^#]*$', '', '')
   19              0.000049   if function_prefix =~# '^dein#' || function_prefix =~# '^vital#'
                                return
   19              0.000005   endif
                            
   19   0.011256   0.001653   call dein#autoload#_source(filter(dein#util#_get_lazy_plugins(),  { _, val -> stridx(function_prefix, val.normalized_name.'#') == 0   || (index(get(val, 'on_func', []), a:name) >= 0) }))

FUNCTION  <SNR>357_CheckDefined()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/highlighter.vim:108
Called 76 times
Total time:   0.000471
 Self time:   0.000471

count  total (s)   self (s)
                                " Checks, whether the definition of the colors is valid and is not empty or NONE
                                " e.g. if the colors would expand to this:
                                " hi airline_c ctermfg=NONE ctermbg=NONE
                                " that means to clear that highlighting group, therefore, fallback to Normal
                                " highlighting group for the cterm values
                            
                                " This only works, if the Normal highlighting group is actually defined, so
                                " return early, if it has been cleared
   76              0.000100     if !exists("g:airline#highlighter#normal_fg_hi")
                                  let g:airline#highlighter#normal_fg_hi = synIDattr(synIDtrans(hlID('Normal')), 'fg', 'cterm')
   76              0.000015     endif
   76              0.000088     if empty(g:airline#highlighter#normal_fg_hi) || g:airline#highlighter#normal_fg_hi < 0
   76              0.000032       return a:colors
                                endif
                            
                                for val in a:colors
                                  if !empty(val) && val !=# 'NONE'
                                    return a:colors
                                  endif
                                endfor
                                " this adds the bold attribute to the term argument of the :hi command,
                                " but at least this makes sure, the group will be defined
                                let fg = g:airline#highlighter#normal_fg_hi
                                let bg = synIDattr(synIDtrans(hlID('Normal')), 'bg', 'cterm')
                                if empty(bg) || bg < 0
                                  " in case there is no background color defined for Normal
                                  let bg = a:colors[3]
                                endif
                                return a:colors[0:1] + [fg, bg] + [a:colors[4]]

FUNCTION  <SNR>526_forward()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup/ts_engine.vim:10
Called 4 times
Total time:   0.002211
 Self time:   0.002211

count  total (s)   self (s)
    4              0.002204   let l:ret = luaeval( 'require"treesitter-matchup.internal".' . a:fn . '(unpack(_A))', a:000)
    4              0.000004   return l:ret

FUNCTION  dein#util#_split_rtp()
    Defined: ~/.SpaceVim/bundle/dein.vim/autoload/dein/util.vim:566
Called 1 time
Total time:   0.001395
 Self time:   0.000437

count  total (s)   self (s)
    1              0.000007   if stridx(a:runtimepath, '\,') < 0
    1              0.000044     let rtps = split(a:runtimepath, ',')
                              else
                                let split = split(a:runtimepath, '\\\@<!\%(\\\\\)*\zs,')
                                let rtps = map(split, { _, val -> substitute(val, '\\\([\\,]\)', '\1', 'g') })
    1              0.000000   endif
    1   0.001340   0.000382   return map(rtps, { _, val -> dein#util#_substitute_path(val) })

FUNCTION  matchup#delim#get_matching()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup/delim.vim:64
Called 37 times
Total time:   0.013405
 Self time:   0.003362

count  total (s)   self (s)
   37              0.000064   if empty(a:delim) || !has_key(a:delim, 'lnum') | return {} | endif
                            
   37              0.000058   let l:opts = a:0 && type(a:1) == type({}) ? a:1 : {}
   37              0.000041   let l:stopline = get(l:opts, 'stopline', s:stopline)
                            
                              " get all the matching position(s)
                              " *important*: in the case of mid, we search up before searching down
                              " this gives us a context object which we use for the other side
                              " TODO: what if no open is found here?
   37              0.000016   let l:matches = []
   37   0.000127   0.000091   let l:save_pos = matchup#pos#get_cursor()
   74              0.000097   for l:down in {'open': [1], 'close': [0], 'mid': [0,1]}[a:delim.side]
   37   0.000470   0.000119     call matchup#pos#set_cursor(a:delim)
                            
                                " second iteration: [] refers to the current match
   37              0.000022     if !empty(l:matches)
                                  call add(l:matches, [])
   37              0.000007     endif
                            
   37   0.009529   0.000320     let l:res = a:delim.get_matching(l:down, l:stopline)
   37              0.000022     if empty(l:res)
   37              0.000037     elseif l:res[0][1] > 0
   37              0.000044       call extend(l:matches, l:res)
                                elseif l:down
                                  let l:matches = []
   37              0.000007     endif
   74              0.000028   endfor
   37   0.000542   0.000096   call matchup#pos#set_cursor(l:save_pos)
                            
   37              0.000024   if a:delim.side ==# 'open'
   37              0.000036     call insert(l:matches, [])
   37              0.000007   endif
   37              0.000018   if a:delim.side ==# 'close'
                                call add(l:matches, [])
   37              0.000006   endif
                            
                              " create the match result(s)
   37              0.000024   let l:matching_list = []
  111              0.000068   for l:i in range(len(l:matches))
   74              0.000053     if empty(l:matches[l:i])
   37              0.000036       let a:delim.match_index = l:i
   37              0.000045       call add(l:matching_list, a:delim)
   37              0.000013       continue
   37              0.000008     end
                            
   37              0.000043     let [l:match, l:lnum, l:cnum] = l:matches[l:i]
                            
   37              0.000110     let l:matching = copy(a:delim)
   37              0.000045     let l:matching.class = copy(a:delim.class)
                            
   37              0.000022     let l:matching.lnum = l:lnum
   37              0.000017     let l:matching.cnum = l:cnum
   37              0.000021     let l:matching.match = l:match
   37              0.000056     let l:matching.side = l:i == 0 ? 'open' : l:i == len(l:matches)-1 ? 'close' : 'mid'
   37              0.000027     let l:matching.class[1] = '__mid__'
   37              0.000021     let l:matching.match_index = l:i
                            
   37              0.000033     call add(l:matching_list, l:matching)
   74              0.000036   endfor
                            
                              " set up links between matches
  111              0.000061   for l:i in range(len(l:matching_list))
   74              0.000049     let l:c = l:matching_list[l:i]
   74              0.000041     let l:c.links = {}
   74              0.000094     let l:c.links.next = l:matching_list[(l:i+1) % len(l:matching_list)]
   74              0.000057     let l:c.links.prev = l:matching_list[l:i-1]
   74              0.000046     let l:c.links.open = l:matching_list[0]
   74              0.000051     let l:c.links.close = l:matching_list[-1]
  111              0.000026   endfor
                            
                              " allow empty marker ending
                              " TODO: use a sentinel value instead of empty
   37              0.000047   if len(l:matching_list) >= 2 && empty(l:matching_list[-1].match)
                                if get(l:opts, 'highlighting', 0) && len(l:matching_list) <= 2
                                  return []
                                endif
                                let l:matching_list[0].links.prev = l:matching_list[-2]
                                let l:matching_list[-2].links.next = l:matching_list[0]
   37              0.000006   endif
                            
   37              0.000017   return l:matching_list

FUNCTION  airline#extensions#tabline#formatters#spacevim#format()
    Defined: ~/.SpaceVim/autoload/airline/extensions/tabline/formatters/spacevim.vim:10
Called 428 times
Total time:   0.035711
 Self time:   0.010883

count  total (s)   self (s)
  428              0.000486   let g:_spacevim_list_buffers = a:buffers
                              " unique_tail_improved
  428   0.008597   0.003921   let id = SpaceVim#api#messletters#get().bubble_num(a:bufnr, g:spacevim_buffer_index_type) . ' '
  428   0.023065   0.002913   let fn = airline#extensions#tabline#formatters#unique_tail_improved#format(a:bufnr, a:buffers)
  428              0.000718   if g:spacevim_enable_tabline_ft_icon || get(g:, 'spacevim_enable_tabline_filetype_icon', 0)
                                let icon = SpaceVim#api#import('file').fticon(bufname(a:bufnr))
                                if !empty(icon)
                                  let fn = icon . ' ' . fn
                                endif
  428              0.000072   endif
  428              0.000240   if empty(fn)
                                return 'No Name'
  428              0.000316   elseif !g:airline#extensions#tabline#buffer_idx_mode
                                return id . fn
  428              0.000084   else
  428              0.000144     return fn
                              endif

FUNCTION  matchup#delim#skip_default()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup/delim.vim:884
Called 109 times
Total time:   0.001789
 Self time:   0.000471

count  total (s)   self (s)
  109   0.001773   0.000454   return matchup#util#in_comment_or_string(line('.'), col('.')) ? !s:invert_skip : s:invert_skip

FUNCTION  SpaceVim#api#messletters#get()
    Defined: ~/.SpaceVim/autoload/SpaceVim/api/messletters.vim:126
Called 428 times
Total time:   0.001253
 Self time:   0.001253

count  total (s)   self (s)
  428              0.001135   return deepcopy(s:chars)

FUNCTION  coc#string#character_index()
    Defined: ~/.cache/vimfiles/repos/github.com/neoclide/coc.nvim_release/autoload/coc/string.vim:8
Called 28 times
Total time:   0.000047
 Self time:   0.000047

count  total (s)   self (s)
   28              0.000022   if a:byteIdx <= 0
   28              0.000011     return 0
                              endif
                              let i = 0
                              for char in split(strpart(a:line, 0, a:byteIdx), '\zs')
                                let i += char2nr(char) > 65535 ? 2 : 1
                              endfor
                              return i

FUNCTION  airline#extensions#tabline#get_buffer_name()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/tabline.vim:231
Called 428 times
Total time:   0.082342
 Self time:   0.006660

count  total (s)   self (s)
  428   0.003120   0.002144     let buffers = a:0 ? a:1 : airline#extensions#tabline#buflist#list()
  428              0.000604     let formatter = get(g:, 'airline#extensions#tabline#formatter', 'default')
  428   0.078494   0.003789     return airline#extensions#tabline#formatters#{formatter}#format(a:nr, buffers)

FUNCTION  airline#mode_changed()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline.vim:307
Called 1 time
Total time:   0.000011
 Self time:   0.000008

count  total (s)   self (s)
                              " airline#visual_active
                              " Boolean: for when to get visual wordcount
                              " needed for the wordcount extension
    1              0.000005   let g:airline#visual_active = (mode() =~? '[vs]')
    1   0.000005   0.000002   call airline#update_tabline()

FUNCTION  airline#parts#executable()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/parts.vim:210
Called 1380 times
Total time:   0.027366
 Self time:   0.027366

count  total (s)   self (s)
 1380              0.025180   if exists("*getfperm") && getfperm(bufname('%')) =~ 'x'
                                return g:airline_symbols.executable
 1380              0.000342   else
 1380              0.000431     return ''
                              endif

FUNCTION  matchup#transmute#reset()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup/transmute.vim:51
Called 1 time
Total time:   0.000004
 Self time:   0.000004

count  total (s)   self (s)
    1              0.000002   if !g:matchup_transmute_enabled | return 0 | endif
    1              0.000002   let w:matchup_transmute_last_changenr = changenr()

FUNCTION  <SNR>518_text_obj_init_module()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup.vim:357
Called 1 time
Total time:   0.000058
 Self time:   0.000046

count  total (s)   self (s)
    1              0.000001   if !g:matchup_text_obj_enabled | return | endif
                            
    1   0.000003   0.000002   call matchup#perf#tic('loading_module')
                            
    2              0.000002   for [l:map, l:name, l:opt] in [ ['%', 'delimited', 'delim_all'],]
    1              0.000001     let l:p1 = 'noremap <silent> <plug>(matchup-'
    1              0.000001     let l:p2 = l:map . ') :<c-u>call matchup#text_obj#' . l:name
    1              0.000004     let l:p3 = empty(l:opt) ? ')<cr>' : ', ''' . l:opt . ''')<cr>'
    1              0.000007     execute 'x' . l:p1 . 'i' . l:p2 . '(1, 1' . l:p3
    1              0.000005     execute 'x' . l:p1 . 'a' . l:p2 . '(0, 1' . l:p3
    1              0.000005     execute 'o' . l:p1 . 'i' . l:p2 . '(1, 0' . l:p3
    1              0.000005     execute 'o' . l:p1 . 'a' . l:p2 . '(0, 0' . l:p3
    2              0.000001   endfor
                            
    1              0.000005   nnoremap <silent> <plug>(matchup-double-click) :<c-u>call matchup#text_obj#double_click()<cr>
                            
    1   0.000012   0.000002   call matchup#perf#toc('loading_module', 'motion')

FUNCTION  SpaceVim#util#loadConfig()
    Defined: ~/.SpaceVim/autoload/SpaceVim/util.vim:31
Called 1 time
Total time:   0.003953
 Self time:   0.000192

count  total (s)   self (s)
    1              0.000051   if filereadable(g:_spacevim_root_dir. 'config/' . a:file)
    1   0.003883   0.000121     execute 'source ' . g:_spacevim_root_dir  . '/config/' . a:file
                              else
                                let lua_config = 'lua/config/' . fnamemodify(a:file, ":r") . '.lua'
                                if filereadable(g:_spacevim_root_dir . lua_config) || filereadable(g:_spacevim_global_dir . lua_config)
                                  execute 'lua require("config.'. fnamemodify(a:file, ":r") .'").setup()'
                                endif
    1              0.000000   endif
                            
    1              0.000006   if filereadable(g:_spacevim_global_dir. 'config/' . a:file)
                                " override spacevim default config using custom config
                                execute 'source ' . g:_spacevim_global_dir  . '/config/' . a:file
    1              0.000000   endif

FUNCTION  airline#extensions#default#apply()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/default.vim:104
Called 8 times
Total time:   0.002871
 Self time:   0.000286

count  total (s)   self (s)
    8              0.000008   let winnr = a:context.winnr
    8              0.000007   let active = a:context.active
                            
    8   0.000054   0.000040   if airline#util#getwinvar(winnr, 'airline_render_left', active || (!active && !g:airline_inactive_collapse))
    6   0.001057   0.000042     call s:build_sections(a:builder, a:context, s:layout[0])
    2              0.000001   else
    2   0.000108   0.000017     let text = !empty(s:get_section(winnr, 'c')) ? s:get_section(winnr, 'c') : ' %f%m '
    2   0.000012   0.000007     call a:builder.add_section('airline_c'.(a:context.bufnr), text)
    8              0.000002   endif
                            
    8   0.000201   0.000043   call a:builder.split(s:get_section(winnr, 'gutter', '', ''))
                            
    8   0.000038   0.000027   if airline#util#getwinvar(winnr, 'airline_render_right', 1)
    5   0.001327   0.000037     call s:build_sections(a:builder, a:context, s:layout[1])
    8              0.000002   endif
                            
    8              0.000003   return 1

FUNCTION  SpaceVim#mapping#guide#theme#solarized#palette()
    Defined: ~/.SpaceVim/autoload/SpaceVim/mapping/guide/theme/solarized.vim:62
Called 3 times
Total time:   0.000078
 Self time:   0.000078

count  total (s)   self (s)
    3              0.000006   if &background ==# 'light'
                                return [ [s:gui_base03, s:gui_base01, s:cterm_base01, s:cterm_base03], [s:gui_base02, s:gui_base1,  s:cterm_base1,  s:cterm_base02], [s:gui_base02, s:gui_base0,  s:cterm_base0,  s:cterm_base02], [s:gui_base2,  s:cterm_base2], [s:gui_base03, s:gui_blue,   s:cterm_base03, s:cterm_blue], [s:gui_base03, s:gui_orange, s:cterm_base03, s:cterm_orange], [s:gui_base03, s:gui_cyan,   s:cterm_base03, s:cterm_cyan], ['#282828', '#689d6a', 235, 72], ['#282828', '#8f3f71', 235, 132], ]
    3              0.000002   else
    3              0.000038     return [ [s:gui_base3,  s:gui_base1,  s:cterm_base1,  s:cterm_base3], [s:gui_base2,  s:gui_base01, s:cterm_base01, s:cterm_base2], [s:gui_base2,  s:gui_base00, s:cterm_base00, s:cterm_base2], [s:gui_base02, s:cterm_base02], [s:gui_base3,  s:gui_blue,   s:cterm_base3, s:cterm_blue], [s:gui_base3,  s:gui_orange, s:cterm_base3, s:cterm_orange], [s:gui_base3,  s:gui_cyan,   s:cterm_base3, s:cterm_cyan], ['#282828', '#689d6a', 235, 72], ['#282828', '#8f3f71', 235, 132], ]
                              endif

FUNCTION  cursorword#timer_callback()
    Defined: ~/.SpaceVim/bundle/vim-cursorword/autoload/cursorword.vim:48
Called 20 times
Total time:   0.000401
 Self time:   0.000171

count  total (s)   self (s)
   20   0.000382   0.000152     call cursorword#matchadd()

FUNCTION  coc#util#bufsize()
    Defined: ~/.cache/vimfiles/repos/github.com/neoclide/coc.nvim_release/autoload/coc/util.vim:540
Called 400 times
Total time:   0.001720
 Self time:   0.001720

count  total (s)   self (s)
  400              0.000336   if bufnr('%') == a:bufnr
  400              0.001178     return line2byte(line("$") + 1)
                              endif
                              let bufname = bufname(a:bufnr)
                              if !getbufvar(a:bufnr, '&modified') && filereadable(bufname)
                                return getfsize(bufname)
                              endif
                              return strlen(join(getbufline(a:bufnr, 1, '$'), '\n'))

FUNCTION  matchup#loader#_treesitter_may_be_supported()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup/loader.vim:74
Called 2 times
Total time:   0.000002
 Self time:   0.000002

count  total (s)   self (s)
    2              0.000001   return s:ts_may_be_supported

FUNCTION  matchup#perf#timeout_check()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup/perf.vim:91
Called 111 times
Total time:   0.000637
 Self time:   0.000637

count  total (s)   self (s)
  111              0.000115   if !s:timeout_enabled | return 0 | endif
  111              0.000242   let l:elapsed = 1000.0 * s:Reltimefloat(reltime(s:timeout_pulse_time))
  111              0.000078   let s:timeout -= l:elapsed
  111              0.000094   let s:timeout_pulse_time = reltime()
  111              0.000065   return s:timeout <= 0.0

FUNCTION  <SNR>236_rooter()
    Defined: ~/.cache/vimfiles/repos/github.com/airblade/vim-rooter/plugin/rooter.vim:76
Called 4 times
Total time:   0.000842
 Self time:   0.000070

count  total (s)   self (s)
    4   0.000288   0.000013   if !s:activate() | return | endif
                            
    4              0.000004   let bufnr = a:0 ? a:1 : '%'
                            
    4              0.000007   let root = getbufvar(bufnr, 'rootDir')
    4              0.000002   if empty(root)
    1   0.000418   0.000003     let root = s:root()
    1              0.000002     call setbufvar(bufnr, 'rootDir', root)
    4              0.000001   endif
                            
    4              0.000002   if empty(root)
                                call s:rootless()
                                return
    4              0.000001   endif
                            
    4   0.000104   0.000022   call s:cd(root)

FUNCTION  airline#extensions#tabline#formatters#unique_tail_improved#format()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/tabline/formatters/unique_tail_improved.vim:8
Called 428 times
Total time:   0.019387
 Self time:   0.003839

count  total (s)   self (s)
  428              0.000399   if len(a:buffers) <= 1 " don't need to compare bufnames if has less than one buffer opened
  428   0.018819   0.003271     return airline#extensions#tabline#formatters#default#format(a:bufnr, a:buffers)
                              endif
                            
                              let curbuf_tail = fnamemodify(bufname(a:bufnr), ':t')
                              let do_deduplicate = 0
                              let path_tokens = {}
                            
                              for nr in a:buffers
                                let name = bufname(nr)
                                if !empty(name) && nr != a:bufnr && fnamemodify(name, ':t') == curbuf_tail " only perform actions if curbuf_tail isn't unique
                                  let do_deduplicate = 1
                                  let tokens = reverse(split(substitute(fnamemodify(name, ':p:h'), '\\', '/', 'g'), '/'))
                                  let token_index = 0
                                  for token in tokens
                                    if token == '' | continue | endif
                                    if token == '.' | break | endif
                                    if !has_key(path_tokens, token_index)
                                      let path_tokens[token_index] = {}
                                    endif
                                    let path_tokens[token_index][token] = 1
                                    let token_index += 1
                                  endfor
                                endif
                              endfor
                            
                              if do_deduplicate == 1
                                let path = []
                                let token_index = 0
                                for token in reverse(split(substitute(fnamemodify(bufname(a:bufnr), ':p:h'), '\\', '/', 'g'), '/'))
                                  if token == '.' | break | endif
                                  let duplicated = 0
                                  let uniq = 1
                                  let single = 1
                                  if has_key(path_tokens, token_index)
                                    let duplicated = 1
                                    if len(keys(path_tokens[token_index])) > 1 | let single = 0 | endif
                                    if has_key(path_tokens[token_index], token) | let uniq = 0 | endif
                                  endif
                                  call insert(path, {'token': token, 'duplicated': duplicated, 'uniq': uniq, 'single': single})
                                  let token_index += 1
                                endfor
                            
                                let buf_name = [curbuf_tail]
                                let has_uniq = 0
                                let has_skipped = 0
                                for token1 in reverse(path)
                                  if !token1['duplicated'] && len(buf_name) > 1
                                    call insert(buf_name, s:skip_symbol)
                                    let has_skipped = 0
                                    break
                                  endif
                            
                                  if has_uniq == 1
                                    call insert(buf_name, s:skip_symbol)
                                    let has_skipped = 0
                                    break
                                  endif
                            
                                  if token1['uniq'] == 0 && token1['single'] == 1
                                    let has_skipped = 1
                                  else
                                    if has_skipped == 1
                                      call insert(buf_name, s:skip_symbol)
                                      let has_skipped = 0
                                    endif
                                    call insert(buf_name, token1['token'])
                                  endif
                            
                                  if token1['uniq'] == 1
                                    let has_uniq = 1
                                  endif
                                endfor
                            
                                if has_skipped == 1
                                  call insert(buf_name, s:skip_symbol)
                                endif
                            
                                return airline#extensions#tabline#formatters#default#wrap_name(a:bufnr, join(buf_name, '/'))
                              else
                                return airline#extensions#tabline#formatters#default#format(a:bufnr, a:buffers)
                              endif

FUNCTION  <SNR>192_Autocmd()
    Defined: ~/.cache/vimfiles/repos/github.com/neoclide/coc.nvim_release/plugin/coc.vim:260
Called 847 times
Total time:   0.040863
 Self time:   0.004886

count  total (s)   self (s)
  847              0.001443   if !get(g:, 'coc_workspace_initialized', 0)
                                return
  847              0.000212   endif
  847   0.038571   0.002594   call coc#rpc#notify('CocAutocmd', a:000)

FUNCTION  hexokinase#utils#get_background_hex()
    Defined: ~/.cache/vimfiles/repos/github.com/RRethy/vim-hexokinase/autoload/hexokinase/utils.vim:51
Called 2 times
Total time:   0.000018
 Self time:   0.000018

count  total (s)   self (s)
    2              0.000004     if !empty(get(g:, 'Hexokinase_alpha_bg', ''))
                                    return g:Hexokinase_alpha_bg
    2              0.000003     elseif len(g:Hexokinase_highlighters) == 1 && g:Hexokinase_highlighters[0] ==# 'sign_column'
                                    return synIDattr(hlID('SignColumn'), 'bg')
    2              0.000000     else
    2              0.000006         return synIDattr(hlID('Normal'), 'bg')
                                endif

FUNCTION  wilder#main#stop()
    Defined: ~/.cache/vimfiles/repos/github.com/Vim-Geek/wilder.nvim/autoload/wilder/main.vim:172
Called 2 times
Total time:   0.000007
 Self time:   0.000007

count  total (s)   self (s)
    2              0.000003   let s:select_next = 0
                            
    2              0.000002   if !s:active
    2              0.000001     return
                              endif
                            
                              if exists('#WilderCmdlineChanged')
                                augroup WilderCmdlineChanged
                                  autocmd!
                                augroup END
                                augroup! WilderCmdlineChanged
                              endif
                            
                              if s:timer isnot v:null
                                call timer_stop(s:timer)
                                let s:timer = v:null
                              endif
                            
                              if exists('#WilderCmdlineLeave')
                                augroup WilderCmdlineLeave
                                  autocmd!
                                augroup END
                                augroup! WilderCmdlineLeave
                              endif
                            
                              if exists('#WilderVimResized')
                                augroup WilderVimResized
                                  autocmd!
                                augroup END
                                augroup! WilderVimResized
                              endif
                            
                              let s:active = 0
                              let s:result = {'value': [], 'data': {}}
                              let s:selected = -1
                              let s:selection_was_made = 0
                              let s:clear_previous_renderer_state = 0
                              let s:completion_stack = []
                              let s:previous_cmdline = v:null
                              let s:completion = v:null
                              let s:error = v:null
                              let s:replaced_cmdline = v:null
                              let s:completion_from_reject_completion = v:null
                            
                              if !s:hidden
                                call s:post_hook()
                              endif
                            
                              let s:hidden = 0

FUNCTION  airline#util#wrap()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/util.vim:78
Called 8298 times
Total time:   0.028724
 Self time:   0.022052

count  total (s)   self (s)
 8298   0.019622   0.012949     if a:minwidth > 0 && airline#util#winwidth() < a:minwidth
                                  return ''
 8298              0.001527     endif
 8298              0.003100     return a:text

FUNCTION  <SNR>236_current()
    Defined: ~/.cache/vimfiles/repos/github.com/airblade/vim-rooter/plugin/rooter.vim:248
Called 1 time
Total time:   0.000013
 Self time:   0.000005

count  total (s)   self (s)
    1   0.000010   0.000002   let fn = s:current_file()
    1              0.000001   if empty(fn) | return getcwd() | endif  " opening vim without a file
    1              0.000001   return fnamemodify(fn, ':h')

FUNCTION  matchup#delim#skip()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup/delim.vim:868
Called 74 times
Total time:   0.003905
 Self time:   0.001467

count  total (s)   self (s)
   74              0.000043   if a:0 >= 2
   74              0.000071     let [l:lnum, l:cnum] = [a:1, a:2]
                              else
                                let [l:lnum, l:cnum] = matchup#pos#get_cursor()[1:2]
   74              0.000013   endif
                            
   74              0.000088   if empty(get(b:, 'matchup_delim_skip', ''))
   74   0.003565   0.001126     return matchup#util#in_comment_or_string(l:lnum, l:cnum) ? !s:invert_skip : s:invert_skip
                              endif
                            
                              let s:eff_curpos = [l:lnum, l:cnum]
                              execute 'return' (s:invert_skip ? '!(' : '(') b:matchup_delim_skip ')'

FUNCTION  xolox#misc#cursorhold#autocmd()
    Defined: ~/.cache/vimfiles/repos/github.com/xolox/vim-misc/autoload/xolox/misc/cursorhold.vim:48
Called 14 times
Total time:   0.000217
 Self time:   0.000217

count  total (s)   self (s)
                              " The 'top level event handler' that's called by Vim whenever the
                              " [CursorHold][] or [CursorHoldI][] event fires. It iterates through the
                              " event handlers registered using `xolox#misc#cursorhold#register()` and
                              " calls each event handler at the appropriate interval, keeping track of
                              " the time when each event handler was last run.
   14              0.000024   for handler in g:xolox#misc#cursorhold#handlers
                                let function = handler['function']
                                let last_run = get(handler, 'last_run', 0)
                                let interval = get(handler, 'interval', 4)
                                call xolox#misc#msg#debug("vim-misc %s: Checking handler %s with interval %i and last run %i ..", g:xolox#misc#version, function, interval, last_run)
                                " Rate limit in case &updatetime is set (very) low.
                                let time_until_next_run = (last_run + interval) - localtime()
                                if time_until_next_run > 0
                                  call xolox#misc#msg#debug("vim-misc %s: Rate limiting handler %s (time until next run: %i seconds).", g:xolox#misc#version, function, time_until_next_run)
                                else
                                  call xolox#misc#msg#debug("vim-misc %s: Running handler %s ..", g:xolox#misc#version, function)
                                  call call(function, get(handler, 'arguments', []))
                                  let handler['last_run'] = localtime()
                                endif
   14              0.000009   endfor

FUNCTION  matchup#matchparen#enable()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup/matchparen.vim:23
Called 1 time
Total time:   0.000035
 Self time:   0.000035

count  total (s)   self (s)
    1              0.000001   let g:matchup_matchparen_enabled = 1
                            
    1              0.000002   if g:matchup_matchparen_deferred && (!has('timers') || !exists('*timer_pause')     || has('nvim') && !has('nvim-0.2.1'))
                                let g:matchup_matchparen_deferred = 0
                                echohl WarningMsg
                                echom "match-up's deferred highlighting feature is " . 'not supported in your vim version'
                                echohl None
    1              0.000000   endif
                            
    1              0.000001   augroup matchup_matchparen
    1              0.000006     autocmd!
    1              0.000003     autocmd CursorMoved,CursorMovedI * call s:matchparen.highlight_deferred()
    1              0.000001     autocmd WinEnter * call s:matchparen.highlight(1)
    1              0.000002     autocmd TextChanged,TextChangedI * call s:matchparen.highlight_deferred()
    1              0.000001     if has('patch-8.0.1494')
    1              0.000001       autocmd TextChangedP * call s:matchparen.highlight_deferred()
    1              0.000000     endif
    1              0.000001     autocmd BufReadPost * call s:matchparen.transmute_reset()
    1              0.000002     autocmd WinLeave,BufLeave * call s:matchparen.clear()
    1              0.000001     autocmd InsertEnter,InsertChange * call s:matchparen.highlight(1, 1)
    1              0.000001     autocmd InsertLeave * call s:matchparen.highlight(1)
    1              0.000001     if v:version >= 800
    1              0.000002       autocmd OptionSet signcolumn call s:matchparen.highlight(1)
    1              0.000000     endif
    1              0.000000   augroup END
                            
    1              0.000001   if has('vim_starting')
                                " prevent this from autoloading during timer callback at startup
                                if g:matchup_matchparen_deferred
                                  call matchup#pos#val(0,0)
                                endif
                            
                                " prevent loading the delim module at vim startup
                                let w:last_changedtick = 2
                                let w:last_cursor = [0,1,1,0,1]
    1              0.000000   endif

FUNCTION  dein#get()
    Defined: ~/.SpaceVim/bundle/dein.vim/autoload/dein.vim:40
Called 8 times
Total time:   0.000014
 Self time:   0.000014

count  total (s)   self (s)
    8              0.000013   return empty(a:000) ? copy(g:dein#_plugins) : get(g:dein#_plugins, a:1, {})

FUNCTION  <SNR>296_ExtraMappings()
    Defined: ~/.cache/vimfiles/repos/github.com/Raimondi/delimitMate/plugin/delimitMate.vim:325
Called 3 times
Total time:   0.000937
 Self time:   0.000815

count  total (s)   self (s)
                              " If pair is empty, delete both delimiters:
    3              0.000012   inoremap <silent> <Plug>delimitMateBS <C-R>=delimitMate#BS()<CR>
    3              0.000059   if !hasmapto('<Plug>delimitMateBS','i')
    3              0.000036     if empty(maparg('<BS>', 'i'))
    3              0.000029       silent! imap <unique> <buffer> <BS> <Plug>delimitMateBS
    3              0.000001     endif
    3              0.000062     if empty(maparg('<C-H>', 'i'))
    3              0.000065       silent! imap <unique> <buffer> <C-h> <Plug>delimitMateBS
    3              0.000001     endif
    3              0.000001   endif
                              " If pair is empty, delete closing delimiter:
    3              0.000012   inoremap <silent> <expr> <Plug>delimitMateS-BS delimitMate#WithinEmptyPair() ? "\<Del>" : "\<S-BS>"
    3              0.000078   if !hasmapto('<Plug>delimitMateS-BS','i') && maparg('<S-BS>', 'i') == ''
    3              0.000029     silent! imap <unique> <buffer> <S-BS> <Plug>delimitMateS-BS
    3              0.000001   endif
                              " Expand return if inside an empty pair:
    3              0.000013   inoremap <expr><silent> <Plug>delimitMateCR <SID>TriggerAbb()."\<C-R>=delimitMate#ExpandReturn()\<CR>"
    3   0.000134   0.000095   if s:get('expand_cr', 0) && !hasmapto('<Plug>delimitMateCR', 'i') && maparg('<CR>', 'i') == ''
                                silent! imap <unique> <buffer> <CR> <Plug>delimitMateCR
    3              0.000001   endif
                              " Expand space if inside an empty pair:
    3              0.000010   inoremap <expr><silent> <Plug>delimitMateSpace <SID>TriggerAbb()."\<C-R>=delimitMate#ExpandSpace()\<CR>"
    3   0.000131   0.000081   if s:get('expand_space', 0) && !hasmapto('<Plug>delimitMateSpace', 'i') && maparg('<Space>', 'i') == ''
    3              0.000029     silent! imap <unique> <buffer> <Space> <Plug>delimitMateSpace
    3              0.000001   endif
                              " Jump over any delimiter:
    3              0.000012   inoremap <expr><silent> <Plug>delimitMateS-Tab <SID>TriggerAbb()."\<C-R>=delimitMate#JumpAny()\<CR>"
    3   0.000099   0.000066   if s:get('tab2exit', 0) && !hasmapto('<Plug>delimitMateS-Tab', 'i') && maparg('<S-Tab>', 'i') == ''
                                silent! imap <unique> <buffer> <S-Tab> <Plug>delimitMateS-Tab
    3              0.000001   endif
                              " Jump over next delimiters
    3              0.000008   inoremap <expr><buffer> <Plug>delimitMateJumpMany <SID>TriggerAbb()."\<C-R>=delimitMate#JumpMany()\<CR>"
    3              0.000094   if !hasmapto('<Plug>delimitMateJumpMany', 'i') && maparg("<C-G>g", 'i') == ''
    3              0.000005     imap <silent> <buffer> <C-G>g <Plug>delimitMateJumpMany
    3              0.000001   endif

FUNCTION  airline#extensions#tabline#buffers#invalidate()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/tabline/buffers.vim:47
Called 1 time
Total time:   0.000001
 Self time:   0.000001

count  total (s)   self (s)
    1              0.000001   let s:current_bufnr = -1

FUNCTION  <SNR>314_Highlight_Matching_Pair()
    Defined: /opt/homebrew/Cellar/neovim/0.12.6/share/nvim/runtime/plugin/matchparen.vim:45
Called 5 times
Total time:   0.000316
 Self time:   0.000267

count  total (s)   self (s)
    5              0.000014   if !exists("w:matchparen_ids")
                                let w:matchparen_ids = []
    5              0.000002   endif
                              " Remove any previous match.
    5   0.000072   0.000024   call s:Remove_Matches()
                            
                              " Avoid that we remove the popup menu.
                              " Return when there are no colors (looks like the cursor jumps).
    5              0.000019   if pumvisible() || (&t_Co < 8 && !has("gui_running"))
                                return
    5              0.000002   endif
                            
                              " Get the character under the cursor and check if it's in 'matchpairs'.
    5              0.000008   let c_lnum = line('.')
    5              0.000007   let c_col = col('.')
    5              0.000004   let before = 0
                            
    5              0.000013   let text = getline(c_lnum)
    5              0.000023   let c_before = text->strpart(0, c_col - 1)->slice(-1)
    5              0.000013   let c = text->strpart(c_col - 1)->slice(0, 1)
    5              0.000047   let plist = split(&matchpairs, '.\zs[:,]')
    5              0.000009   let i = index(plist, c)
    5              0.000004   if i < 0
                                " not found, in Insert mode try character before the cursor
    5              0.000011     if c_col > 1 && (mode() == 'i' || mode() == 'R')
                                  let before = strlen(c_before)
                                  let c = c_before
                                  let i = index(plist, c)
    5              0.000002     endif
    5              0.000003     if i < 0
                                  " not found, nothing to do
    5              0.000003       return
                                endif
                              endif
                            
                              " Figure out the arguments for searchpairpos().
                              if i % 2 == 0
                                let s_flags = 'nW'
                                let c2 = plist[i + 1]
                              else
                                let s_flags = 'nbW'
                                let c2 = c
                                let c = plist[i - 1]
                              endif
                              if c == '['
                                let c = '\['
                                let c2 = '\]'
                              endif
                            
                              " Find the match.  When it was just before the cursor move it there for a
                              " moment.
                              if before > 0
                                let save_cursor = getcurpos()
                                call cursor(c_lnum, c_col - before)
                                defer setpos('.', save_cursor)
                              endif
                            
                              if !has("syntax") || !exists("g:syntax_on")
                                let s_skip = "0"
                              elseif exists("b:ts_highlight") && &syntax != 'on'
                                let s_skip = "match(v:lua.vim.treesitter.get_captures_at_cursor(), '" .. 'string\|character\|singlequote\|escape\|symbol\|comment' .. "') != -1"
                              else
                                " do not attempt to match when the syntax item where the cursor is
                                " indicates there does not exist a matching parenthesis, e.g. for shells
                                " case statement: "case $var in foobar)"
                                "
                                " add the check behind a filetype check, so it only needs to be
                                " evaluated for certain filetypes
                                if ['sh']->index(&filetype) >= 0 && synstack(".", col("."))->indexof({_, id -> synIDattr(id, "name") =~? "shSnglCase"}) >= 0
                                  return
                                endif
                                " Build an expression that detects whether the current cursor position is
                                " in certain syntax types (string, comment, etc.), for use as
                                " searchpairpos()'s skip argument.
                                " We match "escape" for special items, such as lispEscapeSpecial, and
                                " match "symbol" for lispBarSymbol.
                                let s_skip = 'synstack(".", col("."))' . '->indexof({_, id -> synIDattr(id, "name") =~? ' . '"string\\|character\\|singlequote\\|escape\\|symbol\\|comment"}) >= 0'
                                " If executing the expression determines that the cursor is currently in
                                " one of the syntax types, then we want searchpairpos() to find the pair
                                " within those syntax types (i.e., not skip).  Otherwise, the cursor is
                                " outside of the syntax types and s_skip should keep its value so we skip
                                " any matching pair inside the syntax types.
                                " Catch if this throws E363: pattern uses more memory than 'maxmempattern'.
                                try
                                  execute 'if ' . s_skip . ' | let s_skip = "0" | endif'
                                catch /^Vim\%((\a\+)\)\=:E363/
                                  " We won't find anything, so skip searching, should keep Vim responsive.
                                  return
                                endtry
                              endif
                            
                              " Limit the search to lines visible in the window.
                              let stoplinebottom = line('w$')
                              let stoplinetop = line('w0')
                              if i % 2 == 0
                                let stopline = stoplinebottom
                              else
                                let stopline = stoplinetop
                              endif
                            
                              " Limit the search time to 300 msec to avoid a hang on very long lines.
                              " This fails when a timeout is not supported.
                              if mode() == 'i' || mode() == 'R'
                                let timeout = exists("b:matchparen_insert_timeout") ? b:matchparen_insert_timeout : g:matchparen_insert_timeout
                              else
                                let timeout = exists("b:matchparen_timeout") ? b:matchparen_timeout : g:matchparen_timeout
                              endif
                              try
                                let [m_lnum, m_col] = searchpairpos(c, '', c2, s_flags, s_skip, stopline, timeout)
                              catch /E118/
                                " Can't use the timeout, restrict the stopline a bit more to avoid taking
                                " a long time on closed folds and long lines.
                                " The "viewable" variables give a range in which we can scroll while
                                " keeping the cursor at the same position.
                                " adjustedScrolloff accounts for very large numbers of scrolloff.
                                let adjustedScrolloff = min([&scrolloff, (line('w$') - line('w0')) / 2])
                                let bottom_viewable = min([line('$'), c_lnum + &lines - adjustedScrolloff - 2])
                                let top_viewable = max([1, c_lnum-&lines+adjustedScrolloff + 2])
                                " one of these stoplines will be adjusted below, but the current values are
                                " minimal boundaries within the current window
                                if i % 2 == 0
                                  if has("byte_offset") && has("syntax_items") && &smc > 0
                            	let stopbyte = min([line2byte("$"), line2byte(".") + col(".") + &smc * 2])
                            	let stopline = min([bottom_viewable, byte2line(stopbyte)])
                                  else
                            	let stopline = min([bottom_viewable, c_lnum + 100])
                                  endif
                                  let stoplinebottom = stopline
                                else
                                  if has("byte_offset") && has("syntax_items") && &smc > 0
                            	let stopbyte = max([1, line2byte(".") + col(".") - &smc * 2])
                            	let stopline = max([top_viewable, byte2line(stopbyte)])
                                  else
                            	let stopline = max([top_viewable, c_lnum - 100])
                                  endif
                                  let stoplinetop = stopline
                                endif
                                let [m_lnum, m_col] = searchpairpos(c, '', c2, s_flags, s_skip, stopline)
                              endtry
                            
                              " If a match is found setup match highlighting.
                              if m_lnum > 0 && m_lnum >= stoplinetop && m_lnum <= stoplinebottom
                                if !g:matchparen_disable_cursor_hl
                                  call add(w:matchparen_ids, matchaddpos('MatchParen', [[c_lnum, c_col - before], [m_lnum, m_col]], 10))
                                else
                                  call add(w:matchparen_ids, matchaddpos('MatchParen', [[m_lnum, m_col]], 10))
                                endif
                                let w:paren_hl_on = 1
                              endif

FUNCTION  dein#util#_execute_hook()
    Defined: ~/.SpaceVim/bundle/dein.vim/autoload/dein/util.vim:512
Called 1 time
Total time:   0.003988
 Self time:   0.000022

count  total (s)   self (s)
                              " Skip twice call
    1              0.000001   if !has_key(a:plugin, 'called')
    1              0.000001     let a:plugin.called = {}
    1              0.000000   endif
    1              0.000002   if has_key(a:plugin.called, string(a:hook))
                                return
    1              0.000000   endif
                            
    1              0.000000   try
    1              0.000001     let g:dein#plugin = a:plugin
                            
    1              0.000001     if type(a:hook) == v:t_string
    1   0.003970   0.000003       call s:execute(a:hook)
                                else
                                  call call(a:hook, [])
    1              0.000000     endif
                            
    1              0.000004     let a:plugin.called[string(a:hook)] = v:true
                              catch
                                call dein#util#_error( 'Error occurred while executing hook: ' . get(a:plugin, 'name', ''))
                                call dein#util#_error(v:exception)
    1              0.000001   endtry

FUNCTION  <SNR>500_resolve()
    Defined: ~/.SpaceVim/bundle/neomru.vim/autoload/neomru.vim:252
Called 6 times
Total time:   0.000009
 Self time:   0.000009

count  total (s)   self (s)
    6              0.000008   return g:neomru#follow_links ? resolve(a:fpath) : a:fpath

FUNCTION  <SNR>303_CeilingDirectories()
    Defined: ~/.cache/vimfiles/repos/github.com/tpope/vim-fugitive/plugin/fugitive.vim:388
Called 1 time
Total time:   0.000093
 Self time:   0.000092

count  total (s)   self (s)
    1              0.000001   if !exists('s:ceiling_directories')
    1              0.000001     let s:ceiling_directories = []
    1              0.000000     let resolve = 1
    2              0.000004     for dir in split($GIT_CEILING_DIRECTORIES, has('win32') ? ';' : ':', 1)
    1              0.000001       if empty(dir)
    1              0.000000         let resolve = 0
                                  elseif resolve
                                    call add(s:ceiling_directories, s:Slash(resolve(dir)))
                                  else
                                    call add(s:ceiling_directories, s:Slash(dir))
    1              0.000000       endif
    2              0.000001     endfor
    1              0.000000   endif
    1   0.000079   0.000078   return s:ceiling_directories + get(g:, 'ceiling_directories', [s:Slash(fnamemodify(expand('~'), ':h'))])

FUNCTION  coc#float#reposition_cursor_floats()
    Defined: ~/.cache/vimfiles/repos/github.com/neoclide/coc.nvim_release/autoload/coc/float.vim:756
Called 375 times
Total time:   0.022542
 Self time:   0.009913

count  total (s)   self (s)
  375              0.000467   if empty(a:event) | return | endif
  375              0.000266   let view_cache = {}
  375   0.014635   0.002005   for winid in coc#float#get_float_win_list()
                                let source = getwinvar(winid, 'cursor_float_source', 0)
                                if !source | continue | endif
                                let evt = get(a:event, string(source), {})
                                if empty(evt) | continue | endif
                                let dy = -get(evt, 'topline', 0)
                                let dx = -get(evt, 'leftcol', 0)
                                if dy == 0 && dx == 0 | continue | endif
                                if !has_key(view_cache, source)
                                  let view_cache[source] = s:get_cursor_float_source_view(source)
                                endif
                                let view = view_cache[source]
                                if empty(view)
                                  call setwinvar(winid, 'cursor_float_source', 0)
                                  call setwinvar(winid, 'cursor_float_source_view', {})
                                  continue
                                endif
                                let previous = { 'topline': get(view, 'topline', 0) - get(evt, 'topline', 0), 'leftcol': get(view, 'leftcol', 0) - get(evt, 'leftcol', 0) }
                                let tracked = getwinvar(winid, 'cursor_float_source_view', previous)
                                if get(tracked, 'topline', 0) != get(previous, 'topline', 0) || get(tracked, 'leftcol', 0) != get(previous, 'leftcol', 0)
                                  call setwinvar(winid, 'cursor_float_source_view', view)
                                  continue
                                endif
                                call s:move_cursor_float(winid, dy, dx)
                                call setwinvar(winid, 'cursor_float_source_view', view)
  375              0.000286   endfor

FUNCTION  matchup#loader#init_buffer()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup/loader.vim:21
Called 4 times
Total time:   0.006918
 Self time:   0.000997

count  total (s)   self (s)
    4   0.000039   0.000018   call matchup#perf#tic('loader_init_buffer')
                            
    4              0.000004   let l:has_ts = 0
    4              0.000010   let [l:no_words, l:filt_words] = [0, 0]
    4   0.003843   0.000739   if s:ts_may_be_supported && matchup#ts_engine#is_enabled(bufnr('%'))
                                let l:has_ts = 1
                                if g:matchup_treesitter_include_match_words
                                  let l:filt_words = 1
                                else
                                  let l:no_words = 1
                                endif
    4              0.000001   endif
                            
                              " initialize lists of delimiter pairs and regular expressions
                              " this is the data obtained from parsing b:match_words
    4   0.000626   0.000042   let b:matchup_delim_lists = s:init_delim_lists(l:no_words, l:filt_words)
                            
                              " this is the combined set of regular expressions used for matching
                              " its structure is matchup_delim_re[type][open,close,both,mid,both_all]
    4   0.002149   0.000022   let b:matchup_delim_re = s:init_delim_regexes()
                            
                              " process b:match_skip
    4              0.000002   if l:has_ts
                                let b:matchup_delim_skip = "matchup#ts_syntax#skip_expr(s:effline('.'),s:effcol('.'))"
    4              0.000001   else
    4   0.000031   0.000018     let b:matchup_delim_skip = s:init_delim_skip()
    4              0.000001   endif
                            
                              " enable matching engines
    4              0.000005   let b:matchup_active_engines = {}
                            
    4              0.000002   if l:has_ts
                                for l:t in ['all', 'delim_all', 'delim_py']
                                  let b:matchup_active_engines[l:t] = get(b:matchup_active_engines, l:t, []) + ['tree_sitter']
                                endfor
    4              0.000001   endif
                            
    4              0.000005   if !empty(b:matchup_delim_lists.all.regex)
   16              0.000010     for l:t in ['all', 'delim_all', 'delim_tex']
   12              0.000029       let b:matchup_active_engines[l:t] = get(b:matchup_active_engines, l:t, []) + ['classic']
   16              0.000004     endfor
    4              0.000001   endif
                            
                              " enable/disable for this buffer
    4              0.000006   let b:matchup_delim_enabled = !empty(b:matchup_active_engines)
                            
    4   0.000087   0.000015   call matchup#perf#toc('loader_init_buffer', 'done')

FUNCTION  <SNR>296_Map()
    Defined: ~/.cache/vimfiles/repos/github.com/Raimondi/delimitMate/plugin/delimitMate.vim:157
Called 3 times
Total time:   0.003087
 Self time:   0.000132

count  total (s)   self (s)
                              " Set mappings:
    3              0.000001   try
    3              0.000004     let save_keymap = &keymap
    3              0.000003     let save_iminsert = &iminsert
    3              0.000002     let save_imsearch = &imsearch
    3              0.000003     let save_cpo = &cpo
    3              0.000016     set keymap=
    3              0.000005     set cpo&vim
    3   0.000033   0.000008     silent! doautocmd <nomodeline> User delimitMate_map
    3   0.000066   0.000027     if s:get('autoclose', 1)
    3   0.001963   0.000009       call s:AutoClose()
                                else
                                  call s:NoAutoClose()
    3              0.000001     endif
    3   0.000946   0.000009     call s:ExtraMappings()
    3              0.000005   finally
    3              0.000008     let &cpo = save_cpo
    3              0.000007     let &keymap = save_keymap
    3              0.000008     let &iminsert = save_iminsert
    3              0.000003     let &imsearch = save_imsearch
    3              0.000001   endtry
                            
    3              0.000003   let b:delimitMate_enabled = 1

FUNCTION  dein#autoload#_source()
    Defined: ~/.SpaceVim/bundle/dein.vim/autoload/dein/autoload.vim:1
Called 20 times
Total time:   0.021049
 Self time:   0.010214

count  total (s)   self (s)
   20   0.000170   0.000096   let plugins = empty(a:000) ? values(g:dein#_plugins) : dein#util#_convert2list(a:1)
   20              0.000013   if empty(plugins)
   19              0.000008     return []
    1              0.000000   endif
                            
    1              0.000001   if type(plugins[0]) != v:t_dict
                                let plugins = map(dein#util#_convert2list(a:1),       { _, val -> get(g:dein#_plugins, val, {}) })
    1              0.000000   endif
                            
    1   0.001400   0.000006   let rtps = dein#util#_split_rtp(&runtimepath)
    1   0.000008   0.000006   let index = index(rtps, dein#util#_get_runtime_path())
    1              0.000000   if index < 0
                                return []
    1              0.000000   endif
                            
    1              0.000001   let sourced = []
    5   0.000017   0.000011   for plugin in filter(plugins, { _, val -> !empty(val) && !val.sourced && val.rtp !=# ''             && (!has_key(v:val, 'if') || eval(v:val.if)) })
    4   0.002182   0.000015     call s:source_plugin(rtps, index, plugin, sourced)
    5              0.000001   endfor
                            
    1   0.000197   0.000006   let filetype_before = dein#util#_redir('autocmd FileType')
    1   0.000070   0.000017   let &runtimepath = dein#util#_join_rtp(rtps, &runtimepath, '')
                            
    1   0.004118   0.000004   call dein#call_hook('source', sourced)
                            
                              " Reload script files.
    5              0.000003   for plugin in sourced
    8   0.000124   0.000074     for directory in map(filter( ['ftdetect', 'after/ftdetect', 'plugin', 'after/plugin'], { _, val -> isdirectory(plugin.rtp . '/' . val) }), { _, val -> plugin.rtp . '/' . val })
    4              0.000007       if directory =~# 'ftdetect'
                                    if !get(plugin, 'merge_ftdetect')
                                      execute 'augroup filetypedetect'
                                    endif
    4              0.000001       endif
    4              0.000746       let files = glob(directory . '/**/*.vim', v:true, v:true)
    4              0.000010       if has('nvim')
    4              0.000467         let files += glob(directory . '/**/*.lua', v:true, v:true)
    4              0.000003       endif
    8              0.000007       for file in files
    4   0.003582   0.002994         execute 'source' fnameescape(file)
    8              0.000025       endfor
    4              0.000008       if directory =~# 'ftdetect'
                                    execute 'augroup END'
    4              0.000001       endif
    8              0.000002     endfor
                            
    4              0.000003     if !has('vim_starting')
    4              0.000007       let augroup = get(plugin, 'augroup', plugin.normalized_name)
    4              0.000005       let events = ['VimEnter', 'BufRead', 'BufEnter', 'BufWinEnter', 'WinEnter']
    4              0.000004       if has('gui_running') && &term ==# 'builtin_gui'
                                    call add(events, 'GUIEnter')
    4              0.000001       endif
   24              0.000007       for event in events
   20              0.000019         if exists('#'.augroup.'#'.event)
                                      silent execute 'doautocmd' augroup event
   20              0.000003         endif
   24              0.000004       endfor
                            
                                  " Register for lazy loaded denops plugin
    4              0.000018       if isdirectory(plugin.rtp . '/denops')
                                    for name in filter(map(globpath(plugin.rtp, 'denops/*/main.ts', v:true, v:true), { _, val -> fnamemodify(val, ':h:t')}), { _, val -> !denops#plugin#is_loaded(val) })
                            
                                      if denops#server#status() ==# 'running'
                                        " Note: denops#plugin#register() may be failed
                                        silent! call denops#plugin#register(name, { 'mode': 'skip' })
                                      endif
                                      call denops#plugin#wait(name)
                                      redraw
                                    endfor
    4              0.000004       endif
    4              0.000001     endif
    5              0.000002   endfor
                            
    1   0.000188   0.000003   let filetype_after = dein#util#_redir('autocmd FileType')
                            
    1   0.000006   0.000004   let is_reset = s:is_reset_ftplugin(sourced)
    1              0.000000   if is_reset
                                call s:reset_ftplugin()
    1              0.000000   endif
                            
    1              0.000004   if (is_reset || filetype_before !=# filetype_after) && &l:filetype !=# ''
                                " Recall FileType autocmd
                                let &l:filetype = &l:filetype
    1              0.000000   endif
                            
    1              0.000001   if !has('vim_starting')
    1   0.000122   0.000025     call dein#call_hook('post_source', sourced)
    1              0.000000   endif
                            
    1              0.000000   return sourced

FUNCTION  matchup#perf#tic()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup/perf.vim:15
Called 834 times
Total time:   0.001665
 Self time:   0.001665

count  total (s)   self (s)
  834              0.001507   let s:time_start[a:context] = reltime()

FUNCTION  matchup#ts_engine#is_enabled()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup/ts_engine.vim:17
Called 4 times
Total time:   0.002277
 Self time:   0.000066

count  total (s)   self (s)
    4              0.000007   if !has('nvim-0.9.0')
                                return 0
    4              0.000002   endif
    4   0.002264   0.000053   return +s:forward('is_enabled', a:bufnr)

FUNCTION  287()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup/matchparen.vim:206
Called 467 times
Total time:   0.012842
 Self time:   0.002527

count  total (s)   self (s)
                              ""
                              " fade feature: remove highlights after a certain time
                              " {level}
                              "   =  0: prepare for possible loss of cursor support
                              "   =  1: new highlights are coming (cancel prior fade)
                              "   =  2: end of new highlights
                              " {pos}     [lnum, column] of current match
                              " {token}   in/out saves state between calls
                              "
                              " returns 1 if highlighting should be canceled
                            
  467              0.000468   if !g:matchup_matchparen_deferred || !exists('w:matchup_fade_timer')
  467              0.000233     if a:level <= 0
  393   0.010850   0.000535       call s:matchparen.clear()
  467              0.000085     endif
  467              0.000135     return 0
                              endif
                            
                              " jumping between windows
                              if a:level == 0 && win_getid() != get(s:, 'save_win')
                                call timer_pause(w:matchup_fade_timer, 1)
                                if exists('w:matchup_fade_pos')
                                  unlet w:matchup_fade_pos
                                endif
                                call s:matchparen.clear()
                                let s:save_win = win_getid()
                              endif
                            
                              " highlighting might be stale
                              if a:level == 0
                                if exists('w:matchup_fade_pos')
                                  let a:token.save_pos = w:matchup_fade_pos
                                  unlet w:matchup_fade_pos
                                endif
                                if !w:matchup_need_clear
                                  call timer_pause(w:matchup_fade_timer, 1)
                                endif
                                return 0
                              endif
                            
                              " prepare for new highlighting
                              if a:level == 1
                                " if token has no save_pos, cursor was previously off of a match
                                if !has_key(a:token, 'save_pos') || a:pos != a:token.save_pos
                                  " clear immediately
                                  call timer_pause(w:matchup_fade_timer, 1)
                                  call s:matchparen.clear()
                                  return 0
                                endif
                                let w:matchup_fade_pos = a:token.save_pos
                                return 1
                              endif
                            
                              " new highlighting is active
                              if a:level == 2 && a:pos != get(w:, 'matchup_fade_pos', [])
                                " init fade request
                                let w:matchup_fade_pos = a:pos
                                let w:matchup_fade_start = reltime()
                                call timer_pause(w:matchup_fade_timer, 0)
                              endif
                            
                              return 0

FUNCTION  airline#async#vcs_clean()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/async.vim:95
Called 2 times
Total time:   0.000449
 Self time:   0.000020

count  total (s)   self (s)
    2              0.000001   if g:airline#init#vim_async
                                " Vim 8 with async support
                                noa call airline#async#vim_vcs_clean(a:cmd, a:file, a:vcs)
    2              0.000002   elseif has("nvim")
                                " nvim async
    2   0.000439   0.000009     noa call airline#async#nvim_vcs_clean(a:cmd, a:file, a:vcs)
                              else
                                " Vim pre 8 using system()
                                call airline#async#vim7_vcs_clean(a:cmd, a:file, a:vcs)
    2              0.000000   endif

FUNCTION  FugitiveHead()
    Defined: ~/.cache/vimfiles/repos/github.com/tpope/vim-fugitive/plugin/fugitive.vim:236
Called 1380 times
Total time:   0.137742
 Self time:   0.024983

count  total (s)   self (s)
 1380              0.003366   if a:0 && (type(a:1) ==# type({}) || type(a:1) ==# type('') && a:1 !~# '^\d\+$')
                                let dir = FugitiveGitDir(a:1)
                                let arg = get(a:, 2, 0)
 1380              0.000647   elseif a:0 > 1
                                let dir = FugitiveGitDir(a:2)
                                let arg = a:1
 1380              0.000305   else
 1380   0.029325   0.002876     let dir = FugitiveGitDir()
 1380              0.001249     let arg = get(a:, 1, 0)
 1380              0.000287   endif
 1380              0.000705   if empty(dir)
                                return ''
 1380              0.000223   endif
 1380   0.096998   0.010689   return fugitive#Head(arg, dir)

FUNCTION  airline#highlighter#highlight()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/highlighter.vim:262
Called 1 time
Total time:   0.003283
 Self time:   0.000824

count  total (s)   self (s)
    1              0.000001     let bufnr = a:0 ? a:1 : ''
    1              0.000002     let p = g:airline#themes#{g:airline_theme}#palette
                            
                                " draw the base mode, followed by any overrides
    1              0.000004     let mapped = map(a:modes, 'v:val == a:modes[0] ? v:val : a:modes[0]."_".v:val')
    1              0.000001     let suffix = a:modes[0] == 'inactive' ? '_inactive' : ''
    1              0.000001     let airline_grouplist = []
    1              0.000004     let buffers_in_tabpage = sort(tabpagebuflist())
    1              0.000001     if exists("*uniq")
    1              0.000002       let buffers_in_tabpage = uniq(buffers_in_tabpage)
    1              0.000000     endif
                                " mapped might be something like ['normal', 'normal_modified']
                                " if a group is in both modes available, only define the second
                                " that is how this was done previously overwrite the previous definition
    2              0.000002     for mode in reverse(mapped)
    1              0.000006       if exists('g:airline#themes#{g:airline_theme}#palette[mode]')
    1              0.000001         let dict = g:airline#themes#{g:airline_theme}#palette[mode]
   19              0.000012         for kvp in items(dict)
   18              0.000011           let mode_colors = kvp[1]
   18              0.000009           let name = kvp[0]
   18              0.000021           if name is# 'airline_c' && !empty(bufnr) && suffix is# '_inactive'
                                        let name = 'airline_c'.bufnr
   18              0.000003           endif
                                      " do not re-create highlighting for buffers that are no longer visible
                                      " in the current tabpage
   18              0.000032           if name =~# 'airline_c\d\+'
    2              0.000010             let bnr = matchstr(name, 'airline_c\zs\d\+') + 0
    2              0.000002             if bnr > 0 && index(buffers_in_tabpage, bnr) == -1
    1              0.000012               continue
    1              0.000000             endif
   16              0.000025           elseif (name =~# '_to_') || (name[0:10] is# 'airline_tab' && !empty(suffix))
                                        " group will be redefined below at exec_separator
                                        " or is not needed for tabline with '_inactive' suffix
                                        " since active flag is 1 for builder)
    7              0.000002             continue
   10              0.000002           endif
   10   0.000049   0.000027           if s:group_not_done(airline_grouplist, name.suffix)
   10   0.000511   0.000042             call airline#highlighter#exec(name.suffix, mode_colors)
   10              0.000002           endif
                            
   10              0.000007           if !has_key(p, 'accents')
                                        " work around a broken installation
                                        " shouldn't actually happen, p should always contain accents
                                        continue
   10              0.000002           endif
                            
   30              0.000016           for accent in keys(s:accents)
   20              0.000014             if !has_key(p.accents, accent)
                                          continue
   20              0.000003             endif
   20              0.000018             let colors = copy(mode_colors)
   20              0.000014             if p.accents[accent][0] != ''
   10              0.000008               let colors[0] = p.accents[accent][0]
   20              0.000003             endif
   20              0.000012             if p.accents[accent][2] != ''
   10              0.000007               let colors[2] = p.accents[accent][2]
   20              0.000003             endif
   20              0.000010             if len(colors) >= 5
   20              0.000020               let colors[4] = get(p.accents[accent], 4, '')
                                        else
                                          call add(colors, get(p.accents[accent], 4, ''))
   20              0.000003             endif
   20   0.000116   0.000068             if s:group_not_done(airline_grouplist, name.suffix.'_'.accent)
   20   0.001209   0.000082               call airline#highlighter#exec(name.suffix.'_'.accent, colors)
   20              0.000003             endif
   30              0.000018           endfor
   11              0.000002         endfor
                            
    1              0.000001         if empty(s:separators)
                                      " nothing to be done
                                      continue
    1              0.000000         endif
                                    " TODO: optimize this
   10              0.000006         for sep in items(s:separators)
                                      " we cannot check, that the group already exists, else the separators
                                      " might not be correctly defined. But perhaps we can skip above groups
                                      " that match the '_to_' name, because they would be redefined here...
    9   0.000832   0.000038           call <sid>exec_separator(dict, sep[1][0], sep[1][1], sep[1][2], suffix)
   10              0.000002         endfor
    1              0.000000       endif
    2              0.000002     endfor

FUNCTION  coc#rpc#ready()
    Defined: ~/.cache/vimfiles/repos/github.com/neoclide/coc.nvim_release/autoload/coc/rpc.vim:79
Called 1267 times
Total time:   0.003398
 Self time:   0.003398

count  total (s)   self (s)
 1267              0.001870   if empty(s:client) || s:client['running'] == 0
                                return 0
 1267              0.000224   endif
 1267              0.000409   return 1

FUNCTION  airline#parts#ffenc()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/parts.vim:198
Called 3 times
Total time:   0.000032
 Self time:   0.000032

count  total (s)   self (s)
    3              0.000005   let expected = get(g:, 'airline#parts#ffenc#skip_expected_string', '')
    3              0.000003   let bomb     = &bomb ? '[BOM]' : ''
    3              0.000003   let noeolf   = &eol ? '' : '[!EOL]'
    3              0.000007   let ff       = strlen(&ff) ? '['.&ff.']' : ''
    3              0.000006   if expected is# &fenc.bomb.noeolf.ff
                                return ''
    3              0.000001   else
    3              0.000004     return &fenc.bomb.noeolf.ff
                              endif

FUNCTION  airline#util#ignore_buf()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/util.vim:148
Called 1383 times
Total time:   0.020957
 Self time:   0.020957

count  total (s)   self (s)
 1383              0.004724     let pat = '\c\v'. get(g:, 'airline#ignore_bufadd_pat', ''). get(g:, 'airline#extensions#tabline#ignore_bufadd_pat', '!|defx|gundo|nerd_tree|startify|tagbar|term://|undotree|vimfiler')
 1383              0.015485     return match(a:name, pat) > -1

FUNCTION  SpaceVim#mapping#space#refrashLSPC()
    Defined: ~/.SpaceVim/autoload/SpaceVim/mapping/space.vim:531
Called 4 times
Total time:   0.000100
 Self time:   0.000100

count  total (s)   self (s)
                              " Predefined mappings
    4              0.000016   let g:_spacevim_mappings_space.l = {'name' : '+Language Specified'}
    4              0.000012   if !empty(&filetype) && has_key(s:language_specified_mappings, &filetype)
                                call call(s:language_specified_mappings[&filetype], [])
                                let b:spacevim_lang_specified_mappings = g:_spacevim_mappings_space.l
    4              0.000001   endif
                            
                              " Customized mappings
    4              0.000006   if has_key(g:_spacevim_mappings_lang_group_name, &filetype)
                                for argv in g:_spacevim_mappings_lang_group_name[&filetype]
                                  " Only support one layer of groups
                                  if !has_key(g:_spacevim_mappings_space.l, argv[0][0])
                                    let g:_spacevim_mappings_space.l[argv[0][0]] = {'name' : argv[1]}
                                  endif
                                endfor
    4              0.000001   endif
    4              0.000006   if has_key(g:_spacevim_mappings_language_specified_space_custom, &filetype)
                                for argv in g:_spacevim_mappings_language_specified_space_custom[&filetype]
                                  let argv = deepcopy(argv)
                                  let argv[1] = ['l'] + argv[1]
                                  call call('SpaceVim#mapping#space#langSPC', argv)
                                endfor
    4              0.000001   endif

FUNCTION  <SNR>129_is_reset_ftplugin()
    Defined: ~/.SpaceVim/bundle/dein.vim/autoload/dein/autoload.vim:391
Called 1 time
Total time:   0.000002
 Self time:   0.000002

count  total (s)   self (s)
    1              0.000001   if &l:filetype ==# ''
    1              0.000000     return 0
                              endif
                            
                              for plugin in a:plugins
                                let ftplugin = plugin.rtp . '/ftplugin/' . &l:filetype
                                let after = plugin.rtp . '/after/ftplugin/' . &l:filetype
                                let check_ftplugin = !empty(filter(['ftplugin', 'indent', 'after/ftplugin', 'after/indent',], { _, val -> filereadable(printf('%s/%s/%s.vim',                          plugin.rtp, val, &l:filetype))          || filereadable(printf('%s/%s/%s.lua',                          plugin.rtp, val, &l:filetype))}))
                                if check_ftplugin || isdirectory(ftplugin) || isdirectory(after) || glob(ftplugin. '_*.vim', v:true) !=# '' || glob(after . '_*.vim', v:true) !=# '' || glob(ftplugin. '_*.lua', v:true) !=# '' || glob(after . '_*.lua', v:true) !=# ''
                                  return 1
                                endif
                              endfor
                              return 0

FUNCTION  <SNR>303_Tree()
    Defined: ~/.cache/vimfiles/repos/github.com/tpope/vim-fugitive/plugin/fugitive.vim:340
Called 1 time
Total time:   0.000003
 Self time:   0.000003

count  total (s)   self (s)
    1              0.000001   if a:path =~# '/\.git$'
                                return len(a:path) ==# 5 ? '/' : a:path[0:-6]
    1              0.000000   elseif a:path ==# ''
    1              0.000000     return ''
                              endif
                              let dir = FugitiveActualDir(a:path)
                              if !has_key(s:worktree_for_dir, dir)
                                let s:worktree_for_dir[dir] = ''
                                let ext_wtc_pat = 'v:val =~# "^\\s*worktreeConfig *= *\\%(true\\|yes\\|on\\|1\\) *$"'
                                let config = s:ReadFile(dir . '/config', 50)
                                if len(config)
                                  let ext_wtc_config = filter(copy(config), ext_wtc_pat)
                                  if len(ext_wtc_config) == 1 && filereadable(dir . '/config.worktree')
                                     let config += s:ReadFile(dir . '/config.worktree', 50)
                                  endif
                                else
                                  let worktree = fnamemodify(FugitiveVimPath(get(s:ReadFile(dir . '/gitdir', 1), '0', '')), ':h')
                                  if worktree ==# '.'
                                    unlet! worktree
                                  endif
                                  if len(filter(s:ReadFile(FugitiveCommonDir(dir) . '/config', 50), ext_wtc_pat))
                                    let config = s:ReadFile(dir . '/config.worktree', 50)
                                  endif
                                endif
                                if len(config)
                                  let wt_config = filter(copy(config), 'v:val =~# "^\\s*worktree *="')
                                  if len(wt_config)
                                    let worktree = FugitiveVimPath(matchstr(wt_config[0], '= *\zs.*'))
                                  elseif !exists('worktree')
                                    call filter(config,'v:val =~# "^\\s*bare *= *true *$"')
                                    if empty(config)
                                      let s:worktree_for_dir[dir] = 0
                                    endif
                                  endif
                                endif
                                if exists('worktree')
                                  let s:worktree_for_dir[dir] = s:Slash(resolve(worktree))
                                  let s:dir_for_worktree[s:worktree_for_dir[dir]] = dir
                                endif
                              endif
                              if s:worktree_for_dir[dir] =~# '^\.'
                                return simplify(dir . '/' . s:worktree_for_dir[dir])
                              else
                                return s:worktree_for_dir[dir]
                              endif

FUNCTION  coc#rpc#notify()
    Defined: ~/.cache/vimfiles/repos/github.com/neoclide/coc.nvim_release/autoload/coc/rpc.vim:185
Called 1267 times
Total time:   0.051168
 Self time:   0.010525

count  total (s)   self (s)
 1267   0.007451   0.004053   if !coc#rpc#ready() || get(g:, 'coc_enabled', 0) == 0
                                return ''
 1267              0.000204   endif
 1267   0.042228   0.004982   call s:client['notify'](a:method, a:args)
 1267              0.000407   return ''

FUNCTION  <SNR>284_isDarwin()
    Defined: ~/.cache/vimfiles/repos/github.com/ryanoasis/vim-devicons/plugin/webdevicons.vim:131
Called 1380 times
Total time:   0.002348
 Self time:   0.002348

count  total (s)   self (s)
 1380              0.001281   if exists('s:is_darwin')
 1379              0.000621     return s:is_darwin
    1              0.000000   endif
                            
    1              0.000001   if exists('g:WebDevIconsOS')
    1              0.000001     let s:is_darwin = g:WebDevIconsOS ==? 'Darwin'
    1              0.000000     return s:is_darwin
                              endif
                            
                              if has('macunix')
                                let s:is_darwin = 1
                                return s:is_darwin
                              endif
                            
                              if ! has('unix')
                                let s:is_darwin = 0
                                return s:is_darwin
                              endif
                            
                              if system('uname -s') ==# "Darwin\n"
                                let s:is_darwin = 1
                              else
                                let s:is_darwin = 0
                              endif
                            
                              return s:is_darwin

FUNCTION  wilder#main#start()
    Defined: ~/.cache/vimfiles/repos/github.com/Vim-Geek/wilder.nvim/autoload/wilder/main.vim:79
Called 2 times
Total time:   0.000104
 Self time:   0.000065

count  total (s)   self (s)
                              " Workaround for https://github.com/neovim/neovim/issues/15403
    2   0.000064   0.000025   if wilder#main#in_mode() && s:enabled
                                " use timer_start so statusline does not flicker
                                " when using mappings which performs a command
    2              0.000025     call timer_start(0, {-> s:start()})
    2              0.000004   endif

FUNCTION  airline#update_tabline()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline.vim:301
Called 400 times
Total time:   0.000897
 Self time:   0.000897

count  total (s)   self (s)
  400              0.000376   if get(g:, 'airline_statusline_ontop', 0)
                                call airline#extensions#tabline#redraw()
  400              0.000068   endif

FUNCTION  matchup#loader#sidedict()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup/loader.vim:749
Called 37 times
Total time:   0.000028
 Self time:   0.000028

count  total (s)   self (s)
   37              0.000022   return s:sidedict

FUNCTION  <SNR>521_do_offscreen()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup/matchparen.vim:538
Called 37 times
Total time:   0.000268
 Self time:   0.000268

count  total (s)   self (s)
   37              0.000023   let l:offscreen = {}
                            
   37              0.000042   if !has_key(a:current, 'links') | return | endif
                            
                              " prefer to show close
   37              0.000042   if a:current.links.open.lnum < line('w0')
                                let l:offscreen = a:current.links.open
   37              0.000006   endif
   37              0.000031   if a:current.links.close.lnum > line('w$')
                                let l:offscreen = a:current.links.close
   37              0.000006   endif
                            
   37              0.000032   if empty(l:offscreen) | return | endif
                            
                              if a:method ==# 'status'
                                call s:do_offscreen_statusline(l:offscreen, 0)
                              elseif a:method ==# 'status_manual'
                                call s:do_offscreen_statusline(l:offscreen, 1)
                              elseif a:method ==# 'popup' && winheight(0) > 1
                                if has('nvim')
                                  call s:do_offscreen_popup_nvim(l:offscreen)
                                elseif exists('*popup_create')
                                  call s:ensure_match_popup()
                                  call s:do_offscreen_popup(l:offscreen)
                                endif
                              endif

FUNCTION  270()
    Defined: ~/.SpaceVim/bundle/neomru.vim/autoload/neomru.vim:236
Called 2 times
Total time:   0.000017
 Self time:   0.000017

count  total (s)   self (s)
    2              0.000001   let check = 1
    2              0.000001   try
    2              0.000007     let check = str2float(string(a:ver)) < str2float(string(self.version))
                              catch
                                " Ignore errors
    2              0.000001   endtry
                            
    2              0.000001   if check
                                call s:print_error('Sorry, the version of MRU file is too old.')
                                return 0
    2              0.000000   else
    2              0.000001     return 1
                              endif

FUNCTION  <SNR>297_set()
    Defined: ~/.cache/vimfiles/repos/github.com/Raimondi/delimitMate/autoload/delimitMate.vim:15
Called 69 times
Total time:   0.000259
 Self time:   0.000259

count  total (s)   self (s)
   69              0.000050   let bufnr = bufnr('%')
   69              0.000056   if !has_key(s:options, bufnr)
    1              0.000001     let s:options[bufnr] = {}
   69              0.000013   endif
   69              0.000092   let s:options[bufnr][a:name] = a:value

FUNCTION  coc#window#clear_match_group()
    Defined: ~/.cache/vimfiles/repos/github.com/neoclide/coc.nvim_release/autoload/coc/window.vim:193
Called 7 times
Total time:   0.000207
 Self time:   0.000207

count  total (s)   self (s)
    7              0.000027   let winid = a:winid == 0 ? win_getid() : a:winid
    7              0.000062   if !empty(getwininfo(winid))
    7              0.000066     let arr = filter(getmatches(winid), 'v:val["group"] =~# "'.a:match.'"')
   11              0.000012     for item in arr
    4              0.000011       call matchdelete(item['id'], winid)
   11              0.000006     endfor
    7              0.000002   endif

FUNCTION  airline#parts#readonly()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/parts.vim:179
Called 1380 times
Total time:   0.032280
 Self time:   0.011373

count  total (s)   self (s)
                              " only consider regular buffers (e.g. ones that represent actual files,
                              " but not special ones like e.g. NERDTree)
 1380   0.027051   0.006145   if !empty(&buftype) || airline#util#ignore_buf(bufname('%'))
                                return ''
 1380              0.000278   endif
 1380              0.001274   if &readonly && !filereadable(bufname('%'))
                                return '[noperm]'
 1380              0.000290   else
 1380              0.001052     return &readonly ? g:airline_symbols.readonly : ''
                              endif

FUNCTION  <SNR>534_function()
    Defined: ~/.cache/vimfiles/repos/github.com/tpope/vim-fugitive/autoload/fugitive.vim:9
Called 14 times
Total time:   0.000421
 Self time:   0.000421

count  total (s)   self (s)
   14              0.000419   return function(substitute(a:name,'^s:',matchstr(expand('<sfile>'), '.*\zs<SNR>\d\+_'),''))

FUNCTION  fugitive#Head()
    Defined: ~/.cache/vimfiles/repos/github.com/tpope/vim-fugitive/autoload/fugitive.vim:1015
Called 1380 times
Total time:   0.082486
 Self time:   0.042941

count  total (s)   self (s)
 1380              0.002290   let dir = a:0 > 1 ? a:2 : s:Dir()
 1380              0.000939   if empty(dir)
                                return ''
 1380              0.000233   endif
 1380   0.044685   0.005141   let file = FugitiveActualDir(dir) . '/HEAD'
 1380              0.011141   let ftime = getftime(file)
 1380              0.000700   if ftime == -1
                                return ''
 1380              0.002672   elseif ftime != get(s:head_cache, file, [-1])[0]
    1              0.000048     let s:head_cache[file] = [ftime, readfile(file)[0]]
 1380              0.000225   endif
 1380              0.001386   let head = s:head_cache[file][1]
 1380              0.000989   let len = a:0 ? a:1 : 0
 1380              0.002856   if head =~# '^ref: '
 1380              0.000589     if len < 0
                                  return strpart(head, 5)
 1380              0.000314     else
 1380              0.008432       return substitute(head, '\C^ref: \%(refs/\%(heads/\|remotes/\|tags/\)\=\)\=', '', '')
                                endif
                              elseif head =~# '^\x\{40,\}$'
                                return len < 0 ? head : strpart(head, 0, len)
                              else
                                return ''
                              endif

FUNCTION  <SNR>535_untracked_output()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/async.vim:12
Called 1 time
Total time:   0.000012
 Self time:   0.000012

count  total (s)   self (s)
    1              0.000006   if a:buf =~? ('^'. a:dict.cfg['untracked_mark'])
                                let a:dict.cfg.untracked[a:dict.file] = get(g:, 'airline#extensions#branch#notexists', g:airline_symbols.notexists)
    1              0.000001   else
    1              0.000002     let a:dict.cfg.untracked[a:dict.file] = ''
    1              0.000000   endif

FUNCTION  <SNR>518_where_init_module()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup.vim:408
Called 1 time
Total time:   0.000006
 Self time:   0.000006

count  total (s)   self (s)
    1              0.000001   if !g:matchup_where_enabled | return | endif
                            
    1              0.000005   command! -nargs=? -bang MatchupWhereAmI call matchup#where#print('<bang>' . <q-args>)

FUNCTION  airline#builder#should_change_group()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/builder.vim:130
Called 30 times
Total time:   0.000951
 Self time:   0.000498

count  total (s)   self (s)
   30              0.000029   if a:group1 == a:group2
                                return 0
   30              0.000007   endif
   30   0.000497   0.000237   let color1 = airline#highlighter#get_highlight(a:group1)
   30   0.000321   0.000129   let color2 = airline#highlighter#get_highlight(a:group2)
   30              0.000068   return color1[1] != color2[1] || color1[0] != color2[0] ||  color1[2] != color2[2] || color1[3] != color2[3]

FUNCTION  <SNR>535_nvim_untracked_job_handler()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/async.vim:238
Called 1 time
Total time:   0.000028
 Self time:   0.000015

count  total (s)   self (s)
    1              0.000003     if a:event == 'exit'
    1   0.000020   0.000008       call s:untracked_output(self, self.buf)
    1              0.000002       if has_key(s:untracked_jobs, self.file)
    1              0.000002         call remove(s:untracked_jobs, self.file)
    1              0.000000       endif
    1              0.000000     endif

FUNCTION  <SNR>518_init_default_mappings()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup.vim:180
Called 1 time
Total time:   0.000914
 Self time:   0.000073

count  total (s)   self (s)
    1              0.000001   if !get(g:,'matchup_mappings_enabled', 1) | return | endif
                            
    1              0.000001   function! s:map(mode, lhs, rhs, ...)
                                if !hasmapto(a:rhs, a:mode) && ((a:0 > 0) || (maparg(a:lhs, a:mode) ==# ''))
                                  silent execute a:mode . 'map <silent> ' a:lhs a:rhs
                                endif
                              endfunction
                            
    1              0.000001   function! s:omap(mode, lhs, rhs, ...)  " issues/199
                                if !hasmapto(a:rhs, a:mode) && ((a:0 > 0) || (maparg(a:lhs, a:mode) ==# ''))
                                  silent execute a:mode . 'map <silent> ' a:lhs s:ignore_key . a:rhs
                                endif
                              endfunction
                            
    1              0.000000   if s:old_style_ops
                                call s:init_oldstyle_ops()
    1              0.000000   endif
                            
                              " these won't conflict since matchit should not be loaded at this point
    1              0.000001   if get(g:, 'matchup_motion_enabled', 0)
    1   0.000079   0.000015     call s:map('n', '%',  '<plug>(matchup-%)' )
    1   0.000048   0.000002     call s:map('n', 'g%', '<plug>(matchup-g%)')
                            
    1   0.000035   0.000002     call s:map('x', '%',  '<plug>(matchup-%)' )
    1   0.000032   0.000002     call s:map('x', 'g%', '<plug>(matchup-g%)')
                            
    1   0.000046   0.000002     call s:map('n', ']%', '<plug>(matchup-]%)')
    1   0.000047   0.000002     call s:map('n', '[%', '<plug>(matchup-[%)')
                            
    1   0.000031   0.000002     call s:map('x', ']%', '<plug>(matchup-]%)')
    1   0.000032   0.000002     call s:map('x', '[%', '<plug>(matchup-[%)')
                            
    1   0.000044   0.000002     call s:map('n', 'z%', '<plug>(matchup-z%)')
    1   0.000030   0.000002     call s:map('x', 'z%', '<plug>(matchup-z%)')
                            
    1              0.000001     if !s:old_style_ops
    1   0.000031   0.000002       call s:omap('o', '%', '<plug>(matchup-%)')
    1   0.000029   0.000002       call s:omap('o', 'g%', '<plug>(matchup-g%)')
    1   0.000026   0.000002       call s:map('o', ']%', '<plug>(matchup-]%)')
    1   0.000027   0.000002       call s:map('o', '[%', '<plug>(matchup-[%)')
    1   0.000024   0.000002       call s:map('o', 'z%', '<plug>(matchup-z%)')
    1              0.000000     endif
                            
    1   0.000036   0.000002     call s:map('i', '<c-g>%', '<plug>(matchup-c_g%)')
    1              0.000000   endif
                            
    1              0.000001   if get(g:, 'matchup_text_obj_enabled', 0)
    1   0.000030   0.000002     call s:map('x', 'i%', '<plug>(matchup-i%)')
    1   0.000028   0.000002     call s:map('x', 'a%', '<plug>(matchup-a%)')
                            
    1              0.000000     if !s:old_style_ops
    1   0.000025   0.000002       call s:map('o', 'i%', '<plug>(matchup-i%)')
    1   0.000025   0.000002       call s:map('o', 'a%', '<plug>(matchup-a%)')
    1              0.000000     endif
    1              0.000000   endif
                            
    1              0.000001   if get(g:, 'matchup_mouse_enabled', 1)
    1   0.000055   0.000002     call s:map('n', '<2-LeftMouse>', '<plug>(matchup-double-click)')
    1              0.000000   endif
                            
    1              0.000001   if get(g:, 'matchup_surround_enabled', 0)
    1   0.000085   0.000002     call s:map('n', 'ds%', '<plug>(matchup-ds%)')
    1   0.000055   0.000004     call s:map('n', 'cs%', '<plug>(matchup-cs%)')
    1              0.000000   endif

FUNCTION  matchup#transmute#tick()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup/transmute.vim:30
Called 37 times
Total time:   0.000295
 Self time:   0.000295

count  total (s)   self (s)
   37              0.000039   if !g:matchup_transmute_enabled | return 0 | endif
                            
   37              0.000014   if a:insertmode
                                return 0
   37              0.000006   endif
                            
   37              0.000071   if changenr() > get(w:, 'matchup_transmute_last_changenr', -1) && !empty('w:matchup_matchparen_context.prior')
                                let w:matchup_transmute_last_changenr = changenr()
                            
                                return matchup#transmute#dochange( w:matchup_matchparen_context.prior.corrlist, w:matchup_matchparen_context.prior.current, w:matchup_matchparen_context.normal.current)
   37              0.000006   endif
                            
   37              0.000011   return 0

FUNCTION  <SNR>335_is_excluded_window()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions.vim:112
Called 8 times
Total time:   0.000221
 Self time:   0.000221

count  total (s)   self (s)
    8              0.000012   for matchft in g:airline_exclude_filetypes
                                if matchft ==# &ft
                                  return 1
                                endif
    8              0.000004   endfor
                            
   32              0.000022   for matchw in g:airline_exclude_filenames
   24              0.000087     if matchstr(expand('%'), matchw) ==# matchw
                                  return 1
   24              0.000006     endif
   32              0.000023   endfor
                            
    8              0.000009   if g:airline_exclude_preview && &previewwindow
                                return 1
    8              0.000002   endif
                            
    8              0.000004   return 0

FUNCTION  <SNR>126_execute()
    Defined: ~/.SpaceVim/bundle/dein.vim/autoload/dein/util.vim:736
Called 1 time
Total time:   0.003967
 Self time:   0.000013

count  total (s)   self (s)
    1              0.000001   if exists('*execute')
    1   0.003965   0.000012     return execute(split(a:expr, '\n'), '')
                              endif
                            
                              let dummy = '_dein_dummy_' . substitute(reltimestr(reltime()), '\W', '_', 'g')
                              execute 'function! '.dummy."() abort\n" . a:expr . "\nendfunction"
                              call {dummy}()
                              execute 'delfunction' dummy

FUNCTION  airline#extensions#fzf#inactive_apply()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/fzf.vim:37
Called 5 times
Total time:   0.000031
 Self time:   0.000031

count  total (s)   self (s)
    5              0.000008   if getbufvar(a:2.bufnr, '&filetype') ==# 'fzf'
                                let spc = g:airline_symbols.space
                                call a:1.add_section('airline_a', spc.'FZF'.spc)
                                call a:1.add_section('airline_c', '')
                                return 1
    5              0.000001   endif

FUNCTION  <SNR>357_group_not_done()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/highlighter.vim:32
Called 30 times
Total time:   0.000069
 Self time:   0.000069

count  total (s)   self (s)
   30              0.000027     if index(a:list, a:name) == -1
   30              0.000022       call add(a:list, a:name)
   30              0.000014       return 1
                                else
                                  if &vbs
                                    echomsg printf("airline: group: %s already done, skipping", a:name)
                                  endif
                                  return 0
                                endif

FUNCTION  <SNR>529_on_exit()
    Defined: ~/.cache/vimfiles/repos/github.com/RRethy/vim-hexokinase/autoload/hexokinase/v2/scraper.vim:129
Called 2 times
Total time:   0.003385
 Self time:   0.000288

count  total (s)   self (s)
    2              0.000235     call delete(self.tmpname)
    2   0.003065   0.000008     call s:clear_hl(self.bufnr)
    2              0.000001     if a:status
                                    return
    2              0.000000     endif
    2              0.000004     call setbufvar(self.bufnr, 'hexokinase_colours', self.colours)
    6              0.000004     for F in g:Hexokinase_highlightCallbacks
    4   0.000056   0.000015         call F(self.bufnr)
    6              0.000016     endfor

FUNCTION  airline#extensions#capslock#status()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/capslock.vim:11
Called 1380 times
Total time:   0.020316
 Self time:   0.012337

count  total (s)   self (s)
 1380   0.019951   0.011972   return tolower(CapsLockStatusline()) ==# '[caps]' ? get(g:, 'airline#extensions#capslock#symbol', 'CAPS') : ''

FUNCTION  <SNR>283_dopopd()
    Defined: ~/.cache/vimfiles/repos/github.com/junegunn/fzf/plugin/fzf.vim:753
Called 1 time
Total time:   0.000002
 Self time:   0.000002

count  total (s)   self (s)
    1              0.000001   if !exists('w:fzf_pushd')
    1              0.000000     return
                              endif
                            
                              " FIXME: We temporarily change the working directory to 'dir' entry
                              " of options dictionary (set to the current working directory if not given)
                              " before running fzf.
                              "
                              " e.g. call fzf#run({'dir': '/tmp', 'source': 'ls', 'sink': 'e'})
                              "
                              " After processing the sink function, we have to restore the current working
                              " directory. But doing so may not be desirable if the function changed the
                              " working directory on purpose.
                              "
                              " So how can we tell if we should do it or not? A simple heuristic we use
                              " here is that we change directory only if the current working directory
                              " matches 'dir' entry. However, it is possible that the sink function did
                              " change the directory to 'dir'. In that case, the user will have an
                              " unexpected result.
                              if s:fzf_getcwd() ==# w:fzf_pushd.dir && (!&autochdir || w:fzf_pushd.bufname ==# bufname(''))
                                execute w:fzf_pushd.command s:escape(w:fzf_pushd.origin)
                              endif
                              unlet! w:fzf_pushd

FUNCTION  matchup#perf#timeout_start()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup/perf.vim:84
Called 393 times
Total time:   0.001178
 Self time:   0.001178

count  total (s)   self (s)
  393              0.000261   let s:timeout = a:timeout
  393              0.000367   let s:timeout_enabled = (a:timeout == 0) ? 0 : 1
  393              0.000402   let s:timeout_pulse_time = reltime()

FUNCTION  <SNR>236_has()
    Defined: ~/.cache/vimfiles/repos/github.com/airblade/vim-rooter/plugin/rooter.vim:212
Called 15 times
Total time:   0.000192
 Self time:   0.000192

count  total (s)   self (s)
                              " We do not want a:dir to be treated as a glob so escape any wildcards.
                              " If this approach is problematic (e.g. on Windows), an alternative
                              " might be to change directory to a:dir, call globpath() with just
                              " a:identifier, then restore the working directory.
   15              0.000183   return !empty(globpath(escape(a:dir, '?*[]'), a:identifier, 1))

FUNCTION  <SNR>521_wordish()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup/matchparen.vim:1252
Called 74 times
Total time:   0.000228
 Self time:   0.000228

count  total (s)   self (s)
   74              0.000217   return a:delim.match !~? '^[[:punct:]]\{1,3\}$'

FUNCTION  <SNR>361_add_section()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/default.vim:63
Called 39 times
Total time:   0.001967
 Self time:   0.000873

count  total (s)   self (s)
   39              0.000082     let condition = (a:key is# "warning" || a:key is# "error") && (v:version == 704 && !has("patch1511"))
                                " i have no idea why the warning section needs special treatment, but it's
                                " needed to prevent separators from showing up
   39   0.000263   0.000123     if ((a:key == 'error' || a:key == 'warning' || a:key == 'warning2') && empty(s:get_section(a:context.winnr, a:key)))
                                  return
   39              0.000009     endif
   39              0.000043     if a:key == 'warning2' && airline#util#has_multiline()
                                  let section = s:get_section(a:context.winnr, a:key)
                                  if !s:eval_section_empty(section)
                                    call a:builder.add_raw('%@%#airline_warning#'.section)
                                  endif
   39              0.000010     else
   39              0.000016       if condition
                                    call a:builder.add_raw('%(')
   39              0.000009       endif
   39   0.001259   0.000305       call a:builder.add_section('airline_'.a:key, s:get_section(a:context.winnr, a:key))
   39              0.000017       if condition
                                    call a:builder.add_raw('%)')
   39              0.000009       endif
   39              0.000009     endif

FUNCTION  airline#extensions#tabline#formatters#default#wrap_name()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/tabline/formatters/default.vim:34
Called 428 times
Total time:   0.004322
 Self time:   0.004322

count  total (s)   self (s)
  428              0.000676     let buf_nr_format = get(g:, 'airline#extensions#tabline#buffer_nr_format', '%s: ')
  428              0.000524     let buf_nr_show = get(g:, 'airline#extensions#tabline#buffer_nr_show', 0)
                            
  428              0.000842     let _ = buf_nr_show ? printf(buf_nr_format, a:bufnr) : ''
  428              0.000959     let _ .= substitute(a:buffer_name, '\\', '/', 'g')
                            
  428              0.000467     if getbufvar(a:bufnr, '&modified') == 1
                                  let _ .= g:airline_symbols.modified
  428              0.000079     endif
  428              0.000166     return _

FUNCTION  <SNR>297_get()
    Defined: ~/.cache/vimfiles/repos/github.com/Raimondi/delimitMate/autoload/delimitMate.vim:23
Called 115 times
Total time:   0.000659
 Self time:   0.000659

count  total (s)   self (s)
  115              0.000472   let options = deepcopy(eval('s:options.' . bufnr('%')))
  115              0.000037   if a:0
                                return options[a:1]
  115              0.000021   endif
  115              0.000042   return options

FUNCTION  200()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/builder.vim:8
Called 10 times
Total time:   0.000017
 Self time:   0.000017

count  total (s)   self (s)
   10              0.000015   call add(self._sections, ['|', a:0 ? a:1 : '%='])

FUNCTION  201()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/builder.vim:12
Called 2 times
Total time:   0.000010
 Self time:   0.000008

count  total (s)   self (s)
    2              0.000003   let spc = empty(a:contents) ? '' : g:airline_symbols.space
    2   0.000006   0.000004   call self.add_section(a:group, spc.a:contents.spc)

FUNCTION  202()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/builder.vim:17
Called 47 times
Total time:   0.000080
 Self time:   0.000080

count  total (s)   self (s)
   47              0.000071   call add(self._sections, [a:group, a:contents])

FUNCTION  204()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/builder.vim:25
Called 2 times
Total time:   0.000003
 Self time:   0.000003

count  total (s)   self (s)
    2              0.000003   call insert(self._sections, [a:group, a:contents], a:position)

FUNCTION  205()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/builder.vim:29
Called 4 times
Total time:   0.000009
 Self time:   0.000009

count  total (s)   self (s)
    4              0.000008   call insert(self._sections, ['', a:text], a:position)

FUNCTION  206()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/builder.vim:33
Called 2 times
Total time:   0.000002
 Self time:   0.000002

count  total (s)   self (s)
    2              0.000002   return len(self._sections)

FUNCTION  207()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/builder.vim:62
Called 12 times
Total time:   0.014057
 Self time:   0.003454

count  total (s)   self (s)
   12              0.000007   let side = 1
   12              0.000005   let line = ''
   12              0.000006   let i = 0
   12              0.000013   let length = len(self._sections)
   12              0.000006   let split = 0
   12              0.000007   let is_empty = 0
   12              0.000008   let prev_group = ''
                            
   83              0.000056   while i < length
   71              0.000065     let section = self._sections[i]
   71              0.000053     let group = section[0]
   71              0.000059     let contents = section[1]
   71              0.000046     let pgroup = prev_group
   71   0.000661   0.000286     let prev_group = airline#builder#get_prev_group(self._sections, i)
   71              0.000085     if group ==# 'airline_c' && &buftype ==# 'terminal' && self._context.active
                                  let group = 'airline_term'
   71              0.000097     elseif group ==# 'airline_c' && !self._context.active && has_key(self._context, 'bufnr')
    3              0.000004       let group = 'airline_c'. self._context.bufnr
   68              0.000094     elseif prev_group ==# 'airline_c' && !self._context.active && has_key(self._context, 'bufnr')
    3              0.000004       let prev_group = 'airline_c'. self._context.bufnr
   71              0.000015     endif
   71              0.000027     if is_empty
    6              0.000004       let prev_group = pgroup
   71              0.000014     endif
   71   0.002931   0.000313     let is_empty = s:section_is_empty(self, contents)
                            
   71              0.000026     if is_empty
                                  " need to fix highlighting groups, since we
                                  " have skipped a section, we actually need
                                  " the previous previous group and so the
                                  " separator goes from the previous previous group
                                  " to the current group
    9              0.000005       let pgroup = group
   71              0.000014     endif
                            
   71              0.000035     if group == ''
    4              0.000003       let line .= contents
   67              0.000035     elseif group == '|'
   12              0.000005       let side = 0
   12              0.000012       let line .= contents
   12              0.000005       let split = 1
   55              0.000014     else
   55              0.000028       if prev_group == ''
   12              0.000016         let line .= '%#'.group.'#'
   43              0.000017       elseif split
    9              0.000004         if !is_empty
    9   0.001545   0.000119           let line .= s:get_transitioned_separator(self, prev_group, group, side)
    9              0.000002         endif
    9              0.000004         let split = 0
   34              0.000008       else
   34              0.000014         if !is_empty
   28   0.005393   0.000246           let line .= s:get_separator(self, prev_group, group, side)
   34              0.000008         endif
   55              0.000016       endif
   55   0.001306   0.000271       let line .= is_empty ? '' : s:get_accented_line(self, group, contents)
   71              0.000015     endif
                            
   71              0.000039     let i = i + 1
   83              0.000128   endwhile
                            
   12              0.000007   if !self._context.active
                                "let line = substitute(line, '%#airline_c#', '%#airline_c'.self._context.bufnr.'#', '')
    5              0.000097     let line = substitute(line, '%#.\{-}\ze#', '\0_inactive', 'g')
   12              0.000003   endif
   12              0.000007   return line

FUNCTION  <SNR>342_update_untracked()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/branch.vim:202
Called 1380 times
Total time:   0.135883
 Self time:   0.126595

count  total (s)   self (s)
 1380              0.078414   let file = expand("%:p")
 1380              0.005451   if empty(file) || isdirectory(file) || !empty(&buftype)
                                return
 1380              0.000263   endif
                            
 1380              0.000929   let needs_update = 1
 1380              0.002549   let vcs_checks   = get(g:, "airline#extensions#branch#vcs_checks", ["untracked", "dirty"])
 4140              0.002931   for vcs in keys(s:vcs_config)
 2760              0.005030     if file =~ s:vcs_config[vcs].exclude
                                  " Skip check for files that live in the exclude directory
                                  let needs_update = 0
 2760              0.000891     endif
 2760              0.003336     if has_key(s:vcs_config[vcs].untracked, file)
 1378              0.000756       let needs_update = 0
 1378   0.014296   0.006862       call airline#extensions#branch#update_untracked_config(file, vcs)
 2760              0.000477     endif
 4140              0.007027   endfor
                            
 1380              0.000630   if !needs_update
 1378              0.000425     return
    2              0.000000   endif
                            
    6              0.000003   for vcs in keys(s:vcs_config)
                                " only check, for git, if fugitive is installed
                                " and for 'hg' if lawrencium is installed, else skip
    4   0.000014   0.000009     if vcs is# 'git' && (!airline#util#has_fugitive() && !airline#util#has_gina())
                                  continue
    4   0.000013   0.000008     elseif vcs is# 'mercurial' && !airline#util#has_lawrencium()
    2              0.000014       continue
    2              0.000000     endif
    2              0.000001     let config = s:vcs_config[vcs]
                                " Note that asynchronous update updates s:vcs_config only, and only
                                " s:update_untracked updates b:buffer_vcs_config. If s:vcs_config is
                                " invalidated again before s:update_untracked is called, then we lose the
                                " result of the previous call, i.e. the head string is not updated. It
                                " doesn't happen often in practice, so we let it be.
    2              0.000002     if index(vcs_checks, 'untracked') > -1
    2   0.001648   0.000254       call airline#async#vcs_untracked(config, file, vcs)
    2              0.000000     endif
                                " Check clean state of repo
    2              0.000002     if index(vcs_checks, 'dirty') > -1
    2   0.000457   0.000007       call airline#async#vcs_clean(config.dirty, file, vcs)
    2              0.000001     endif
    4              0.000002   endfor

FUNCTION  matchup#perf#toc()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup/perf.vim:19
Called 1338 times
Total time:   0.014217
 Self time:   0.014217

count  total (s)   self (s)
 1338              0.002698   let l:elapsed = s:Reltimefloat(reltime(s:time_start[a:context]))
                            
 1338              0.001362   let l:key = a:context.'#'.a:state
 1338              0.001418   if has_key(g:matchup#perf#times, l:key)
 1323              0.001259     if l:elapsed > g:matchup#perf#times[l:key].maximum
   16              0.000018       let g:matchup#perf#times[l:key].maximum = l:elapsed
 1323              0.000243     endif
 1323              0.001311     let g:matchup#perf#times[l:key].last = l:elapsed
 1323              0.002324     let g:matchup#perf#times[l:key].emavg = s:alpha*l:elapsed + (1-s:alpha)*g:matchup#perf#times[l:key].emavg
   15              0.000003   else
   15              0.000032     let g:matchup#perf#times[l:key] = { 'maximum' : l:elapsed, 'emavg'   : l:elapsed, 'last'    : l:elapsed,}
 1338              0.000235   endif

FUNCTION  79()
    Defined: ~/.SpaceVim/autoload/SpaceVim/api/vim/buffer.vim:79
Called 3 times
Total time:   0.000010
 Self time:   0.000010

count  total (s)   self (s)
    3              0.000005   if has('patch-8.1.1924')
    3              0.000003     return call('bufname', a:000)
                              else
                                if a:0 ==# 0
                                  return bufname('%')
                                else
                                return call('bufname', a:000)
                                endif
                              endif

FUNCTION  airline#parts#crypt()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/parts.vim:61
Called 1380 times
Total time:   0.003034
 Self time:   0.003034

count  total (s)   self (s)
 1380              0.002647   return g:airline_detect_crypt && exists("+key") && !empty(&key) ? g:airline_symbols.crypt : ''

FUNCTION  matchup#pos#equal()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup/pos.vim:106
Called 391 times
Total time:   0.011840
 Self time:   0.002895

count  total (s)   self (s)
  391   0.006507   0.001298   let l:pos1 = s:parse_args(a:p1)
  391   0.004743   0.001008   let l:pos2 = s:parse_args(a:p2)
  391              0.000484   return l:pos1[:1] == l:pos2[:1]

FUNCTION  airline#extensions#tabline#buflist#clean()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/tabline/buflist.vim:10
Called 1 time
Total time:   0.000012
 Self time:   0.000010

count  total (s)   self (s)
    1              0.000001   if !exists('#airline')
                                " airline disabled
                                return
    1              0.000000   endif
    1   0.000005   0.000004   call airline#extensions#tabline#buflist#invalidate()
    1   0.000005   0.000004   call airline#extensions#tabline#buffers#invalidate()

FUNCTION  cursorword#cursormoved()
    Defined: ~/.SpaceVim/bundle/vim-cursorword/autoload/cursorword.vim:39
Called 395 times
Total time:   0.002411
 Self time:   0.002411

count  total (s)   self (s)
  395              0.000373     if get(w:, 'cursorword_match')
                                  silent! call matchdelete(w:cursorword_id)
                                  let w:cursorword_match = 0
                                  let w:cursorword_state = []
  395              0.000079     endif
  395              0.000434     call timer_stop(s:timer)
  395              0.000528     let s:timer = timer_start(s:delay, 'cursorword#timer_callback')

FUNCTION  <SNR>387_get_separator_change()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/tabline/builder.vim:68
Called 4 times
Total time:   0.000099
 Self time:   0.000020

count  total (s)   self (s)
    4   0.000098   0.000019   return s:get_separator_change_with_end(a:new_group, a:old_group, a:end_group, a:end_group, a:sep_size, a:alt_sep_size)

FUNCTION  <SNR>360_section_is_empty()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/builder.vim:182
Called 71 times
Total time:   0.002619
 Self time:   0.001948

count  total (s)   self (s)
   71              0.000039   let start=1
                            
                              " do not check for inactive windows or the tabline
   71              0.000045   if a:self._context.active == 0
   22              0.000010     return 0
   49              0.000042   elseif get(a:self._context, 'tabline', 0)
   22              0.000006     return 0
   27              0.000005   endif
                            
                              " only check, if airline#skip_empty_sections == 1
   27              0.000053   if get(g:, 'airline_skip_empty_sections', 0) == 0 || get(w:, 'airline_skip_empty_sections', -1) == 0
                                return 0
   27              0.000005   endif
                            
                              " special case: When the content is %=, that is the
                              " separation marker, which switches between left- and
                              " right-aligned content.
                              " Consider that to be empty, so that the previous previous
                              " group is correctly remembered in the builder() function
   27              0.000035   if empty(a:content) || a:content is# '%='
    3              0.000001     return 1
   24              0.000004   endif
                            
   24              0.000729   let stripped = substitute(a:content, '\(%{.*}\|%#__accent_[^#]*#\|%#__restore__#\|%( \| %)\)', '', 'g')
                            
   24              0.000019   if !empty(stripped)
   12              0.000005     return 0 " There is content in the statusline
   12              0.000002   endif
                            
   12              0.000007   let exprlist = []
   12              0.000549   call substitute(a:content, '%{\([^}]*\)}', '\=add(exprlist, submatch(1))', 'g')
                            
   24              0.000019   for expr in exprlist
   18              0.000006     try
                                  " catch all exceptions, just in case
   18   0.000815   0.000144       if !empty(eval(expr))
    6              0.000003         return 0
   12              0.000003       endif
                                catch
                                  return 0
   18              0.000006     endtry
   18              0.000006   endfor
    6              0.000002   return 1

FUNCTION  coc#util#get_fullpath()
    Defined: ~/.cache/vimfiles/repos/github.com/neoclide/coc.nvim_release/autoload/coc/util.vim:525
Called 414 times
Total time:   0.021875
 Self time:   0.019265

count  total (s)   self (s)
  414              0.000476   let nr = a:0 == 0 ? bufnr('%') : a:1
  414              0.000274   if !bufloaded(nr)
                                return ''
  414              0.000078   endif
  414              0.000445   if s:is_vim && getbufvar(nr, '&buftype') ==# 'terminal'
                                let job = term_getjob(nr)
                                let pid = job_info(job)->get('process', 0)
                                let cwd = fnamemodify(getcwd(), ':~')
                                return 'term://' . cwd . '//' . pid . ':' . substitute(bufname(nr), '^!', '', '')
  414              0.000071   endif
  414              0.000301   let name = bufname(nr)
  414   0.018232   0.015622   return empty(name) ? '' : coc#util#win32unix_to_node(fnamemodify(name, ':p'))

FUNCTION  <SNR>533_get_delim_multi()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup/delim.vim:43
Called 393 times
Total time:   0.082355
 Self time:   0.007921

count  total (s)   self (s)
  393              0.000233   let l:best = {}
  749              0.001099   for l:e in get(get(b:, 'matchup_active_engines', {}), a:opts.type, [])
  393   0.076495   0.002061     let l:res = call(s:engines[l:e].get_delim, [a:opts])
  393              0.000360     if l:res is 0 | return | endif
  393              0.000800     if empty(l:res) | continue | endif
   37              0.000020     if a:opts.direction ==# 'current'
   37              0.000015       return l:res
                                elseif a:opts.direction ==# 'next' && (empty(l:best) || matchup#pos#smaller(l:res, l:best))
                                  let l:best = l:res
                                elseif a:opts.direction ==# 'prev' && (empty(l:best) || matchup#pos#larger(l:res, l:best))
                                  let l:best = l:res
                                endif
  356              0.000198   endfor
  356              0.000153   return l:best

FUNCTION  <SNR>211_on_window_changed()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/plugin/airline.vim:52
Called 9 times
Total time:   0.017386
 Self time:   0.000292

count  total (s)   self (s)
                              " don't trigger for Vim popup windows
    9              0.000016   if &buftype is# 'popup'
                                return
    9              0.000002   endif
                            
    9              0.000018   if pumvisible() && (!&previewwindow || g:airline_exclude_preview)
                                " do not trigger for previewwindows
                                return
    9              0.000002   endif
                            
    9              0.000017   let s:active_winnr = winnr()
                              " Handle each window only once, since we might come here several times for
                              " different autocommands.
    9              0.000030   let key = [bufnr('%'), s:active_winnr, winnr('$'), tabpagenr(), &filetype]
                            
    9              0.000036   if get(g:, 'airline_last_window_changed', []) == key && &statusline is# '%!airline#statusline('.s:active_winnr.')' && &filetype !~? 'gitcommit'
                                " fugitive is special, it changes names and filetypes several times,
                                " make sure the caching does not get into its way
    2              0.000001     if a:event ==# 'BufUnload'
                                  " in the BufUnload event, make sure the cacheing does not prevent
                                  " removing stale entries
    1   0.000019   0.000005       call airline#highlighter#remove_separators_for_bufnr(expand('<abuf>'))
    2              0.000001     endif
    2              0.000000     return
    7              0.000002   endif
                            
    7              0.000012   let g:airline_last_window_changed = key
    7   0.000032   0.000021   call s:init()
    7   0.017078   0.000028   call airline#update_statusline()
                            
    7              0.000006   if a:event ==# 'BufUnload'
    1   0.000025   0.000007     call airline#highlighter#remove_separators_for_bufnr(expand('<abuf>'))
    7              0.000002   endif

FUNCTION  <SNR>195_Call()
    Defined: ~/.cache/vimfiles/repos/github.com/neoclide/coc.nvim_release/autoload/coc/util.vim:291
Called 6 times
Total time:   0.001124
 Self time:   0.000606

count  total (s)   self (s)
    6              0.000008   try
    6   0.000549   0.000031     call call(a:method, a:args)
                                " don't redraw for command-line/prompt mode
    6              0.000036     if mode() !~# '^[cr]'
    6              0.000511       redraw
    6              0.000002     endif
                              catch /.*/
                                return 0
    6              0.000003   endtry

FUNCTION  fzf_preview#remote#mr#append()
    Defined: ~/.config/coc/extensions/node_modules/coc-fzf-preview/autoload/fzf_preview/remote/mr.vim:1
Called 3 times
Total time:   0.044431
 Self time:   0.019587

count  total (s)   self (s)
    3   0.000602   0.000015   let files = s:get_files_with_create_directory(a:cache_path)
                            
    3              0.000005   call insert(files, a:path)
    3   0.043821   0.019563   call writefile(fzf_preview#remote#util#uniq(files)[:g:fzf_preview_mru_limit - 1], a:cache_path)

FUNCTION  SpaceVim#plugins#history#jumppos()
    Defined: ~/.SpaceVim/autoload/SpaceVim/plugins/history.vim:25
Called 2 times
Total time:   0.000041
 Self time:   0.000040

count  total (s)   self (s)
                              " nvim filename 
                              " BufReadPost event before VimEnter
    2              0.000002   if empty(s:filepos)
    2   0.000006   0.000005     call s:read_cache()
    2              0.000000   endif
    2              0.000014   let [l, c] = get(s:filepos, expand('%:p'), [0, 0])
    2              0.000013   call s:LOG.debug(printf('jump to pos: [%s, %s]', l, c))
    2              0.000001   if l != 0 && c != 0
                                call cursor(l, c)
    2              0.000000   endif

FUNCTION  243()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/tabline/builder.vim:41
Called 2 times
Total time:   0.005107
 Self time:   0.000045

count  total (s)   self (s)
    2   0.000141   0.000004   let title = self.get_title(a:index)
    2   0.004915   0.000008   let title_size = s:tabline_evaluated_length(title) + a:sep_size
    2              0.000002   if a:force || self._remaining_space >= title_size
    2              0.000001     let pos = a:pos
    2              0.000002     if has_key(self, "get_pretitle")
    2   0.000018   0.000007       call self.insert_raw(self.get_pretitle(a:index), pos)
    2              0.000002       let self._right_position += 1
    2              0.000001       let pos += 1
    2              0.000000     endif
                            
    2   0.000007   0.000004     call self.insert_section(a:group, title, pos)
    2              0.000001     let self._right_position += 1
    2              0.000001     let pos += 1
                            
    2              0.000002     if has_key(self, "get_posttitle")
    2   0.000008   0.000005       call self.insert_raw(self.get_posttitle(a:index), pos)
    2              0.000001       let self._right_position += 1
    2              0.000001       let pos += 1
    2              0.000000     endif
                            
    2              0.000002     let self._remaining_space -= title_size
    2              0.000001     return 1
                              endif
                              return 0

FUNCTION  BookmarkMapKeys()
    Defined: ~/Workspace/dotfiles/SpaceVim/lib/plugins/vim-bookmarks.after.vim:21
Called 2 times
Total time:   0.000036
 Self time:   0.000036

count  total (s)   self (s)
    2              0.000003   if index(s:filetypes, &ft) >= 0
                                try
                                  unmap Mm
                                  unmap Mi
                                  unmap Mj
                                  unmap Mk
                                  unmap Ma
                                  unmap Mc
                                  unmap Mx
                                  unmap Mkk
                                  unmap Mjj
                                catch
                                endtry
    2              0.000000   else
    2              0.000007     nnoremap Mm :BookmarkToggle<cr>
    2              0.000002     nnoremap Mi :BookmarkAnnotate<cr>
    2              0.000002     nnoremap Mj :BookmarkNext<cr>
    2              0.000002     nnoremap Mk :BookmarkPrev<cr>
    2              0.000002     nnoremap Ma :BookmarkShowAll<cr>
    2              0.000002     nnoremap Mc :BookmarkClear<cr>
    2              0.000002     nnoremap Mx :BookmarkClearAll<cr>
    2              0.000002     nnoremap Mkk :BookmarkMoveUp
    2              0.000002     nnoremap Mjj :BookmarkMoveDown
    2              0.000000   endif

FUNCTION  airline#extensions#nvimlsp#get_warning()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/nvimlsp.vim:60
Called 3 times
Total time:   0.000043
 Self time:   0.000012

count  total (s)   self (s)
    3   0.000042   0.000011   return airline#extensions#nvimlsp#get('Warning')

FUNCTION  coc#window#visible_range()
    Defined: ~/.cache/vimfiles/repos/github.com/neoclide/coc.nvim_release/autoload/coc/window.vim:171
Called 4 times
Total time:   0.000061
 Self time:   0.000061

count  total (s)   self (s)
    4              0.000015   let winid = a:winid == 0 ? win_getid() : a:winid
    4              0.000023   let info = get(getwininfo(winid), 0, v:null)
    4              0.000004   if empty(info)
                                return v:null
    4              0.000002   endif
    4              0.000010   return [info['topline'], info['botline']]

FUNCTION  conflict_marker#detect#markers()
    Defined: ~/.cache/vimfiles/repos/github.com/rhysd/conflict-marker.vim/autoload/conflict_marker/detect.vim:4
Called 2 times
Total time:   0.000130
 Self time:   0.000130

count  total (s)   self (s)
    2              0.000002     if !g:conflict_marker_enable_detect
                                    return
    2              0.000000     endif
    2              0.000007     let view = winsaveview()
    2              0.000001     try
    2              0.000003         keepjumps call cursor(1, 1)
    2              0.000005         for marker in [g:conflict_marker_begin, g:conflict_marker_separator, g:conflict_marker_end]
    2              0.000098             if search(marker, 'cW') == 0
    2              0.000001                 return 0
                                        endif
                                    endfor
                            
                                    return 1
    2              0.000001     finally
    2              0.000005         call winrestview(view)
    2              0.000001     endtry

FUNCTION  <SNR>529_on_stdout()
    Defined: ~/.cache/vimfiles/repos/github.com/RRethy/vim-hexokinase/autoload/hexokinase/v2/scraper.vim:114
Called 1 time
Total time:   0.000025
 Self time:   0.000021

count  total (s)   self (s)
    2              0.000002     for line in a:data
    1   0.000017   0.000013         let colour = s:parse_colour(line)
    1              0.000001         if !empty(colour)
                                        call add(self.colours, colour)
    1              0.000000         endif
    2              0.000001     endfor

FUNCTION  SpaceVim#mapping#guide#theme#hi()
    Defined: ~/.SpaceVim/autoload/SpaceVim/mapping/guide/theme.vim:9
Called 3 times
Total time:   0.000356
 Self time:   0.000111

count  total (s)   self (s)
    3              0.000023     let name = get(g:, 'colors_name', 'gruvbox')
    3              0.000003     try
    3   0.000135   0.000031         let t = SpaceVim#mapping#guide#theme#{name}#palette()
                                catch /^Vim\%((\a\+)\)\=:E117/
                                    let t = SpaceVim#mapping#guide#theme#gruvbox#palette()
    3              0.000003     endtry
    3   0.000178   0.000038     call s:hi(t)

FUNCTION  matchup#delim#get_current()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup/delim.vim:28
Called 393 times
Total time:   0.085766
 Self time:   0.003410

count  total (s)   self (s)
  393   0.085638   0.003283   return s:get_delim_multi(extend({ 'direction' : 'current', 'type' : a:type, 'side' : a:side,}, get(a:, '1', {})))

FUNCTION  airline#highlighter#remove_separators_for_bufnr()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/highlighter.vim:189
Called 2 times
Total time:   0.000032
 Self time:   0.000032

count  total (s)   self (s)
                                " remove all separators, that have the buffer number in their name,
                                " but do not be too greedy!
    2              0.000002     let pat = 'c' . a:bufnr . '\(\D\|$\)'
    2              0.000027     call filter(s:separators, 'v:key !~# pat')

FUNCTION  hexokinase#utils#getPatModifications()
    Defined: ~/.cache/vimfiles/repos/github.com/RRethy/vim-hexokinase/autoload/hexokinase/utils.vim:99
Called 2 times
Total time:   0.000057
 Self time:   0.000057

count  total (s)   self (s)
    2              0.000005     if has_key(g:Hexokinase_ftOptOutPatterns, &filetype)
                                    let dp = g:Hexokinase_ftOptOutPatterns[&filetype]
                                    if type(dp) == 1
                                        return ['-dp', substitute(dp, '\s', '', 'g')]
                                    elseif type(dp) == 3
                                        return ['-dp', join(dp, ',')]
                                    else
                                        echohl Error | echom printf('ERROR: g:Hexokinase_ftOptOutPatterns[%s] must be a string or a list', &filetype) | echohl None
                                    endif
    2              0.000002     elseif has_key(g:Hexokinase_ftOptInPatterns, &filetype)
                                    let ep = g:Hexokinase_ftOptInPatterns[&filetype]
                                    if type(ep) == 1
                                        return ['-ep', substitute(ep, '\s', '', 'g')]
                                    elseif type(ep) == 3
                                        return ['-ep', join(ep, ',')]
                                    else
                                        echohl Error | echom printf('ERROR: g:Hexokinase_ftOptInPatterns[%s] must be a string or a list', &filetype) | echohl None
                                    endif
    2              0.000002     elseif !empty(g:Hexokinase_optOutPatterns)
                                    if type(g:Hexokinase_optOutPatterns) == 1
                                        return ['-dp', substitute(g:Hexokinase_optOutPatterns, '\s', '', 'g')]
                                    elseif type(g:Hexokinase_optOutPatterns) == 3
                                        return ['-dp', join(g:Hexokinase_optOutPatterns, ',')]
                                    else
                                        echohl Error | echom 'ERROR: g:Hexokinase_optOutPatterns must be a string or a list' | echohl None
                                    endif
    2              0.000002     elseif !empty(g:Hexokinase_optInPatterns)
    2              0.000002         if type(g:Hexokinase_optInPatterns) == 1
    2              0.000013             return ['-ep', substitute(g:Hexokinase_optInPatterns, '\s', '', 'g')]
                                    elseif type(g:Hexokinase_optInPatterns) == 3
                                        return ['-ep', join(g:Hexokinase_optInPatterns, ',')]
                                    else
                                        echohl Error | echom 'ERROR: g:Hexokinase_optInPatterns must be a string or a list' | echohl None
                                    endif
                                endif
                                return []

FUNCTION  <SNR>192_HandleWinScrolled()
    Defined: ~/.cache/vimfiles/repos/github.com/neoclide/coc.nvim_release/plugin/coc.vim:299
Called 375 times
Total time:   0.051999
 Self time:   0.013024

count  total (s)   self (s)
  375   0.024325   0.001783   call coc#float#reposition_cursor_floats(a:event)
  375              0.000325   if getwinvar(a:winid, 'float', 0)
                                call coc#float#nvim_scrollbar(a:winid)
  375              0.000070   endif
  375              0.000203   if !empty(a:event)
  375              0.000367     let opt = get(a:event, 'all', {})
  375              0.000424     if get(opt, 'topline', 0) == 0 && get(opt, 'height', 0) == 0
                                  " visible region not changed.
                                  return
  375              0.000067     endif
 1125              0.000745     for key in keys(a:event)
  750              0.000682       let winid = str2nr(key)
  750              0.000305       if winid != 0
  375              0.000915         let info = getwininfo(winid)
  375              0.000223         if !empty(info)
  375   0.018008   0.001575           call s:Autocmd('WinScrolled', winid, info[0]['bufnr'], [info[0]['topline'], info[0]['botline']])
  375              0.000081         endif
  750              0.000137       endif
 1125              0.000460     endfor
                              else
                                " v:event not exists on old version vim9
                                let info = getwininfo(a:winid)
                                if !empty(info)
                                  call s:Autocmd('WinScrolled', a:winid, info[0]['bufnr'], [info[0]['topline'], info[0]['botline']])
                                endif
  375              0.000062   endif

FUNCTION  <SNR>192_HandleBufEnter()
    Defined: ~/.cache/vimfiles/repos/github.com/neoclide/coc.nvim_release/plugin/coc.vim:267
Called 2 times
Total time:   0.000125
 Self time:   0.000010

count  total (s)   self (s)
    2              0.000001   if s:is_vim
                                call coc#api#Buf_flush(a:bufnr)
    2              0.000000   endif
    2   0.000121   0.000006   call s:Autocmd('BufEnter', a:bufnr)

FUNCTION  dein#util#_substitute_path()
    Defined: ~/.SpaceVim/bundle/dein.vim/autoload/dein/util.vim:595
Called 211 times
Total time:   0.000386
 Self time:   0.000386

count  total (s)   self (s)
  211              0.000363   return ((s:is_windows || has('win32unix')) && a:path =~# '\\') ? tr(a:path, '\', '/') : a:path

FUNCTION  <SNR>518_treesitter_init_module()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup.vim:416
Called 1 time
Total time:   0.000048
 Self time:   0.000048

count  total (s)   self (s)
    1   0.000004   0.000003   if !matchup#loader#_treesitter_may_be_supported()
                                return
    1              0.000000   endif
                            
    1              0.000001   lua <<LUA
                              vim.api.nvim_create_autocmd({'FileType'}, {
                                pattern = {'query'},
                                group = vim.api.nvim_create_augroup('matchup_filetype_query', {
                                  clear = true
                                }),
                                callback = function(ftevent)
                                  vim.api.nvim_create_autocmd({'BufWritePost'}, {
                                    buffer = ftevent.buf,
                                    group = vim.api.nvim_create_augroup('MatchupTreesitter', {
                                      clear = true
                                    }),
                                    callback = function(bwpevent)
                                      local _, _, query_lang = string.find(bwpevent.file, "([^/]*)/matchup.scm$")
                                      if query_lang then
                                        vim.treesitter.query.get:clear(
                                          query_lang,
                                          "matchup"
                                        )
                                      end
                                    end
                                  })
                                end
                              })
                            LUA

FUNCTION  <SNR>535_set_clean_variables()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/async.vim:67
Called 1 time
Total time:   0.000037
 Self time:   0.000037

count  total (s)   self (s)
    1              0.000016   let var=getbufvar(fnameescape(a:file), 'buffer_vcs_config', {})
    1              0.000008   if has_key(var, a:vcs) && has_key(var[a:vcs], 'dirty') && type(getbufvar(fnameescape(a:file), 'buffer_vcs_config')) == type({})
    1              0.000001     let var[a:vcs].dirty=a:val
    1              0.000001     try
    1              0.000005       call setbufvar(fnameescape(a:file), 'buffer_vcs_config', var)
    1              0.000002       unlet! b:airline_head
                                catch
    1              0.000001     endtry
    1              0.000000   endif

FUNCTION  <SNR>533_get_delim()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup/delim.vim:324
Called 393 times
Total time:   0.074434
 Self time:   0.040918

count  total (s)   self (s)
                              " arguments: {{{2
                              "   opts = {
                              "     'direction'   : 'next' | 'prev' | 'current'
                              "     'type'        : 'delim_tex'
                              "                   | 'delim_all'
                              "                   | 'all'
                              "     'side'        : 'open'     | 'close'
                              "                   | 'both'     | 'mid'
                              "                   | 'both_all' | 'open_mid'
                              "   }
                              "
                              "  }}}2
                              " returns: {{{2
                              "   delim = {
                              "     lnum     : line number
                              "     cnum     : column number
                              "     type     : e.g., 'delim_tex'
                              "     match    : the actual text match
                              "     side     : 'open' | 'close' | 'mid'
                              "     class    : [ c1, c2 ] identifies the kind of match_words
                              "     skip     : skip state
                              "     get_matching: callback used to get matching delims
                              "     highlighting: whether the request was for highlighting
                              "
                              "     ... Parser dependent ...
                              "     augment  : how to match a corresponding open
                              "     groups   : dict of captured groups
                              "     regexone : the regex items, like \1foo
                              "     regextwo : the regex_capture items, like \(group\)foo
                              "     midmap   : ??
                              "   }
                              "
                              " }}}2
                            
  393              0.000389   if !get(b:, 'matchup_delim_enabled', 0)
                                return {}
  393              0.000069   endif
                            
  393              0.000717   if has('*state') && state('a') !=# '' | return {} | endif
                            
  393   0.002155   0.001536   call matchup#perf#tic('s:get_delim')
                            
  393   0.001165   0.000874   let l:save_pos = matchup#pos#get_cursor()
                            
  393   0.008243   0.001289   call matchup#loader#refresh_match_words()
                            
                              " this contains all the patterns for the specified type and side
  393              0.000703   let l:re = b:matchup_delim_re[a:opts.type][a:opts.side]
                            
  393              0.000334   let l:cursorpos = col('.')
                            
  393              0.000399   let l:insertmode = get(a:opts, 'insertmode', 0)
  393              0.000247   if l:cursorpos > 1 && l:insertmode
                                let l:cursorpos -= 1
  393              0.000066   endif
  393              0.000876   if l:cursorpos > strlen(getline('.')) && stridx("vV\<c-v>", mode()) > -1
                                let l:cursorpos -= 1
  393              0.000061   endif
                            
  393   0.003594   0.003156   call matchup#delim#set_invert_skip(0)
                            
  393              0.000281   if a:opts.direction ==# 'current'
  393              0.001041     let l:check_skip = get(a:opts, 'check_skip', g:matchup_delim_noskips >= 2 || g:matchup_delim_noskips >= 1     && getline(line('.'))[l:cursorpos-1] =~? '[^[:punct:]]')
  393              0.000448     if l:check_skip && matchup#delim#skip(line('.'), l:cursorpos)
                                  return {}
  393              0.000078     endif
                              else
                                " check skip if cursor is not currently in skip
                                let l:check_skip = get(a:opts, 'check_skip', !matchup#delim#skip(line('.'), l:cursorpos) || g:matchup_delim_noskips >= 2)
  393              0.000070   endif
                            
  393              0.000351   let a:opts.cursorpos = l:cursorpos
                            
                              " for current, we want to find matches that end after the cursor
                              " note: we expect this to give false-positives with \ze
  393              0.000199   if a:opts.direction ==# 'current'
  393              0.000894     let l:re .= '\%>'.(l:cursorpos).'c'
  393              0.000075   endif
                            
                              " allow overlapping delimiters
                              " without this, the > in <tag> would not be found
  393              0.000527   if b:matchup_delim_re[a:opts.type]._engine_info.has_zs[a:opts.side]
                                let l:save_cpo = &cpo
                                noautocmd set cpo-=c
  393              0.000094   else
                                " faster than changing cpo but doesn't work right with \zs
  393              0.000311     let l:re .= '\&'
  393              0.000072   endif
                            
  393              0.000292   let l:need_restore_cursor = 0
                            
                              " stopline may depend on the current action
  393              0.000463   let l:stopline = get(a:opts, 'stopline', s:stopline)
                            
                              " in the first pass, we get matching line and column numbers
                              " this is intended to be as fast as possible, with no capture groups
                              " we look for a match on this line (if direction == current)
                              " or forwards or backwards (if direction == next or prev)
                              " for current, we actually search leftwards from the cursor
  393              0.000234   while 1
  393   0.001386   0.001004     let l:to = matchup#perf#timeout()
  393              0.007086     let [l:lnum, l:cnum] = a:opts.direction ==# 'next' ? searchpos(l:re, 'cnW', line('.') + l:stopline, l:to) : a:opts.direction ==# 'prev'   ? searchpos(l:re, 'bcnW',               max([line('.') - l:stopline, 1]), l:to)   : searchpos(l:re, l:insertmode ? 'bnW' : 'bcnW',               line('.'), l:to)
  393              0.000522     if l:lnum == 0 | break | endif
                            
                                " note: the skip here should never be called
                                " in 'current' mode, but be explicit
   37              0.000150     if a:opts.direction !=# 'current' && (l:check_skip || g:matchup_delim_noskips == 1     && getline(l:lnum)[l:cnum-1] =~? '[^[:punct:]]'     || g:matchup_delim_noskips >= 2) && matchup#delim#skip(l:lnum, l:cnum) && (a:opts.direction ==# 'prev' ? (l:lnum > 1 || l:cnum > 1)     : (l:lnum < line('$') || l:cnum < len(getline('$'))))
                            
                                  " invalid match, move cursor and keep looking
                                  call matchup#pos#set_cursor(a:opts.direction ==# 'next' ? matchup#pos#next(l:lnum, l:cnum) : matchup#pos#prev(l:lnum, l:cnum))
                                  let l:need_restore_cursor = 1
                                  continue
   37              0.000007     endif
                            
   37              0.000009     break
  393              0.000281   endwhile
                            
                              " restore cpo if necessary
                              " note: this messes with cursor position
  393              0.000311   if exists('l:save_cpo')
                                noautocmd let &cpo = l:save_cpo
                                let l:need_restore_cursor = 1
  393              0.000068   endif
                            
                              " restore cursor
  393              0.000188   if l:need_restore_cursor
                                call matchup#pos#set_cursor(l:save_pos)
  393              0.000064   endif
                            
  393   0.006054   0.001023   call matchup#perf#toc('s:get_delim', 'first_pass')
                            
                              " nothing found, leave now
  393              0.000160   if l:lnum == 0
  356   0.004381   0.001059     call matchup#perf#toc('s:get_delim', 'nothing_found')
  356              0.000147     return {}
   37              0.000006   endif
                            
   37   0.000347   0.000108   if matchup#perf#timeout_check()
                                return {}
   37              0.000006   endif
                            
   37              0.000023   let l:skip_state = 0
   37              0.000037   if !l:check_skip && (!&synmaxcol || l:cnum <= &synmaxcol)
                                " XXX: workaround an apparent obscure vim bug where the
                                " reported syntax id is incorrect on the first synID() call
   37   0.003199   0.000106     call matchup#delim#skip(l:lnum, l:cnum)
   37   0.000286   0.000093     if matchup#perf#timeout_check()
                                  return {}
   37              0.000007     endif
                            
   37   0.000931   0.000120     let l:skip_state = matchup#delim#skip(l:lnum, l:cnum)
   37              0.000008   endif
                            
                              " now we get more data about the match in this position
                              " there may be capture groups which need to be stored
                            
                              " result stub, to be filled by the parser when there is a match
   37              0.000089   let l:result = { 'lnum'     : l:lnum, 'cnum'     : l:cnum, 'type'     : '', 'match'    : '', 'side'     : '', 'class'    : [], 'skip'     : l:skip_state,}
                            
   37              0.000080   for l:P in s:engines.classic.parsers[a:opts.type]
   37   0.011909   0.000195     let l:parser_result = l:P(l:lnum, l:cnum, a:opts)
   37              0.000030     if !empty(l:parser_result)
   37              0.000152       let l:result = extend(l:parser_result, l:result, 'keep')
   37              0.000009       break
                                endif
   37              0.000019   endfor
                            
   37   0.000535   0.000108   call matchup#perf#toc('s:get_delim', 'got_results')
                            
   37              0.000038   return empty(l:result.type) ? {} : l:result

FUNCTION  <SNR>518_omap()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup.vim:190
Called 2 times
Total time:   0.000056
 Self time:   0.000056

count  total (s)   self (s)
    2              0.000050     if !hasmapto(a:rhs, a:mode) && ((a:0 > 0) || (maparg(a:lhs, a:mode) ==# ''))
    2              0.000006       silent execute a:mode . 'map <silent> ' a:lhs s:ignore_key . a:rhs
    2              0.000000     endif

FUNCTION  coc#compat#tabnr_id()
    Defined: ~/.cache/vimfiles/repos/github.com/neoclide/coc.nvim_release/autoload/coc/compat.vim:76
Called 15 times
Total time:   0.000061
 Self time:   0.000061

count  total (s)   self (s)
   15              0.000013   if s:is_vim
                                return coc#api#TabNrId(a:tabnr)
   15              0.000003   endif
   15              0.000029   return nvim_list_tabpages()[a:tabnr - 1]

FUNCTION  <SNR>342_update_hg_branch()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/branch.vim:148
Called 1380 times
Total time:   0.029136
 Self time:   0.025291

count  total (s)   self (s)
 1380   0.008035   0.004191   if airline#util#has_lawrencium()
                                let cmd='LC_ALL=C hg qtop'
                                let stl=lawrencium#statusline()
                                let file=expand('%:p')
                                if !empty(stl) && get(b:, 'airline_do_mq_check', 1)
                                  if g:airline#init#vim_async
                                    noa call airline#async#get_mq_async(cmd, file)
                                  elseif has("nvim")
                                    noa call airline#async#nvim_get_mq_async(cmd, file)
                                  else
                                    " remove \n at the end of the command
                                    let output=system(cmd)[0:-2]
                                    noa call airline#async#mq_output(output, file)
                                  endif
                                endif
                                " do not do mq check anymore
                                let b:airline_do_mq_check = 0
                                if exists("b:mq") && !empty(b:mq)
                                  if stl is# 'default'
                                    " Shorten default a bit
                                    let stl='def'
                                  endif
                                  let stl.=' ['.b:mq.']'
                                endif
                                let s:vcs_config['mercurial'].branch = stl
 1380              0.000291   else
 1380              0.001203     let s:vcs_config['mercurial'].branch = ''
 1380              0.000262   endif

FUNCTION  265()
    Defined: ~/.SpaceVim/bundle/neomru.vim/autoload/neomru.vim:135
Called 4 times
Total time:   0.000022
 Self time:   0.000022

count  total (s)   self (s)
    4              0.000021   return self.mtime < getftime(self.mru_file)

FUNCTION  267()
    Defined: ~/.SpaceVim/bundle/neomru.vim/autoload/neomru.vim:172
Called 6 times
Total time:   0.000647
 Self time:   0.000608

count  total (s)   self (s)
    6              0.000008   let is_force = get(a:000, 0, 0)
                            
                              " everything is loaded, done!
    6   0.000034   0.000012   if !is_force && self.is_loaded && !self.has_external_update()
    4              0.000001     return
    2              0.000000   endif
                            
    2              0.000001   let mru_file = self.mru_file
                            
    2              0.000052   if !filereadable(mru_file)
                                return
    2              0.000000   endif
                            
    2              0.000308   let file = readfile(mru_file)
    2              0.000002   if empty(file)
                                return
    2              0.000000   endif
                            
    2              0.000099   let [ver; items] = file
    2   0.000023   0.000006   if !self.version_check(ver)
                                return
    2              0.000000   endif
                            
    2              0.000001   if self.type ==# 'file'
    2              0.000000   endif
                            
                              " Assume properly saved and sorted. unique sort is not necessary here
    2              0.000089   call extend(self.candidates, items)
                            
    2              0.000001   if self.is_loaded
                                let self.candidates = s:uniq(self.candidates)
    2              0.000000   endif
                            
    2              0.000010   let self.mtime = getftime(mru_file)
    2              0.000001   let self.is_loaded = 1

FUNCTION  269()
    Defined: ~/.SpaceVim/bundle/neomru.vim/autoload/neomru.vim:216
Called 6 times
Total time:   0.000806
 Self time:   0.000159

count  total (s)   self (s)
    6   0.000791   0.000144   call self.load()
    6              0.000008   let index = index(self.candidates, a:path)
    6              0.000003   if index == 0
    6              0.000002     return
                              endif
                            
                              if index > 0
                                call remove(self.candidates, index)
                              endif
                              call insert(self.candidates, a:path)
                            
                              if len(self.candidates) > self.limit
                                let self.candidates = self.candidates[: self.limit - 1]
                              endif
                            
                              if localtime() > getftime(self.mru_file) + self.update_interval
                                call self.save()
                              endif

FUNCTION  <SNR>296_init()
    Defined: ~/.cache/vimfiles/repos/github.com/Raimondi/delimitMate/plugin/delimitMate.vim:44
Called 3 times
Total time:   0.002303
 Self time:   0.000642

count  total (s)   self (s)
                            " Initialize variables:
                              " autoclose
    3   0.000094   0.000010   call s:option_init("autoclose", 1)
                              " matchpairs
    3   0.000073   0.000018   call s:option_init("matchpairs", string(&matchpairs)[1:-2])
    3   0.000200   0.000096   call s:option_init("matchpairs_list", map(split(s:get('matchpairs', ''), '.:.\zs,\ze.:.'), 'split(v:val, ''^.\zs:\ze.$'')'))
    3   0.000049   0.000012   let pairs = s:get('matchpairs_list', [])
    3              0.000014   if len(filter(pairs, 'v:val[0] ==# v:val[1]'))
                                echohl ErrorMsg
                                echom 'delimitMate: each member of a pair in delimitMate_matchpairs must be different from each other.'
                                echom 'delimitMate: invalid pairs: ' . join(map(pairs, 'join(v:val, ":")'), ', ')
                                echohl Normal
                                return 0
    3              0.000001   endif
    3   0.000124   0.000026   call s:option_init("left_delims", map(copy(s:get('matchpairs_list', [])), 'v:val[0]'))
    3   0.000125   0.000025   call s:option_init("right_delims", map(copy(s:get('matchpairs_list', [])), 'v:val[1]'))
                              " quotes
    3   0.000074   0.000009   call s:option_init("quotes", "\" ' `")
    3   0.000109   0.000026   call s:option_init("quotes_list",split(s:get('quotes', ''), '\s\+'))
                              " nesting_quotes
    3   0.000069   0.000008   call s:option_init("nesting_quotes", [])
                              " excluded_regions
    3   0.000074   0.000009   call s:option_init("excluded_regions", "Comment")
    3   0.000127   0.000025   call s:option_init("excluded_regions_list", split(s:get('excluded_regions', ''), ',\s*'))
    3   0.000049   0.000014   let enabled = len(s:get('excluded_regions_list', [])) > 0
    3   0.000061   0.000009   call s:option_init("excluded_regions_enabled", enabled)
                              " expand_space
    3              0.000006   if exists("b:delimitMate_expand_space") && type(b:delimitMate_expand_space) == type("")
                                echom "b:delimitMate_expand_space is '".b:delimitMate_expand_space."' but it must be either 1 or 0!"
                                echom "Read :help 'delimitMate_expand_space' for more details."
                                unlet b:delimitMate_expand_space
                                let b:delimitMate_expand_space = 1
    3              0.000000   endif
    3              0.000007   if exists("g:delimitMate_expand_space") && type(g:delimitMate_expand_space) == type("")
                                echom "delimitMate_expand_space is '".g:delimitMate_expand_space."' but it must be either 1 or 0!"
                                echom "Read :help 'delimitMate_expand_space' for more details."
                                unlet g:delimitMate_expand_space
                                let g:delimitMate_expand_space = 1
    3              0.000001   endif
    3   0.000072   0.000008   call s:option_init("expand_space", 0)
                              " expand_cr
    3              0.000005   if exists("b:delimitMate_expand_cr") && type(b:delimitMate_expand_cr) == type("")
                                echom "b:delimitMate_expand_cr is '".b:delimitMate_expand_cr."' but it must be either 1 or 0!"
                                echom "Read :help 'delimitMate_expand_cr' for more details."
                                unlet b:delimitMate_expand_cr
                                let b:delimitMate_expand_cr = 1
    3              0.000001   endif
    3              0.000006   if exists("g:delimitMate_expand_cr") && type(g:delimitMate_expand_cr) == type("")
                                echom "delimitMate_expand_cr is '".g:delimitMate_expand_cr."' but it must be either 1 or 0!"
                                echom "Read :help 'delimitMate_expand_cr' for more details."
                                unlet g:delimitMate_expand_cr
                                let g:delimitMate_expand_cr = 1
    3              0.000000   endif
    3              0.000015   if ((&backspace !~ 'eol' || &backspace !~ 'start') && &backspace != 2) && ((exists('b:delimitMate_expand_cr') && b:delimitMate_expand_cr == 1) || (exists('g:delimitMate_expand_cr') && g:delimitMate_expand_cr == 1))
                                echom "delimitMate: There seems to be some incompatibility with your settings that may interfer with the expansion of <CR>. See :help 'delimitMate_expand_cr' for details."
    3              0.000001   endif
    3   0.000071   0.000008   call s:option_init("expand_cr", 0)
                              " expand_in_quotes
    3   0.000057   0.000008   call s:option_init('expand_inside_quotes', 0)
                              " jump_expansion
    3   0.000076   0.000023   call s:option_init("jump_expansion", 0)
                              " smart_matchpairs
    3   0.000061   0.000011   call s:option_init("smart_matchpairs", '^\%(\w\|\!\|[£$]\|[^[:punct:][:space:]]\)')
                              " smart_quotes
                              " XXX: backward compatibility. Ugly, should go the way of the dodo soon.
    3   0.000069   0.000033   let quotes = escape(join(s:get('quotes_list', []), ''), '\-^[]')
    3              0.000009   let default_smart_quotes = '\%(\w\|[^[:punct:][:space:]' . quotes . ']\|\%(\\\\\)*\\\)\%#\|\%#\%(\w\|[^[:space:][:punct:]' . quotes . ']\)'
    3              0.000006   if exists('g:delimitMate_smart_quotes') && type(g:delimitMate_smart_quotes) == type(0)
                                if g:delimitMate_smart_quotes
                                  unlet g:delimitMate_smart_quotes
                                else
                                  unlet g:delimitMate_smart_quotes
                                  let g:delimitMate_smart_quotes = ''
                                endif
    3              0.000001   endif
    3              0.000005   if exists('b:delimitMate_smart_quotes') && type(b:delimitMate_smart_quotes) == type(0)
                                if b:delimitMate_smart_quotes
                                  unlet b:delimitMate_smart_quotes
                                  if exists('g:delimitMate_smart_quotes') && type(g:delimitMate_smart_quotes) && g:delimitMate_smart_quotes
                                    let b:delimitMate_smart_quotes = default_smart_quotes
                                  endif
                                else
                                  unlet b:delimitMate_smart_quotes
                                  let b:delimitMate_smart_quotes = ''
                                endif
    3              0.000001   endif
    3   0.000060   0.000010   call s:option_init("smart_quotes", default_smart_quotes)
                              " apostrophes
    3   0.000070   0.000020   call s:option_init("apostrophes", "")
    3   0.000123   0.000037   call s:option_init("apostrophes_list", split(s:get('apostrophes', ''), ":\s*"))
                              " tab2exit
    3   0.000056   0.000008   call s:option_init("tab2exit", 1)
                              " balance_matchpairs
    3   0.000071   0.000008   call s:option_init("balance_matchpairs", 0)
                              " eol marker
    3   0.000069   0.000008   call s:option_init("insert_eol_marker", 1)
    3   0.000057   0.000008   call s:option_init("eol_marker", "")
                              " Everything is fine.
    3              0.000001   return 1

FUNCTION  airline#extensions#coc#get_current_function()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/coc.vim:45
Called 1380 times
Total time:   0.001643
 Self time:   0.001643

count  total (s)   self (s)
 1380              0.001444   return get(b:, 'coc_current_function', '')

FUNCTION  <SNR>521_add_matches()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup/matchparen.vim:1188
Called 37 times
Total time:   0.002691
 Self time:   0.002463

count  total (s)   self (s)
   37              0.000037   if !exists('w:matchup_match_id_list')
   37              0.000030     let w:matchup_match_id_list = []
   37              0.000007   endif
                            
                              " if MatchwordCur is undefined and MatchWord links to MatchParen
                              " (as default), behave like MatchWordCur is the same as MatchParenCur
                              " otherwise, MatchWordCur is the same as MatchWord
   37              0.000011   if a:0
   37              0.000165     let l:mwc = hlexists('MatchWordCur') ? 'MatchWordCur' : (synIDtrans(hlID('MatchWord')) == hlID('MatchParen')     ? 'MatchParenCur' : 'MatchWord')
   37              0.000007   endif
                            
  111              0.000051   for l:corr in a:corrlist
   74              0.000058     if a:0 && l:corr.match_index == a:1.match_index
   37   0.000255   0.000108       let l:group = s:wordish(l:corr) ? l:mwc : 'MatchParenCur'
   37              0.000007     else
   37   0.000163   0.000083       let l:group = s:wordish(l:corr) ? 'MatchWord' : 'MatchParen'
   74              0.000015     endif
                            
   74              0.000049     if exists('s:ns_id')
   74              0.000128       if strlen(l:corr.match) == 0 && matchup#loader#_treesitter_may_be_supported() && !g:matchup_treesitter_disable_virtual_text
                                    if hlexists('MatchupVirtualText')
                                      let l:group = 'MatchupVirtualText'
                                    endif
                                    call nvim_buf_set_extmark(0, s:ns_id, l:corr.lnum - 1, l:corr.cnum - 1, {   'virt_text': [[' ' . g:matchup_matchparen_end_sign . ' '                  . a:corrlist[0].match, l:group]],   'virt_text_pos': 'overlay'})
   74              0.000016       else
   74              0.000316         call nvim_buf_add_highlight(0, s:ns_id, l:group, l:corr.lnum - 1, l:corr.cnum - 1, l:corr.cnum - 1 + strlen(l:corr.match))
   74              0.000015       end
                                elseif exists('*matchaddpos')
                                  call add(w:matchup_match_id_list, matchaddpos(l:group, [[l:corr.lnum, l:corr.cnum, strlen(l:corr.match)]], 0))
                                else
                                  call add(w:matchup_match_id_list, matchadd(l:group, '\%'.(l:corr.lnum).'l\%'.(l:corr.cnum).'c' . '.\+\%<'.(l:corr.cnum+strlen(l:corr.match)+1).'c', 0))
   74              0.000017     endif
  111              0.000037   endfor

FUNCTION  <SNR>510_hi()
    Defined: ~/.SpaceVim/autoload/SpaceVim/mapping/guide/theme.vim:19
Called 3 times
Total time:   0.000141
 Self time:   0.000141

count  total (s)   self (s)
    3              0.000048     exe 'hi! LeaderGuiderPrompt ctermbg=' . a:t[0][2] . ' ctermfg=' . a:t[0][3] . ' cterm=bold gui=bold guifg=' . a:t[0][0] . ' guibg=' . a:t[0][1]
    3              0.000024     exe 'hi! LeaderGuiderSep1 ctermbg=' . a:t[1][2] . ' ctermfg=' . a:t[0][2] . ' cterm=bold gui=bold guifg=' . a:t[0][1] . ' guibg=' . a:t[1][1]
    3              0.000022     exe 'hi! LeaderGuiderName ctermbg=' . a:t[1][2] . ' ctermfg=' . a:t[1][3] . ' cterm=bold gui=bold guifg=' . a:t[1][0] . ' guibg=' . a:t[1][1]
    3              0.000021     exe 'hi! LeaderGuiderSep2 ctermbg=' . a:t[2][2] . ' ctermfg=' . a:t[1][2] . ' cterm=bold gui=bold guifg=' . a:t[1][1] . ' guibg=' . a:t[2][1]
    3              0.000019     exe 'hi! LeaderGuiderFill ctermbg=' . a:t[2][2] . ' ctermfg=' . a:t[2][3] . ' guifg=' . a:t[2][0] . ' guibg=' . a:t[2][1]

FUNCTION  airline#extensions#nvimlsp#get_error()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/nvimlsp.vim:64
Called 3 times
Total time:   0.000081
 Self time:   0.000013

count  total (s)   self (s)
    3   0.000081   0.000012   return airline#extensions#nvimlsp#get('Error')

FUNCTION  airline#extensions#keymap#status()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/keymap.vim:10
Called 1380 times
Total time:   0.020741
 Self time:   0.020741

count  total (s)   self (s)
 1380              0.003432   if (get(g:, 'airline#extensions#keymap#enabled', 1) && has('keymap'))
 1380              0.001930     let short_codes = get(g:, 'airline#extensions#keymap#short_codes', {})
 1380              0.002565     let label = get(g:, 'airline#extensions#keymap#label', g:airline_symbols.keymap)
 1380              0.001444     let default = get(g:, 'airline#extensions#keymap#default', '')
 1380              0.000753     if (label !=# '')
 1380              0.001369       let label .= ' '
 1380              0.000271     endif
 1380              0.001159     let keymap = &keymap
 1380              0.001315     if has_key(short_codes, keymap)
                                  let keymap = short_codes[keymap]
 1380              0.000256     endif
 1380              0.003740     return printf('%s', (!empty(keymap) && &iminsert ? (label . keymap) : (!empty(default) ? label . default : default)))
                              else
                                return ''
                              endif

FUNCTION  286()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup/matchparen.vim:135
Called 393 times
Total time:   0.010315
 Self time:   0.009727

count  total (s)   self (s)
  393              0.000416   if exists('w:matchup_match_id_list')
   37              0.000046     for l:id in w:matchup_match_id_list
                                  silent! call matchdelete(l:id)
   37              0.000016     endfor
   37              0.000038     unlet! w:matchup_match_id_list
  393              0.000080   endif
  393              0.000294   if exists('s:ns_id')
  393              0.000122     try
  393              0.000994       call nvim_buf_clear_namespace(0, s:ns_id, 0, -1)
                                catch /\<E12\>/
  393              0.000137     endtry
  393              0.000077   endif
                            
  393              0.001009   if !has('nvim') && exists('t:match_popup') && (exists('*win_gettype') ? win_gettype() !=# 'popup' : &buftype !=# 'terminal')
                                call s:do_popup_autocmd_leave(t:match_popup)
                                call popup_hide(t:match_popup)
  393              0.000356   elseif has('nvim')
  393   0.001719   0.001131     call s:close_floating_win()
  393              0.000073   endif
                            
  393              0.000316   if exists('w:matchup_oldstatus')
                                let &l:statusline = w:matchup_oldstatus
                                unlet w:matchup_oldstatus
                                if exists('#User#MatchupOffscreenLeave')
                                  doautocmd <nomodeline> User MatchupOffscreenLeave
                                endif
  393              0.000067   endif
  393              0.000284   if exists('w:matchup_statusline')
                                unlet w:matchup_statusline
  393              0.000062   endif
                            
  393              0.000255   let w:matchup_need_clear = 0

FUNCTION  288()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup/matchparen.vim:293
Called 392 times
Total time:   0.436382
 Self time:   0.001727

count  total (s)   self (s)
  392              0.000713   if !get(b:, 'matchup_matchparen_deferred', g:matchup_matchparen_deferred)
  392   0.435519   0.000864     return s:matchparen.highlight()
                              endif
                            
                              if !exists('w:matchup_timer')
                                let s:show_delay = g:matchup_matchparen_deferred_show_delay
                                let s:hide_delay = g:matchup_matchparen_deferred_hide_delay
                                let w:matchup_timer = timer_start(s:show_delay, function('s:timer_callback', [ win_getid() ]), {'repeat': -1})
                                if !exists('w:matchup_need_clear')
                                  let w:matchup_need_clear = 0
                                endif
                                let s:fade_time = g:matchup_matchparen_deferred_fade_time
                                if s:fade_time > 0
                                  let w:matchup_fade_timer = timer_start(s:fade_time, function('s:fade_timer_callback', [ win_getid() ]), {'repeat': -1})
                                  call timer_pause(w:matchup_fade_timer, 1)
                                endif
                              endif
                            
                              " keep the timer alive with a heartbeat
                              let w:matchup_pulse_time = reltime()
                            
                              " if the timer is paused, some time has passed
                              if timer_info(w:matchup_timer)[0].paused
                                " unpause the timer
                                call timer_pause(w:matchup_timer, 0)
                            
                                " set the hi time to the pulse time
                                let w:matchup_hi_time = w:matchup_pulse_time
                              endif

FUNCTION  289()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup/matchparen.vim:332
Called 393 times
Total time:   0.435915
 Self time:   0.034998

count  total (s)   self (s)
  393              0.000566   if !g:matchup_matchparen_enabled | return | endif
                            
  393              0.000445   if has('vim_starting') | return | endif
                            
  393   0.265948   0.001714   if !g:matchup_matchparen_pumvisible && s:pumvisible() | return | endif
                            
                              " try to avoid interfering with some auto-complete plugins
  393              0.001213   if has('*state') && state('a') !=# '' | return | endif
                            
  393              0.000934   if !get(b:, 'matchup_matchparen_enabled', 1) && get(b:, 'matchup_matchparen_fallback', 1) && s:pi_paren_sid()
                                return call(s:pi_paren_fcn, [])
  393              0.000074   endif
                            
  393              0.000436   if !get(b:, 'matchup_matchparen_enabled', 1) | return | endif
                            
  393              0.000531   let l:force_update    = a:0 >= 1 ? a:1 : 0
  393              0.000347   let l:changing_insert = a:0 >= 2 ? a:2 : 0
  393              0.000520   let l:real_mode = l:changing_insert ? v:insertmode : mode()
                            
  393   0.016665   0.004252   if !l:force_update && exists('w:last_changedtick') && exists('w:last_cursor') && matchup#pos#equal(w:last_cursor, matchup#pos#get_cursor()) && w:last_changedtick == b:changedtick
                                return
  393              0.000076   endif
  393              0.000324   let w:last_changedtick = b:changedtick
  393   0.002937   0.001809   let w:last_cursor = matchup#pos#get_cursor()
                            
  393   0.002143   0.001190   call matchup#perf#tic('matchparen.highlight')
                            
                              " request eventual clearing of stale matches
  393              0.000211   let l:token = {}
  393   0.013435   0.000904   call self.fade(0, [], l:token)
                            
  393              0.000348   let l:modes = g:matchup_matchparen_nomode
  393              0.000374   if get(g:, 'matchup_matchparen_novisual', 0)  " deprecated option name
                                let l:modes .= "vV\<c-v>"
  393              0.000065   endif
  393              0.000471   if stridx(l:modes, l:real_mode) >= 0
                                return
  393              0.000061   endif
                            
                              " prevent problems in visual block mode at the end of a line
  393   0.002308   0.002008   if get(matchup#pos#get_cursor(), 4, 0) == 2147483647 && "v\<c-v>" =~? mode()
                                return
  393              0.000062   endif
                            
                              " don't get matches when inside a closed fold
  393              0.000513   if foldclosed(line('.')) > -1
                                return
  393              0.000059   endif
                            
                              " give up when cursor is far into a very long line
  393              0.000502   if &synmaxcol && col('.') > &synmaxcol
                                return
  393              0.000059   endif
                            
                              " in insert mode, cursor is treated as being one behind
  393              0.000361   let l:insertmode = l:real_mode ==# 'i'
                            
                              " start the timeout period
  393              0.000957   let l:timeout = l:insertmode ? get(b:, 'matchup_matchparen_insert_timeout',           g:matchup_matchparen_insert_timeout) : get(b:, 'matchup_matchparen_timeout',           g:matchup_matchparen_timeout)
  393   0.002563   0.001386   call matchup#perf#timeout_start(l:timeout)
                            
  393   0.089429   0.002737   let l:current = matchup#delim#get_current('all', 'both_all', { 'insertmode': l:insertmode,   'stopline': g:matchup_matchparen_stopline,   'highlighting': 1, })
  393   0.004934   0.001155   call matchup#perf#toc('matchparen.highlight', 'get_current')
                            
  393              0.000485   if get(b:, 'matchup_matchparen_deferred', g:matchup_matchparen_deferred)
                                let l:hsa = get(b:, 'matchup_matchparen_hi_surround_always', g:matchup_matchparen_hi_surround_always)
                                if l:hsa > 0 && empty(l:current) || l:hsa > 1
                                  call s:highlight_surrounding(l:insertmode, !empty(l:current))
                                endif
  393              0.000063   endif
                            
  393              0.000234   if empty(l:current)
  356              0.000101     return
   37              0.000006   endif
                            
   37   0.013603   0.000198   let l:corrlist = matchup#delim#get_matching(l:current, { 'stopline': g:matchup_matchparen_stopline,   'highlighting': 1, })
   37   0.000458   0.000086   call matchup#perf#toc('matchparen.highlight', 'get_matching')
   37              0.000039   if empty(l:corrlist) | return | endif
                            
   37              0.000028   if g:matchup_transmute_enabled
   37              0.000045     if !exists('w:matchup_matchparen_context')
    1              0.000002       let w:matchup_matchparen_context = { 'normal': {   'current':   {},   'corrlist':  [],  }, 'prior': {}, 'counter': 0,}
   37              0.000006     endif
                            
   37              0.000034     let w:matchup_matchparen_context.counter += 1
                            
   37              0.000016     if !l:insertmode
   37              0.000084       let w:matchup_matchparen_context.prior = copy(w:matchup_matchparen_context.normal)
                            
   37              0.000035       let w:matchup_matchparen_context.normal.current = l:current
   37              0.000032       let w:matchup_matchparen_context.normal.corrlist = l:corrlist
   37              0.000007     endif
                            
                                " if transmuted, highlight again (will reset timeout)
   37   0.000461   0.000166     if matchup#transmute#tick(l:insertmode)
                                  " no force_update here because it would screw up prior
                                  return s:matchparen.highlight(0, l:changing_insert)
   37              0.000006     endif
   37              0.000006   endif
                            
   37              0.000074   if !has_key(l:current, 'match_index') || len(l:corrlist) <= (l:current.side ==# 'mid' ? 2 : 1) && !g:matchup_matchparen_singleton
                                " TODO this doesn't catch every case, needs refactor
                                " TODO singleton doesn't work right for mids
                                return
   37              0.000006   endif
                            
                              " prepare for (possibly) new highlights
   37              0.000031   let l:pos = [l:current.lnum, l:current.cnum]
   37   0.000254   0.000092   if self.fade(1, l:pos, l:token)
                                return
   37              0.000006   endif
                            
                              " store flag meaning highlighting is active
   37              0.000022   let w:matchup_need_clear = 1
                            
                              " disable off-screen when scrolling with j/k
   37              0.000141   let l:scrolling = get(g:matchup_matchparen_offscreen, 'scrolloff', 0) && winheight(0) > 2*&scrolloff && (line('.') == line('w$')-&scrolloff     && line('$') != line('w$')     || line('.') == line('w0')+&scrolloff)
                            
                              " show off-screen matches
   37              0.000048   let l:method = get(g:matchup_matchparen_offscreen, 'method', '')
   37              0.000080   if !empty(l:method) && l:method !=# 'none' && !l:current.skip && !l:scrolling && winheight(0) > 0
   37   0.000381   0.000112     call s:do_offscreen(l:current, l:method)
   37              0.000007   endif
                            
                              " add highlighting matches
   37   0.002807   0.000116   call s:add_matches(l:corrlist, l:current)
                            
                              " highlight the background between parentheses
   37              0.000033   if g:matchup_matchparen_hi_background >= 1
                                call s:highlight_background(l:corrlist)
   37              0.000006   endif
                            
                              " new highlights done, request fade away
   37   0.000214   0.000065   call self.fade(2, l:pos, l:token)
                            
   37   0.000450   0.000082   call matchup#perf#toc('matchparen.highlight', 'end')

FUNCTION  hexokinase#highlighters#foregroundfull#tearDownv2()
    Defined: ~/.cache/vimfiles/repos/github.com/RRethy/vim-hexokinase/autoload/hexokinase/highlighters/foregroundfull.vim:57
Called 2 times
Total time:   0.000018
 Self time:   0.000018

count  total (s)   self (s)
    2              0.000001     if s:isNvim040
    2              0.000002         if !bufexists(a:bufnr)
                                        return
    2              0.000000         endif
                            
    2              0.000002         if exists('*nvim_buf_clear_namespace')
    2              0.000004             call nvim_buf_clear_namespace(a:bufnr, s:namespace, 0, -1)
    2              0.000000         endif
                                else
                                    let b:hexokinase_colours = []
                                    if a:bufnr == bufnr('%')
                                        call s:hidehl()
                                    endif
    2              0.000000     endif

FUNCTION  dein#util#_tsort()
    Defined: ~/.SpaceVim/bundle/dein.vim/autoload/dein/util.vim:556
Called 2 times
Total time:   0.000101
 Self time:   0.000044

count  total (s)   self (s)
    2              0.000001   let sorted = []
    2              0.000001   let mark = {}
   10              0.000004   for target in a:plugins
    8   0.000076   0.000020     call s:tsort_impl(target, mark, sorted)
   10              0.000015   endfor
                            
    2              0.000001   return sorted

FUNCTION  <SNR>211_on_cursor_moved()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/plugin/airline.vim:101
Called 395 times
Total time:   0.003738
 Self time:   0.002867

count  total (s)   self (s)
  395              0.000881   if winnr() != s:active_winnr || !exists('w:airline_active')
                                call s:on_window_changed('CursorMoved')
  395              0.000073   endif
  395   0.002235   0.001364   call airline#update_tabline()

FUNCTION  SpaceVim#mapping#guide#theme#NeoSolarized#palette()
    Defined: ~/.SpaceVim/autoload/SpaceVim/mapping/guide/theme/NeoSolarized.vim:9
Called 3 times
Total time:   0.000104
 Self time:   0.000026

count  total (s)   self (s)
    3   0.000102   0.000025   return SpaceVim#mapping#guide#theme#solarized#palette()

FUNCTION  airline#parts#filetype()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/parts.vim:192
Called 1380 times
Total time:   0.014964
 Self time:   0.011225

count  total (s)   self (s)
 1380   0.014486   0.010748   return (airline#util#winwidth() < 90 && strlen(&filetype) > 3) ? matchstr(&filetype, '...'). (&encoding is? 'utf-8' ? "\u2026" : '>') : &filetype

FUNCTION  airline#extensions#hunks#get_hunks()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/hunks.vim:127
Called 1383 times
Total time:   0.150975
 Self time:   0.093016

count  total (s)   self (s)
 1383              0.001514   if !get(w:, 'airline_active', 0)
                                return ''
 1383              0.000257   endif
                              " Cache values, so that it isn't called too often
 1383   0.023665   0.018831   if exists("b:airline_hunks") && get(b:,  'airline_changenr', 0) == b:changedtick && airline#util#winwidth() == get(s:, 'airline_winwidth', 0) && get(b:, 'source_func', '') isnot# 's:get_hunks_signify' && get(b:, 'source_func', '') isnot# 's:get_hunks_gitgutter' && get(b:, 'source_func', '') isnot# 's:get_hunks_empty' && get(b:, 'source_func', '') isnot# 's:get_hunks_changes' && get(b:, 'source_func', '') isnot# 's:get_hunks_gitsigns' && get(b:, 'source_func', '') isnot# 's:get_hunks_coc'
                                return b:airline_hunks
 1383              0.000266   endif
 1383   0.040277   0.005118   let hunks = airline#extensions#hunks#get_raw_hunks()
 1383              0.000524   let string = ''
 1383   0.006069   0.004012   let winwidth = get(airline#parts#get('hunks'), 'minwidth', 100)
 1383              0.000880   if !empty(hunks)
                                " hunks should contain [added, changed, deleted]
 5532              0.003491     for i in [0, 1, 2]
 4149   0.028936   0.017913       if (s:non_zero_only == 0 && airline#util#winwidth() > winwidth) || hunks[i] > 0
 4149              0.008395         let string .= printf('%s%s ', s:hunk_symbols[i], hunks[i])
 4149              0.000865       endif
 5532              0.007766     endfor
 1383              0.000298   endif
 1383   0.008961   0.007354   if index(airline#extensions#get_loaded_extensions(), 'branch') == -1 && string[-1:] == ' '
                                " branch extension not loaded, skip trailing whitespace
                                let string = string[0:-2]
 1383              0.000255   endif
                            
 1383              0.001083   let b:airline_hunks = string
 1383              0.001093   let b:airline_changenr = b:changedtick
 1383   0.007191   0.003911   let s:airline_winwidth = airline#util#winwidth()
 1383              0.000523   return string

FUNCTION  <SNR>285_invoke_funcrefs()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline.vim:205
Called 8 times
Total time:   0.016253
 Self time:   0.000212

count  total (s)   self (s)
    8   0.000163   0.000031   let builder = airline#builder#new(a:context)
    8   0.004358   0.000059   let err = airline#util#exec_funcrefs(a:funcrefs + s:core_funcrefs, builder, a:context)
    8              0.000004   if err == 1
    8   0.011636   0.000026     let a:context.line = builder.build()
    8              0.000022     let s:contexts[a:context.winnr] = a:context
    8              0.000014     let option = get(g:, 'airline_statusline_ontop', 0) ? '&tabline' : '&statusline'
    8              0.000047     call setwinvar(a:context.winnr, option, '%!airline#statusline('.a:context.winnr.')')
    8              0.000002   endif

FUNCTION  <SNR>534_can_diffoff()
    Defined: ~/.cache/vimfiles/repos/github.com/tpope/vim-fugitive/autoload/fugitive.vim:6548
Called 18 times
Total time:   0.000060
 Self time:   0.000060

count  total (s)   self (s)
   18              0.000054   return getwinvar(bufwinnr(a:buf), '&diff') && !empty(getwinvar(bufwinnr(a:buf), 'fugitive_diff_restore'))

FUNCTION  coc#util#get_loaded_bufs()
    Defined: ~/.cache/vimfiles/repos/github.com/neoclide/coc.nvim_release/autoload/coc/util.vim:457
Called 14 times
Total time:   0.000332
 Self time:   0.000332

count  total (s)   self (s)
   14              0.000326   return map(getbufinfo({'bufloaded': 1}),'v:val["bufnr"]')

FUNCTION  290()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup/matchparen.vim:502
Called 1 time
Total time:   0.001509
 Self time:   0.000820

count  total (s)   self (s)
    1              0.000001   if g:matchup_transmute_enabled
    1   0.001508   0.000818     call matchup#transmute#reset()
    1              0.000000   endif

FUNCTION  <SNR>520_init_delim_regexes()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup/loader.vim:560
Called 4 times
Total time:   0.002127
 Self time:   0.001010

count  total (s)   self (s)
    4              0.000003   let l:re = {}
    4              0.000003   let l:re.delim_all = {}
    4              0.000002   let l:re.all = {}
                            
    4   0.001126   0.000024   let l:re.delim_tex = s:init_delim_regexes_generator('delim_tex')
    4              0.000007   let l:re.delim_tex._engine_info = { 'has_zs': {} }
                            
                              " use a flag for b:match_ignorecase
    4              0.000007   let l:ic = get(b:, 'match_ignorecase', 0) ? '\c' : '\C'
                            
                              " if a particular engine is specified, use that for the patterns
                              " (currently only applied to delim_re TODO)
    4              0.000013   let l:eng = string(get(b:, 'matchup_regexpengine', 0))
    4              0.000006   let l:eng = l:eng > 0 ? '\%#='.l:eng : ''
                            
   28              0.000018   for l:k in keys(s:sidedict)
   24   0.000689   0.000674     let l:re.delim_tex._engine_info.has_zs[l:k] = l:re.delim_tex[l:k] =~# g:matchup#re#zs
                            
   24              0.000022     if l:re.delim_tex[l:k] ==# '\%(\)'
    4              0.000003       let l:re.delim_tex[l:k] = ''
   20              0.000005     else
                                  " since these patterns are used in searchpos(),
                                  " be explicit about regex mode (set magic mode and ignorecase)
   20              0.000041       let l:re.delim_tex[l:k] = l:eng . '\m' . l:ic . l:re.delim_tex[l:k]
   24              0.000006     endif
                            
   24              0.000030     let l:re.delim_all[l:k] = l:re.delim_tex[l:k]
   24              0.000027     let l:re.all[l:k] = l:re.delim_all[l:k]
   28              0.000037   endfor
                            
    4              0.000005   let l:re.delim_all._engine_info = l:re.delim_tex._engine_info
    4              0.000004   let l:re.all._engine_info = l:re.delim_all._engine_info
                            
    4              0.000002   return l:re

FUNCTION  airline#extensions#fzf#apply()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/fzf.vim:28
Called 3 times
Total time:   0.000013
 Self time:   0.000013

count  total (s)   self (s)
    3              0.000002   if &filetype ==# 'fzf'
                                let spc = g:airline_symbols.space
                                call a:1.add_section('airline_a', spc.'FZF'.spc)
                                call a:1.add_section('airline_c', '')
                                return 1
    3              0.000001   endif

FUNCTION  <SNR>168_checkshebang()
    Defined: ~/.cache/vimfiles/repos/github.com/mityu/vim-applescript/ftdetect/applescript.vim:13
Called 2 times
Total time:   0.000003
 Self time:   0.000003

count  total (s)   self (s)
    2              0.000002     if !did_filetype() && getline(1) =~ '^#!.*osascript$'
                                    setfiletype applescript
    2              0.000000     endif

FUNCTION  <SNR>357_get_array()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/highlighter.vim:60
Called 6 times
Total time:   0.000018
 Self time:   0.000018

count  total (s)   self (s)
    6              0.000017     return [ a:guifg, a:guibg, a:ctermfg, a:ctermbg, empty(a:opts) ? '' : join(a:opts, ',') ]

FUNCTION  matchup#delim#fill_backrefs()
    Defined: ~/.cache/vimfiles/repos/github.com/andymass/vim-matchup/autoload/matchup/delim.vim:939
Called 111 times
Total time:   0.000375
 Self time:   0.000375

count  total (s)   self (s)
  111              0.000356   return substitute(a:re, g:matchup#re#backref, '\=s:get_backref(a:groups, submatch(1), a:warn)', 'g')
                                    " \ '\=get(a:groups, submatch(1), "")', 'g')

FUNCTION  <SNR>529_clear_hl()
    Defined: ~/.cache/vimfiles/repos/github.com/RRethy/vim-hexokinase/autoload/hexokinase/v2/scraper.vim:77
Called 2 times
Total time:   0.003056
 Self time:   0.001624

count  total (s)   self (s)
    6              0.000006     for F in g:Hexokinase_tearDownCallbacks
    4   0.003046   0.001614         call F(a:bufnr)
    6              0.000002     endfor

FUNCTION  delimitMate#Set()
    Defined: ~/.cache/vimfiles/repos/github.com/Raimondi/delimitMate/autoload/delimitMate.vim:258
Called 69 times
Total time:   0.000449
 Self time:   0.000190

count  total (s)   self (s)
   69   0.000440   0.000181   return call('s:set', a:000)

FUNCTION  dein#util#_add_after()
    Defined: ~/.SpaceVim/bundle/dein.vim/autoload/dein/util.vim:582
Called 1 time
Total time:   0.000014
 Self time:   0.000009

count  total (s)   self (s)
    1   0.000012   0.000007   let idx = index(a:rtps, dein#util#_substitute_path($VIMRUNTIME))
    1              0.000002   call insert(a:rtps, a:path, (idx <= 0 ? -1 : idx + 1))

FUNCTION  <SNR>361_build_sections()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/default.vim:51
Called 11 times
Total time:   0.002306
 Self time:   0.000338

count  total (s)   self (s)
   54              0.000028   for key in a:keys
   43              0.000069     if (key == 'warning' || key == 'error' || key == 'warning2') && !a:context.active
    4              0.000002       continue
   39              0.000008     endif
   39   0.002133   0.000165     call s:add_section(a:builder, a:context, key)
   50              0.000014   endfor

FUNCTION  airline#extensions#tabline#add_tab_label()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/extensions/tabline.vim:37
Called 2 times
Total time:   0.000013
 Self time:   0.000013

count  total (s)   self (s)
    2              0.000002   let show_tab_count = get(g:, 'airline#extensions#tabline#show_tab_count', 1)
    2              0.000001   if show_tab_count == 2
                                call a:dict.add_section_spaced('airline_tabmod', printf('%s %d/%d', "tab", tabpagenr(), tabpagenr('$')))
    2              0.000002   elseif show_tab_count == 1 && tabpagenr('$') > 1
                                call a:dict.add_section_spaced('airline_tabmod', printf('%s %d/%d', "tab", tabpagenr(), tabpagenr('$')))
    2              0.000000   endif

FUNCTION  airline#builder#new()
    Defined: ~/.cache/vimfiles/repos/github.com/vim-airline/vim-airline/autoload/airline/builder.vim:230
Called 10 times
Total time:   0.000154
 Self time:   0.000154

count  total (s)   self (s)
   10              0.000033   let builder = copy(s:prototype)
   10              0.000012   let builder._context = a:context
   10              0.000008   let builder._sections = []
                            
   10              0.000084   call extend(builder._context, { 'left_sep': g:airline_left_sep, 'left_alt_sep': g:airline_left_alt_sep, 'right_sep': g:airline_right_sep, 'right_alt_sep': g:airline_right_alt_sep, }, 'keep')
   10              0.000006   return builder

FUNCTIONS SORTED ON TOTAL TIME
count  total (s)   self (s)  function
 1380   0.439699   0.027632  airline#extensions#branch#get_head()
  392   0.436382   0.001727  288()
  393   0.435915   0.034998  289()
 1380   0.395379   0.015656  airline#extensions#branch#head()
  393   0.264234             <SNR>521_pumvisible()
 1380   0.243772   0.037259  <SNR>342_update_branch()
 1380   0.177377   0.022521  <SNR>342_update_git_branch()
 1383   0.150975   0.093016  airline#extensions#hunks#get_hunks()
 1380   0.147090   0.009348  <SNR>342_config_fugitive_branch()
 1380   0.137742   0.024983  FugitiveHead()
 1380   0.135883   0.126595  <SNR>342_update_untracked()
    1   0.135587   0.000031  startify#open_buffers()
    1   0.135557   0.013617  <SNR>365_open_buffer()
 1808   0.134139   0.128603  WebDevIconsGetFileTypeSymbol()
  400   0.089007   0.033599  coc#util#get_bufoptions()
  393   0.085766   0.003410  matchup#delim#get_current()
 1380   0.082486   0.042941  fugitive#Head()
  393   0.082355   0.007921  <SNR>533_get_delim_multi()
  428   0.082342   0.006660  airline#extensions#tabline#get_buffer_name()
  427   0.076123   0.011074  airline#extensions#tabline#get()

FUNCTIONS SORTED ON SELF TIME
count  total (s)   self (s)  function
  393              0.264234  <SNR>521_pumvisible()
 1808   0.134139   0.128603  WebDevIconsGetFileTypeSymbol()
 1380   0.135883   0.126595  <SNR>342_update_untracked()
 1383   0.150975   0.093016  airline#extensions#hunks#get_hunks()
 1384   0.074242   0.070705  airline#check_mode()
 1380              0.069755  airline#extensions#fugitiveline#bufname()
 2760   0.054364   0.053151  FugitiveGitDir()
  427              0.051372  <SNR>352_map_keys()
16612              0.046426  airline#util#winwidth()
 1380   0.082486   0.042941  fugitive#Head()
11040              0.042194  airline#util#append()
 5523   0.058691   0.041932  airline#util#shorten()
  393   0.074434   0.040918  <SNR>533_get_delim()
 1380   0.243772   0.037259  <SNR>342_update_branch()
  393   0.435915   0.034998  289()
 1267   0.037246   0.034596  <SNR>196_notify()
  400   0.089007   0.033599  coc#util#get_bufoptions()
  400              0.032690  coc#util#variables()
  773              0.029431  SpaceVim#plugins#scrollbar#show()
 1380   0.439699   0.027632  airline#extensions#branch#get_head()

