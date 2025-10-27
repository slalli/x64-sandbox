section .data
msg db "Hello Stefano",0xA,0xA
len equ $ - msg                 ; get offset = length

section .text
    global _start

_start:
    mov rax, 1      ; system call 1
    mov rdi, 1      ; device 1: OUT
    mov rsi, msg    ; string pointer
    mov rdx, len    ; string length
    syscall
        
    cmp rsi,rdi     
    jne ret_1   
    mov rax, 60     ; exit
    mov rdi, 0      ; code 0
    jmp exec
ret_1
    mov rdi,1
exec    
    syscall

    ; nasm -g -f elf64 test.asm -o test.o && ld test.o -o test

