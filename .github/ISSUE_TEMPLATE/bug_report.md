---
name: Bug report
about: Something broke while analyzing a binary
title: '[BUG] '
labels: 'bug'
assignees: ''
---

## Description
#### _A clear and concise description of what the bug is_

## Command used
```bash
$ ./opdump ./path/to/binary
```

## Expected output

#### _paste expected output here_
```bash
$ 
```

## Actual output

#### _paste actual output here_
```bash
$
```

## Binary info
| Field | Value |
|-------|-------|
| File type | e.g. ELF64 |
| Stripped | yes / no |
| Compiled with | e.g. `gcc -O2`, `nasm + ld` |
| Architecture | x86-64 / x86-32 |

## Environment
| Field | Value |
|-------|-------|
| OS | e.g. Arch Linux 6.x |
| Kernel | e.g. 6.19.14-arch1-1 |
| NASM | e.g. 2.16.x |
| opdump | e.g. v0.1.0 |
| libc | e.g. glibc 2.39 |

## Reproducer
<!-- Minimal binary or source that triggers the bug -->
<!-- If possible attach the binary or paste the asm source -->

```nasm
; minimal example that triggers the bug
section .text
global _start
_start:
    ; ...
```

## Additional context
<!-- Anything else — screenshots, related issues, hex dump of the problematic bytes -->