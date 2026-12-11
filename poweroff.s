.intel_syntax noprefix
.global _start
.section .rodata
msg: .ascii "powering off\n"
.section .text
_start:
    mov rax, 1
    mov rdi, 1
    mov rdx, 13
    lea rsi, [rip + msg]
    syscall
    mov rax, 162
    syscall 
    mov rdi, 0xfee1dead
    mov rsi, 0x28121969
    mov rdx, 0x4321fedc
    mov rax, 169
    syscall
    mov rax, 60
    syscall
