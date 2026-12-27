/*
* This file is the first code that gets executed when control is passed to the kernel.
*/
.SECTION .bss
    .ALIGN 16
stack_bottom:
    .SKIP 16384 # 16 KB
stack_top:

.SECTION .text
.GLOBAL _start
.EXTERN kernel_main
_start:
    # Set up the stack.
    mov $stack_top, %esp

    # Push multiboot information pointer to the stack
    push %ebx

    # ASM is scary... let's get out of here!!
    call kernel_main
    ret