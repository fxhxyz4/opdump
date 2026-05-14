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
%include "src/elf/elf.asm"

section .rodata
    linebreak        equ 0x0a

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
    banner_len       equ $ - banner

    issue_msg        db 'Report a bug: https://github.com/fxhxyz4/opdump/issues/new', linebreak
    issue_msg_len    equ $ - issue_msg

    usage_msg        db 'Usage: opdump <binary>', 0x0a
    usage_len        equ $ - usage_msg

    rax_name         db "rax", 0
    rcx_name         db "rcx", 0
    rdx_name         db "rdx", 0
    rbx_name         db "rbx", 0
    rsp_name         db "rsp", 0
    rbp_name         db "rbp", 0
    rsi_name         db "rsi", 0
    rdi_name         db "rdi", 0

    reg_names:
        dq rax_name
        dq rcx_name
        dq rdx_name
        dq rbx_name
        dq rsp_name
        dq rbp_name
        dq rsi_name
        dq rdi_name

section .bss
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
    cmp rax, -1
    je prog_exit

    call elf_find_text
    cmp rax, -1
    je prog_exit
    jmp prog_exit

.no_args:
    mov rax, SYS_WRITE
    mov rdi, STDOUT
    mov rsi, usage_msg
    mov rdx, usage_len
    syscall
    jmp prog_exit

print_banner:
    mov rax, SYS_WRITE
    mov rdi, STDOUT
    mov rsi, banner
    mov rdx, banner_len
    syscall
    ret

prog_exit:
    mov rax, [fd]
    cmp rax, 0
    jle .skip_close
    mov rax, SYS_CLOSE
    mov edi, [fd]
    syscall
.skip_close:
    mov rax, SYS_EXIT
    xor rdi, rdi
    syscall