section .data

msg db "This is a very long string which is used to test the CRC-32-Castagnoli function.",0x0

section .text
    global _start

_start:
    mov rsi, 0          ; offset
    or eax, -1          ; initial value
    ;mov eax, 0          ; initial value
loop:
    mov cl, [msg + rsi] ; char in cl
    cmp cl,0
    jz print_out        ; exit if done
    crc32 eax, cl       ; compute CRC32
    inc rsi
    jmp loop

print_out:
    nop
    not eax


exit:    
    mov rdi, 0          ; code 0
    mov rax, 60         ; exit
    syscall


