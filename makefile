# Makefile for RISC-V CPU simulation

HW_SRC = cpu.v cpu_tb.v imem.v
HW_OUT = cpu_tb

SW_SRC = program.s
SW_SRC_NOEXT = $(basename $(SW_SRC))

all: assemble cpu

assemble_bin: program/program.s
	cd program; \
	riscv64-unknown-elf-as -o $(SW_SRC_NOEXT).o $(SW_SRC); \
	riscv64-unknown-elf-ld -Ttext=0x0 -o $(SW_SRC_NOEXT).elf $(SW_SRC_NOEXT).o; \
	riscv64-unknown-elf-objcopy -O binary $(SW_SRC_NOEXT).elf $(SW_SRC_NOEXT).bin; \
	rm -f $(SW_SRC_NOEXT).o $(SW_SRC_NOEXT).elf; \
	cd ..

assemble: assemble_bin
	cd program; python3 -m bin_to_hex $(SW_SRC_NOEXT).bin

cpu: build run view

build:
	iverilog -o $(HW_OUT) $(HW_SRC)

run:
	vvp $(HW_OUT)

view:
	gtkwave cpu.vcd

clean:
	rm -f $(HW_OUT) cpu.vcd
