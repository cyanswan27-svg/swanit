.intel_syntax noprefix
.global _start
.section .rodata
msg: .ascii "booting \n"
run: .asciz "tmpfs"
run_d: .asciz "/run"
shm: .asciz "/dev/shm"
process: .asciz "/dev/tty1"
getty: .asciz "/sbin/agetty"
first: .asciz "--noclear"
second: .asciz "tty1"
third: .asciz "linux"
sh_path: .asciz "/bin/bash"
devpts: .asciz "devpts"
devpts_d: .asciz "/dev/pts"
root_s: .asciz "/dev/nvme0n1p2"
root_d: .asciz "/"
root_t: .asciz "ext4"
proc_s: .asciz "proc"
proc_d: .asciz "/proc"
dev_s: .asciz "devtmpfs"
dev_d: .asciz "/dev"
sys_s: .asciz "sysfs"
sys_d: .asciz "/sys"
home_s: .asciz "/dev/nvme0n1p4"
home_d: .asciz "/home"
home_t: .asciz "ext4"
boot_s: .asciz "/dev/nvme0n1p1"
boot_d: .asciz "/boot"
boot_t: .asciz "vfat"
.section .text
_start:
    mov rax, 1
    mov rdi, 1
    mov rdx, 9
    lea rsi, [rip + msg]
    syscall
mount:
    lea rdi, [rip + dev_s]
    lea rsi, [rip + dev_d]
    lea rdx, [rip + dev_s]
    mov r10, 0
    mov r8, 0
    mov rax, 165
    syscall
    lea rdi, [rip + proc_s]
    lea rsi, [rip + proc_d]
    lea rdx, [rip + proc_s]
    mov r10, 0
    mov r8, 0
    mov rax, 165
    syscall
    lea rdi, [rip + sys_s]
    lea rsi, [rip + sys_d]
    lea rdx, [rip + sys_s]
    mov r10, 0
    mov r8, 0
    mov rax, 165
    syscall
    lea rdi, [rip + devpts_d]
    mov rsi, 493
    mov rax, 83
    syscall
    lea rdi, [rip + devpts]
    lea rsi, [rip + devpts_d]
    lea rdx, [rip + devpts]
    mov r10, 0
    mov r8 , 0
    mov rax, 165
    syscall
    lea rdi, [rip + run]
    lea rsi, [rip + run_d]
    lea rdx, [rip + run]
    mov r10, 0
    mov r8, 0
    mov rax, 165
    syscall
    lea rdi, [rip + shm]
    mov rsi, 1023
    mov rax, 83
    syscall
    lea rdi, [rip + run]
    lea rsi, [rip + shm]
    lea rdx, [rip + run]
    mov r10, 0
    mov r8, 0
    mov rax, 165
    syscall
    lea rdi, [rip + root_s]
    lea rsi, [rip + root_d]
    lea rdx, [rip + root_t]
    mov r10, 32 
    mov r8, 0
    mov rax, 165
    syscall
    lea rdi, [rip + boot_s]
    lea rsi, [rip + boot_d]
    lea rdx, [rip + boot_t]
    mov r10, 0
    mov r8, 0
    mov rax, 165 
    syscall
    lea rdi, [rip + home_s]
    lea rsi, [rip + home_d]
    lea rdx, [rip + home_t]
    mov r10, 0
    mov r8, 0
    mov rax, 165
    syscall
    mov rax, 0
    mov rdx, 0
    mov rdi, -1 
    mov rsi, 0
    mov rdx, 0
    mov r10, 0
    
respawn:
    mov rax, 57
    syscall
    cmp rax, 0
    je child
    mov r13, rax
wait:
    mov rdi, -1
    mov rsi, 0
    mov rdx, 0
    mov r10, 0
    mov rax, 61
    syscall
    cmp rax, r13
    jne wait
    jmp respawn
child:
    mov rax, 112
    syscall
    lea rdi, [rip + process]
    mov rsi, 2
    mov rdx, 0
    mov rax, 2 
    syscall
    mov r8, rax
    mov rdi, r8
    mov rsi, 0x540E
    mov rdx, 1
    mov rax, 16
    syscall
    mov rdi, r8
    mov rsi, 0
    mov rax, 33
    syscall
    mov rdi, r8
    mov rsi, 1
    mov rax, 33
    syscall
    mov rdi, r8
    mov rsi, 2
    mov rax, 33
    syscall
    mov rdi, r8
    mov rax, 3
    syscall
    lea rdi, [rip + getty]
    lea r10, [rip + first]
    lea r11, [rip + second]
    lea r12, [rip + third]
    push 0
    push r12
    push r11
    push r10
    push rdi
    mov rsi, rsp
    mov rdx, 0
    mov rax, 59
    syscall
    lea rdi, [rip + sh_path]
    push 0
    push rdi
    mov rsi, rsp
    mov rdx, 0
    mov rax, 59
    syscall
    mov rax, 60
    syscall
