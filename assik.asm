section .data
byte_value db 0x2A
word_value dw 0x1234
dword_value dd 0x12345678
qword_value dq 0x1122334455667788
first_number dq 125
second_number dq 8
signed_number dq -37
MULTIPLIER equ 3
section .bss
section .text
    global main

main:
movzx rax, byte [byte_value]
movzx rcx, word [word_value]
mov edx, dword [dword_value]
mov R8, qword [qword_value]
mov R9, qword [first_number]
mov R10, qword [second_number]
xor eax, eax
ret