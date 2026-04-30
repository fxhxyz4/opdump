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

%include "src/include/constants.inc"
%include "src/elf.asm"

section .rodata
    linebreak equ 0x0a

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

    ; info
    issue_msg        db 'Report a bug: https://github.com/fxhxyz4/opdump/issues/new', linebreak
    issue_msg_len    equ $ - issue_msg

    ; errors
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

    reg_names:
        dq rax_name
        dq rcx_name
        dq rdx_name
        dq rbx_name
        dq rsp_name
        dq rbp_name
        dq rsi_name
        dq rdi_name

    rax_name db "rax", 0
    rcx_name db "rcx", 0
    rdx_name db "rdx", 0
    rbx_name db "rbx", 0
    rsp_name db "rsp", 0
    rbp_name db "rbp", 0
    rsi_name db "rsi", 0
    rdi_name db "rdi", 0

section .bss
    buf resb 4096
    fd resq 1

    cur_offset resq 1
    inc_decode_count resq 1

section .text
	global _start

_start:
    call print_banner

    mov rax, [rsp]
    cmp rax, 2
    jl .no_args
    mov rdi, [rsp+16]
    
    call load_elf
    jmp exit

.no_args:
    mov rax, SYS_WRITE
    mov rdi, 1
    mov rsi, err_file_msg
    mov rdx, err_file_len
    syscall
    jmp exit

print_banner:
    mov rax, SYS_WRITE
    mov rdi, STDOUT
    mov rsi, banner
    mov rdx, banner_len
    syscall
    ret

exit:
    mov rax, SYS_EXIT
    xor rdi, rdi
    syscall