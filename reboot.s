.intel_syntax noprefix
.global _start
.section .rodata
msg: .ascii "rebooting\n"
.section .text
_start:
    mov rax, 1
    mov rdi, 1
    mov rdx, 10
    lea rsi, [rip + msg]
    syscall
    mov rax, 162
    syscall
    mov rdi, 0xfee1dead
    mov rsi, 0x28121969
    mov rdx, 0x01234567
    mov rax, 169
    syscall
    mov rax, 60
    syscall
