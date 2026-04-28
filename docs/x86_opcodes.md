## ELF:
```bash
┌─────────────┐
│ ELF header  │  ← file metadata   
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
