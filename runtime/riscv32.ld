/* Freestanding Kern programs: everything in one 16 MiB RAM at address 0, stack at the top. */
ENTRY(_start)
MEMORY { RAM (rwx) : ORIGIN = 0x0, LENGTH = 16M }
SECTIONS {
    .text : { *(.text.start) *(.text .text.*) } > RAM
    .rodata : { *(.rodata .rodata.* .srodata .srodata.*) } > RAM
    .data : { *(.data .data.* .sdata .sdata.*) } > RAM
    .bss : { _bss_start = .; *(.bss .bss.* .sbss .sbss.* COMMON) _bss_end = .; } > RAM
    . = ALIGN(16);
    _heap_start = .;
    _stack_top = 0x00FF0000;   /* arguments from the simulator above, see freestanding.c */
}
