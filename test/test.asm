section .data
msg db "Hello Stef",0xA,0xA
len equ $ - msg

section .text
    global _start

_start:
    mov rax, 1      ; 
    mov rdi, 1
    mov rsi, msg    ; string pointer
    mov rdx, len    ; string length
    syscall
        
    mov rax, 60
    mov rdi, 1
    syscall
