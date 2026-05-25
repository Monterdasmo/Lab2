CROSS    = arm-none-eabi-
CC       = $(CROSS)gcc

CFLAGS   = -mcpu=cortex-m4 -mthumb -g -nostartfiles -ffreestanding
LDFLAGS  = -T lscript.ld -nostdlib

SRCS     = start.S lab1.S
OBJS     = $(SRCS:.S=.o)
TARGET   = firmware

all: $(TARGET).elf

$(TARGET).elf: $(OBJS) lscript.ld
	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $(OBJS)

%.o: %.S
	$(CC) $(CFLAGS) -c -o $@ $<

qemu: $(TARGET).elf
	qemu-system-arm -M netduinoplus2 -nographic -semihosting -s -S -kernel $(TARGET).elf

clean:
	rm -f *.o *.elf

.PHONY: all qemu clean
