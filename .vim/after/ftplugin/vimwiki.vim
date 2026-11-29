command -buffer TaskTemplate TemplateInit task
command -buffer TaskQueueTemplate TemplateInit task_queue

nnoremap <buffer> <leader>sb :call <SID>toggle_element()

function s:toggle_element()
    let x = getline(".")
    if s:selected(x)
        let y = s:deselect_element(x)
    else
        let y = s:select_element(x)
    endif
    call setline(".", y)
endfunction

function s:selected(x)
    " есть ли какой-то текст между парой **
    return substitute(a:x, "\\*\\*.*\\*\\*", "q", "") != a:x
endfunction

function s:select_element(x)
    " окружить ** текст элемента списка
    " вариант с обязательными квадратными скобками
    " return substitute(a:x, "\\(* \\[.\\] \\)\\(.*\\)", "\\1**\\2**", "")
    " квадратные скобки опциональные
    return substitute(a:x, "\\(*\\( \\[.\\]\\)\\? \\)\\(.*\\)", "\\1**\\3**", "")
endfunction

function s:deselect_element(x)
    " убрать пару **
    return substitute(a:x, "\\*\\*\\(.*\\)\\*\\*", "\\1", "")
endfunction
