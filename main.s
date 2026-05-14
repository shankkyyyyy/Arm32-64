.section .data
    msg: .ascii "Enter Your Name: \n"
    len = . - msg

.section .bss
    .align 2
    name: .space 64

.global _start

.section .text
_start:
    mov r7,#4
    mov r0,#1
    ldr r1,=msg
    mov r2,#len
    swi 0

    mov r7,#3
    mov r0,#1
    ldr r1,=name
    mov r2,#64
    swi 0

    mov r7,#4
    mov r0,#1
    ldr r1, =name
    mov r2,#64
    swi 0

    mov r7,#1
    mov r0,#67
    swi 0
