function! s:non_fern_winids() abort
  let l:ids = []
  let l:tabs = gettabinfo(tabpagenr())
  if empty(l:tabs)
    return l:ids
  endif
  for l:id in l:tabs[0].windows
    let l:bn = winbufnr(l:id)
    if getbufvar(l:bn, '&filetype') ==# 'fern'
      continue
    endif
    if getwinvar(l:id, '&buftype') ==# 'quickfix'
      continue
    endif
    if getwinvar(l:id, '&previewwindow')
      continue
    endif
    if getwinvar(l:id, '&modifiable')
      call add(l:ids, l:id)
    endif
  endfor
  return l:ids
endfunction

function! s:valid_winid(winid) abort
  return a:winid > 0 && win_id2win(a:winid) > 0
endfunction

function! s:select_target(side) abort
  let l:ids = s:non_fern_winids()
  if len(l:ids) == 0
    execute 'vsplit'
    return win_getid()
  endif
  if len(l:ids) == 1
    call win_gotoid(l:ids[0])
    if a:side ==# 'left'
      execute 'leftabove vsplit'
    else
      execute 'vsplit'
    endif
    return win_getid()
  endif
  let l:ranked = []
  for l:id in l:ids
    let l:pos = win_screenpos(l:id)
    call add(l:ranked, {'id': l:id, 'row': l:pos[0], 'col': l:pos[1]})
  endfor
  call sort(l:ranked, {a, b -> a.col == b.col ? a.row - b.row : a.col - b.col})
  return a:side ==# 'right' ? l:ranked[-1].id : l:ranked[0].id
endfunction

function! fern_two_vsplits#open_to(side) abort
  try
    let l:helper = fern#helper#new(bufnr('%'))
  catch
    return
  endtry
  let l:node = l:helper.sync.get_cursor_node()
  if type(l:node) != type({}) || !has_key(l:node, 'bufname') || l:node.bufname is# v:null
    return
  endif
  if exists('g:fern#STATUS_NONE') && get(l:node, 'status', g:fern#STATUS_NONE) != g:fern#STATUS_NONE
    execute "normal! \<Plug>(fern-action-enter)"
    return
  endif
  let l:path = get(l:node, '_path', '')
  if l:path ==# ''
    execute "normal! \<Plug>(fern-action-open)"
    return
  endif
  let l:target = s:select_target(a:side)
  if !s:valid_winid(l:target)
    return
  endif
  if exists('*win_execute')
    call win_execute(l:target, 'edit ' . fnameescape(l:path))
    call win_gotoid(l:target)
  else
    call win_gotoid(l:target)
    execute 'edit ' . fnameescape(l:path)
  endif
endfunction
