" Author: Keith Maxwell <keith.maxwell@gmail.com>
" Description: wax language server for Web Assembly Text (wat) files

function! ale_linters#wat#wax#GetProjectRoot(buffer) abort
    return fnamemodify(bufname(a:buffer), ':p:h')
endfunction

call ale#linter#Define('wat', {
\   'name': 'wax',
\   'executable': 'wax',
\   'lsp': 'stdio',
\   'command': '%e lsp --stdio',
\   'project_root': function('ale_linters#wat#wax#GetProjectRoot'),
\})
