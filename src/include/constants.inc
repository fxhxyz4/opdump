; syscall
SYS_READ equ 0
SYS_WRITE equ 1
SYS_OPEN equ 2
SYS_CLOSE equ 3
SYS_EXIT equ 60
SYS_KILL equ 62

; file flags 
O_RDONLY equ 0 

; fd 
STDIN equ 0
STDOUT equ 1 
STDERR equ 2 

; ELF 
ELF_MAGIC equ 0x464c457f 
ELF_64BIT equ 2 
ELF_X86_64 equ 0x3e
