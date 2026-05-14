; syscalls
SYS_READ    equ 0
SYS_WRITE   equ 1
SYS_OPEN    equ 2
SYS_CLOSE   equ 3
SYS_LSEEK   equ 8
SYS_EXIT    equ 60
SYS_KILL    equ 62

; file flags
O_RDONLY    equ 0

; lseek
SEEK_SET    equ 0
SEEK_CUR    equ 1
SEEK_END    equ 2

; standard file descriptors
STDIN       equ 0
STDOUT      equ 1
STDERR      equ 2

; ELF64
ELF_MAGIC       equ 0x464c457f
ELF_64BIT       equ 2
ELF_X86_64      equ 0x3e
ELF_HDR_SIZE    equ 64
ELF_E_MACHINE   equ 18