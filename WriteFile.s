.section .data
prompt: .ascii "Please Enter Your Filename: "
len_prompt= . - prompt
text: .ascii "Enter Your Text: "
text_len = . - text
umode=0644

.section .bss
    .align 3
input:
    .skip 32
filename:
    .skip 32
newline:
    .skip 32

.section .text
.global _start
_start:

    mov r7,#4
    mov r0,#1
    ldr r1,=prompt
    mov r2,#len_prompt
    svc 0

    mov r7,#3
    mov r0,#0
    ldr r1,=filename
    mov r2,#32
    svc 0

    ldr r5,=filename
    mov r8,#0
    b cut
here:
    mov r7,#4
    mov r0,#1
    ldr r1,=text
    mov r2,#text_len
    svc 0

    mov r7,#3
    mov r0,#0
    ldr r1,=input
    mov r2,#32
    svc 0

    mov r7,#5
    ldr r0,=filename
    mov r1,#1
    mov r2,#umode
    svc 0

    mov r7,#4
    ldr r1,=input
    mov r2,#32
    svc 0

    mov r7,#1
    svc 0

cut:
    ldrb r6, [r5, r8]
    cmp r6,#0x0a
    beq yes
    add r8,r8,#1
    b cut
yes:
    mov r6,#0x00
    strb r6,[r5, r8]
    b here
