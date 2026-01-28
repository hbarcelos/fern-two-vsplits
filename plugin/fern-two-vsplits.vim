if exists('g:loaded_fern_two_vsplits')
  finish
endif
let g:loaded_fern_two_vsplits = 1

let g:fern_two_vsplits_mapping_open_right = get(g:, 'fern_two_vsplits_mapping_open_right', 's')
let g:fern_two_vsplits_mapping_open_left = get(g:, 'fern_two_vsplits_mapping_open_left', 'S')
let g:fern_two_vsplits_disable_default_mappings = get(g:, 'fern_two_vsplits_disable_default_mappings', 0)

function! s:apply_mappings() abort
  nnoremap <silent> <buffer> <Plug>(fern-two-vsplits-open-right) :call fern_two_vsplits#open_to('right')<CR>
  nnoremap <silent> <buffer> <Plug>(fern-two-vsplits-open-left) :call fern_two_vsplits#open_to('left')<CR>
  if !g:fern_two_vsplits_disable_default_mappings
    execute printf("nnoremap <silent> <buffer> %s <Plug>(fern-two-vsplits-open-right)", g:fern_two_vsplits_mapping_open_right)
    execute printf("nnoremap <silent> <buffer> %s <Plug>(fern-two-vsplits-open-left)", g:fern_two_vsplits_mapping_open_left)
  endif
endfunction

augroup FernFixedSplits
  autocmd!
  autocmd FileType fern call s:apply_mappings()
augroup END
