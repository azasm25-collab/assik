section .data
    value_a dq 100
    value_b dq 250
    value_c dq 500
    byte_data db 0x3A
    word_data dw 0x1234
    numbers dq 10, 20, 30, 40, 50
section .bss
    indirect_result resq 1
    indexed_result resq 1
    second_element resq 1
    third_element  resq 1
    fifth_element  resq 1
section .text
global main
main:
    mov rbp, rsp; for correct debugging
    mov rax, [value_a]
    mov rbx, [value_b]
    mov rcx, [value_c]

    mov al, [byte_data]
    mov dx, [word_data]
    mov rax, 0x123456789ABCDEF0
    mov al, 0x55
    mov ax, 0x1122
    mov eax, 0xAABBCCDD
    mov rax, rbx
    mov rcx, 100
    mov rdx, 0x1234
immediate_done:
    mov rax, [numbers]
direct_done:
    lea rbx, [numbers]
    mov rax, [rbx]
    mov [indirect_result], rax
    mov rcx, 2
    mov rax, [rbx + rcx*8]
    mov [indexed_result], rax
    mov rax, [rbx + 8]
    mov [second_element], rax
    mov rax, [rbx + rcx*8]
    mov [third_element], rax
    mov rax, [rbx + rcx*8 + 16]
    mov [fifth_element], rax
addressing_done:
    mov rax, 25
    sub rax, 25
zf_done:
    mov ax, 3
    sub ax, 5
cf_sf_done:
    mov al, 127
    add al, 1

of_done:
    xor eax, eax
    ret