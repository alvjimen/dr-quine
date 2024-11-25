section .data
    filename db "quine.asm", 0                     ; File name to output the quine
    format db "section .data%1$c    filename db %2$cquine.asm%2$c, 0                     ; File name to output the quine%1$c    format db %2$c%3$s%2$c, 0%1$csection .text%1$c    extern dprintf%1$c    global _start%1$c%1$c_start:%1$c    mov rax, 2%1$c    lea rdi, [filename]%1$c    mov rsi, 577%1$c    mov rdx, 420%1$c    syscall%1$c    test rax, rax%1$c    js _error_exit%1$c    mov rbx, rax%1$c    mov rdi, rbx%1$c    lea rsi, [format]%1$c    mov rdx, format%1$c    call dprintf%1$c    mov rax, 3%1$c    mov rdi, rbx%1$c    syscall%1$c    mov rax, 60%1$c    xor rdi, rdi%1$c    syscall%1$c_error_exit:%1$c    mov rax, 60%1$c    mov rdi, 1%1$c    syscall", 0
section .text
    extern dprintf
    global _start

_start:
    mov rax, 2
    lea rdi, [filename]
    mov rsi, 577
    mov rdx, 420
    syscall
    test rax, rax
    js _error_exit
    mov rbx, rax
    mov rdi, rbx
    lea rsi, [format]
    mov rdx, format
    call dprintf
    mov rax, 3
    mov rdi, rbx
    syscall
    mov rax, 60
    xor rdi, rdi
    syscall
_error_exit:
    mov rax, 60
    mov rdi, 1
    syscall