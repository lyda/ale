scriptencoding utf-8
" Author: Kevin Lyda
" Description: Fix misspellings that have one obvious correction.

call ale#Set('misspellings_executable', 'misspellings')
call ale#Set('misspellings_options', '')

function! ale#fixers#misspellings#Fix(buffer) abort
    return {
    \   'command': ale#Escape(ale#Var(a:buffer, 'misspellings_executable'))
    \       . ale#Pad(ale#Var(a:buffer, 'misspellings_options'))
    \       . ' --fix --stdin-filename %s -',
    \}
endfunction
