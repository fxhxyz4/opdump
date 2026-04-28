---
name: Pull request
about: Submit a change to opdump
title: ''
labels: ''
assignees: ''
---

## Summary
<!-- What does this PR do? One sentence -->

## Changes
- 
- 

## Type
- [ ] bug fix
- [ ] new feature
- [ ] refactor
- [ ] docs

## Testing
<!-- How did you test this? What binary did you use? -->
```bash
$ nasm -f elf64 src/*.asm -o *.o && ld -o opdump *.o
$ ./opdump ./tests/simple
```

## Related issue
<!-- Closes #... -->

## Checklist
- [ ] builds without errors (`make`)
- [ ] tested on at least one ELF64 binary
- [ ] comments added to asm code
- [ ] README updated if needed
