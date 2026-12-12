function! Ai(mode) range
  let l:prompt = input('AI (' . a:mode . '): ', '')
  if empty(l:prompt) | return | endif
  let l:text = join(getline(a:firstline, a:lastline), "\n")
  let l:out = systemlist('ai ' . shellescape(l:prompt . ': '), l:text)
  if v:shell_error | echoerr 'ai failed' | return | endif

  if a:mode ==# 'ask'
    botright new
    setlocal buftype=nofile bufhidden=wipe noswapfile filetype=markdown
    call setline(1, l:out)
    nnoremap <buffer> q :q<CR>
  else
    if a:mode ==# 'replace'
      execute a:firstline . ',' . a:lastline . 'delete _'
    endif
    call append(a:firstline - 1, l:out)
  endif
endfunction

noremap <leader>i :call Ai('insert')<CR>
vnoremap <leader>r :call Ai('replace')<CR>
vnoremap <leader>q :call Ai('ask')<CR>
nnoremap <leader>q :%call Ai('ask')<CR>
