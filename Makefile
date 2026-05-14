SRCS = src/main.asm src/elf/elf.asm
OBJS = $(SRCS:src/%.asm=build/%.o)

build/%.o: src/%.asm
	nasm -f elf64 $< -o $@

opdump: $(OBJS)
	ld -o $@ $^