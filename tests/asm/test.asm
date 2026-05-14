section .text
global _start

_start:
    ; простий вихід
    mov eax, 1
    mov ebx, 0
    int 0x80
