ENTRY(_start)

/* https://wiki.osdev.org/Linker_Scripts */
SECTIONS
{
    . = 1M;

    .multiboot ALIGN(8) :
    {
        *(.multiboot)
    }

    .text ALIGN(CONSTANT(MAXPAGESIZE)) :
    {
        *(.text)
    }

    .rodata ALIGN(CONSTANT(MAXPAGESIZE)) :
    {
        *(.rodata)
    }

    .data ALIGN(CONSTANT(MAXPAGESIZE)) :
    {
        *(.data)
    }

    .bss ALIGN(CONSTANT(MAXPAGESIZE)) :
    {
        *(COMMON)
        *(.bss*)
    }
}