## ELF:
```bash
┌─────────────┐
│  ELF header │  ← file metadata   
├─────────────┤
│   .text     │  ← machine code                   
├─────────────┤
│   .rodata   │  ← strings, constants
├─────────────┤
│   .data     │  ← initialized vars                  
├─────────────┤
│   .bss      │  ← reserve size                     
└─────────────┘
```

## ELF64 header schema:
```bash
; ELF64 header layout:
; offset  size  field
; 0       4     e_ident magic (7f 45 4c 46)
; 4       1     e_ident class (2 = 64bit)
; 16      2     e_type
; 18      2     e_machine (3e = x86-64)
; 24      8     e_entry
; 32      8     e_phoff
; 40      8     e_shoff                              
; 48      4     e_flags
; 52      2     e_ehsize                               
; 56      2     e_phentsize
; 58      2     e_phnum
; 60      2     e_shentsize
; 62      2     e_shnum                     
; 63      2     e_shstrndx
```

## Basic instructions
mov -> copy
add -> rax + 5
sub -> rax - 1
cmp -> compare
jmp -> jump to ...
call 
ret -> back to ...

## Регистры
rax, rbx, rcx, rdx,
rsi, rdi,
rsp, rbp,
r8, r9, r10, r11, r12, r13, r14, r15

rax — аккумулятор
результат операций
return value функций
syscall номер
mov rax, 60   ; exit syscall
rbx — “сохраняемый” регистр
часто используется как база
должен сохраняться функциями
rcx — счётчик
циклы
shift операции
syscall arg 4
rdx — данные / 3-й аргумент
3-й аргумент функций
расширение операций
rsi — source index
2-й аргумент syscall
source pointer
mov rsi, buffer
rdi — destination index
1-й аргумент syscall
destination pointer
mov rdi, 1   ; stdout
rsp — stack pointer
указывает на вершину стека
нельзя просто так ломать
rbp — base pointer
“якорь” стека (функции)
используется для дебага

## Scripts
build obj:
```bash
$ rm -f build/main.o && rm -f build/elf.o && nasm -f elf64 ./src/main.asm -o ./build/main.o && nasm -f elf64 ./src/elf/elf.asm -o ./build/elf.o

ld main.o elf.o -o opdump
```