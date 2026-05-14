.section .data
prompt: .ascii "Enter Filename: "
prompt_len = . - prompt

.section .text
.global _start
_start:
    ldr r1,=prompt
    mov r2,#prompt_len
    b print
    b end
print:
    mov r7,#4
    mov r0,#1
    svc 0
    b end

end:
    mov r7,#1
    mov r0,#10
    svc 0
