%include "src/include/constants.inc"
%include "src/include/macros.inc"

global load_elf
global elf_find_text

section .rodata
    linebreak        equ 0x0a

    err_file_msg     db 'Error: cannot open file', linebreak
    err_file_len     equ $ - err_file_msg

    err_elf_msg      db 'Error: not a valid ELF64 binary', linebreak
    err_elf_len      equ $ - err_elf_msg

    err_arch_msg     db 'Error: unsupported architecture (x86-64 only)', linebreak
    err_arch_len     equ $ - err_arch_msg

    err_text_msg     db 'Error: .text section not found', linebreak
    err_text_len     equ $ - err_text_msg

    err_read_msg     db 'Error: failed to read binary', linebreak
    err_read_len     equ $ - err_read_msg

section .bss
    fd          resq 1
    buf         resb 65536
    elf_header  resb 64
    shoff       resq 1
    shnum       resq 1
    shstrndx    resq 1
    text_offset resq 1
    text_size   resq 1
    strtab_off  resq 1

section .text
load_elf:
    mov rax, SYS_OPEN
    mov rsi, O_RDONLY
    xor rdx, rdx
    syscall

    cmp rax, 0
    js .no_file

    mov [fd], rax
    mov rdi, rax
    mov rax, SYS_READ
    mov rsi, elf_header
    mov rdx, ELF_HDR_SIZE
    syscall

    cmp rax, ELF_HDR_SIZE
    jne .read_err

    ; check ELF magic
    mov eax, dword [elf_header]
    cmp eax, ELF_MAGIC
    jne .bad_elf

    ; e_machine offset = 18 (0x12)
    movzx eax, word [elf_header + ELF_E_MACHINE]
    cmp ax, ELF_X86_64
    jne .bad_arch
    ret

.no_file:
    print err_file_msg, err_file_len
    exit_err

.read_err:
    print err_read_msg, err_read_len
    exit_err

.bad_elf:
    print err_elf_msg, err_elf_len
    exit_err

.bad_arch:
    print err_arch_msg, err_arch_len
    exit_err

elf_find_text:
    mov rax, [elf_header + 40]
    mov [shoff], rax

    movzx rax, word [elf_header + 60]
    mov [shnum], rax

    movzx rax, word [elf_header + 62]
    mov [shstrndx], rax

    mov rax, SYS_LSEEK
    mov edi, [fd]
    mov rsi, [shoff]
    mov rdx, SEEK_SET
    syscall

    mov rax, [shnum]
    imul rax, 64
    mov [shnum], rax

    mov rax, SYS_READ
    mov edi, [fd]
    mov rsi, buf
    mov rdx, [shnum]
    syscall

    cmp rax, 0
    jle .err_read 

    ; cycle

    xor rax, rax
    ret

.err_read:
    print err_text_msg, err_text_len
    exit_err
