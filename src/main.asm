; =============================================================================
;
;   ██████╗ ██████╗ ██████╗ ██╗   ██╗███╗   ███╗██████╗
;  ██╔═══██╗██╔══██╗██╔══██╗██║   ██║████╗ ████║██╔══██╗
;  ██║   ██║██████╔╝██║  ██║██║   ██║██╔████╔██║██████╔╝
;  ██║   ██║██╔═══╝ ██║  ██║██║   ██║██║╚██╔╝██║██╔═══╝
;  ╚██████╔╝██║     ██████╔╝╚██████╔╝██║ ╚═╝ ██║██║
;   ╚═════╝ ╚═╝     ╚═════╝  ╚═════╝ ╚═╝     ╚═╝╚═╝
;
;  a minimal x86-64 disassembler — written in pure NASM assembly
; -----------------------------------------------------------------------------
;  reads ELF64 binaries and decodes x86-64 instructions to
;  human-readable mnemonics. built from scratch without external
;  libraries — only linux syscalls.
; -----------------------------------------------------------------------------
;  author   : fxhxyz <fxhsec@proton.me> (fxhxyz.vercel.app)
;  github   : github.com/fxhxyz4/opdump
;  license  : MIT
;  linux    : Arch x86-64
; =============================================================================

section .rodata
   banner db \
        '                                                     ', 0x0a, \
        '                                                     ', 0x0a, \
        ' ██████╗ ██████╗ ██████╗ ██╗   ██╗███╗   ███╗██████╗ ', 0x0a, \
        '██╔═══██╗██╔══██╗██╔══██╗██║   ██║████╗ ████║██╔══██╗', 0x0a, \
        '██║   ██║██████╔╝██║  ██║██║   ██║██╔████╔██║██████╔╝', 0x0a, \
        '██║   ██║██╔═══╝ ██║  ██║██║   ██║██║╚██╔╝██║██╔═══╝ ', 0x0a, \
        '╚██████╔╝██║     ██████╔╝╚██████╔╝██║ ╚═╝ ██║██║     ', 0x0a, \
        ' ╚═════╝ ╚═╝     ╚═════╝  ╚═════╝ ╚═╝     ╚═╝╚═╝     ', 0x0a, \
        '                                                     ', 0x0a, \
        '                                                     ', 0x0a, 0x0a
    banner_len equ $ - banner

section .data
    ; info
    issue_msg        db 'Report a bug: https://github.com/fxhxyz4/opdump/issues/new', 0x0a
    issue_msg_len    equ $ - issue_msg

    usage_msg        db 'Usage: opdump <binary>', 0x0a
    usage_msg_len    equ $ - usage_msg

    ; errors
    err_file_msg     db 'Error: cannot open file', 0x0a
    err_file_len     equ $ - err_file_msg

    err_elf_msg      db 'Error: not a valid ELF64 binary', 0x0a
    err_elf_len      equ $ - err_elf_msg

    err_arch_msg     db 'Error: unsupported architecture (x86-64 only)', 0x0a
    err_arch_len     equ $ - err_arch_msg

    err_text_msg     db 'Error: .text section not found', 0x0a
    err_text_len     equ $ - err_text_msg

    err_read_msg     db 'Error: failed to read binary', 0x0a
    err_read_len     equ $ - err_read_msg

section .bss
    fd resd 1
    elf_header resb 64
    buf resb 4096

section .text
	global _start

_start:
    mov rax, 1
    mov rdi, 1
    mov rsi, banner
    mov rdx, banner_len
    syscall

    ; [rsp] = argc, [rsp+8] = argv[0], [rsp+16] = argv[1]
    mov rax, [rsp]
    cmp rax, 2
    jl .usage

    mov rdi, [rsp+16]
    jmp .exit

.usage:
    mov rax, 1
    mov rdi, 2           
    mov rsi, usage_msg
    mov rdx, usage_msg_len
    syscall
    jmp .exit

.exit:
    mov rax, 60        
    xor rdi, rdi
    syscall
