" Author: Keith Maxwell <keith.maxwell@gmail.com>
" Description: Format wax or Web Assembly Text format with wax
"
function! ale#fixers#wax#Fix(buffer) abort
    let l:filetype = getbufvar(a:buffer, '&filetype')

    return { 'command': 'wax format --input-format='.l:filetype }
endfunction
