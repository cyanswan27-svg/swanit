.intel_syntax noprefix
.global cygnet
.section .text
cygnet:
    mov r12, rdi    
    mov rax, 57
    syscall
    cmp rax, 0
    je background 
    mov rax, 60
    syscall
    jmp loop
background:
    mov rax, 112
    syscall
loop:     
    mov rax, 57
    syscall
    cmp rax, 0
    je child 
    mov rdi, -1
    mov rsi, 0
    mov rdx, 0
    mov r10, 0
    mov rax, 61
    syscall
    jmp loop

child:
    mov rdi, r12
    push 0
    push rdi
    mov rsi, rsp
    mov rdx, 0
    mov rax, 59
    syscall
