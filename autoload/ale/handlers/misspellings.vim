scriptencoding utf-8
" Author: Kevin Lyda
" Description: Define a linter for misspellings, a spell checker for code.

function! ale#handlers#misspellings#GetCommand(buffer) abort
    return '%e'
    \   . ale#Pad(ale#Var(a:buffer, 'misspellings_options'))
    \   . ' --stdin-filename %s -'
endfunction

function! ale#handlers#misspellings#Handle(buffer, lines) abort
    " Look for lines like the following. Columns are in bytes.
    "
    " /home/user/cat.c:754:12: efficency -> "efficiency"
    let l:pattern = '\v^.*:(\d+):(\d+): (\S+) -\> (.+)$'
    let l:output = []

    for l:match in ale#util#GetMatches(a:lines, l:pattern)
        call add(l:output, {
        \   'lnum': l:match[1] + 0,
        \   'col': l:match[2] + 0,
        \   'end_col': l:match[2] + len(l:match[3]) - 1,
        \   'text': l:match[3] . ' -> ' . l:match[4],
        \   'type': 'W',
        \})
    endfor

    return l:output
endfunction

function! ale#handlers#misspellings#DefineLinter(filetype) abort
    call ale#Set('misspellings_executable', 'misspellings')
    call ale#Set('misspellings_options', '')

    call ale#linter#Define(a:filetype, {
    \   'name': 'misspellings',
    \   'executable': {b -> ale#Var(b, 'misspellings_executable')},
    \   'command': function('ale#handlers#misspellings#GetCommand'),
    \   'callback': 'ale#handlers#misspellings#Handle',
    \})
endfunction
