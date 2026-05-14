%macro print 2
    mov rax, SYS_WRITE
    mov rdi, STDOUT
    mov rsi, %1
    mov rdx, %2
    syscall
%endmacro

%macro exit_err 0
    mov rax, SYS_CLOSE
    mov edi, [fd]
    syscall
    mov rax, -1
    ret
%endmacro