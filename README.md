# fern-two-vsplits

Deterministic split targeting for [fern.vim](https://github.com/lambdalisue/fern.vim).

This plugin is for users who keep a stable layout with a Fern drawer and up to
**two vertical editing panes**. It guarantees that open actions from Fern go to a
predictable pane:

- If only one non-Fern window exists, it creates a vertical split and opens on
  the requested side.
- If two or more non-Fern windows exist, it opens in the **left-most** or
  **right-most** non-Fern window.
- Fern, quickfix, and preview windows are ignored when selecting targets.

## Installation (vim-plug)

```vim
Plug 'lambdalisue/fern.vim'
Plug 'hbarcelos/fern-two-vsplits'
```

Then run:

```
:PlugInstall
```

## Default mappings

In a Fern buffer:

- `s` → open in right-most pane
- `S` → open in left-most pane

## Configuration

```vim
" Mapping keys (defaults shown)
let g:fern_two_vsplits_mapping_open_right = 's'
let g:fern_two_vsplits_mapping_open_left = 'S'

" Disable default mappings if you want to map manually
let g:fern_two_vsplits_disable_default_mappings = 1
```

If defaults are disabled, map the <Plug> mappings yourself:

```vim
autocmd FileType fern nnoremap <buffer> s <Plug>(fern-two-vsplits-open-right)
autocmd FileType fern nnoremap <buffer> S <Plug>(fern-two-vsplits-open-left)
```

## Behavior diagram (Fern drawer on the left)

```
Single edit window:
+-------------------------+
| Fern |        A         |
+-------------------------+
 s  -> creates right vsplit, opens in right window
 S  -> creates left vsplit, opens in left window

Two edit windows:
+------------------------------+
| Fern |    A    |     B       |
+------------------------------+
 s  -> opens in right-most (B)
 S  -> opens in left-most (A)

Quickfix or preview split present:
+------------------------------+
| Fern |    A    |     B       |
+------------------------------+
|         quickfix             |
+------------------------------+
 s  -> opens in right-most (B)
 S  -> opens in left-most (A)
```
