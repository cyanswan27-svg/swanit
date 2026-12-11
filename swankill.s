.intel_syntax noprefix
.global swankill
.section .text
swankill:
    mov rsi, 9
    mov rax, 62
    syscall
    ret
