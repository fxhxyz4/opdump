%include "src/include/constants.inc"

section .text
global load_elf

extern fd
extern elf_header

load_elf:
    ; SYS_OPEN(filename, O_RDONLY, 0)
    mov rax, SYS_OPEN
    mov rsi, O_RDONLY
    xor rdx, rdx
    syscall

    mov [fd], rax
    ret

