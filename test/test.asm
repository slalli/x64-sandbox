section .data
msg db "Hello Stef",0xA,0xA
len equ $ - msg                 ; get offset = length

section .text
    global _start

_start:
    mov rax, 1      ; system call 1
    mov rdi, 1      ; device 1: OUT
    mov rsi, msg    ; string pointer
    mov rdx, len    ; string length
    syscall
        
    mov rax, 60     ; exit
    mov rdi, 1      ; code 0
    syscall
