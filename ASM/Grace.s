%macro DEFINE_DATA 0
section .data
    filename db "Grace_kid.s", 0                  ; File name to output the quine
    format db "%%macro DEFINE_DATA 0%1$csection .data%1$c    filename db %2$cGrace_kid.s%2$c, 0                  ; File name to output the quine%1$c    format db %2$c%3$s%2$c, 0%1$csection .text%1$c    extern dprintf%1$c    global _start%1$c%%endmacro%1$c%%macro WRITE_QUINE 0%1$c_start:%1$c    ; Open the file%1$c    mov rax, 2%1$c    lea rdi, [filename]%1$c    mov rsi, 577%1$c    mov rdx, 420%1$c    syscall%1$c    test rax, rax%1$c    js _error_exit%1$c    mov rbx, rax%1$c    mov rdi, rbx%1$c    lea rsi, [format]%1$c    mov rdx, 10%1$c    mov rcx, 34%1$c    lea r8, [format]%1$c    call dprintf wrt ..plt%1$c    mov rax, 3%1$c    mov rdi, rbx%1$c    syscall%1$c%%endmacro%1$c%1$c%%macro HANDLE_EXIT 0%1$c    mov rax, 60%1$c    xor rdi, rdi%1$c    syscall%1$c%1$c_error_exit:%1$c    mov rax, 60%1$c    mov rdi, 1%1$c    syscall%1$cDEFINE_DATA%1$cWRITE_QUINE%1$c%%endmacro%1$c%1$cHANDLE_EXIT%1$c%1$c", 0
section .text
    extern dprintf
    global _start
%endmacro
%macro WRITE_QUINE 0
_start:
    ; Open the file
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
    mov rdx, 10
    mov rcx, 34
    lea r8, [format]
    call dprintf wrt ..plt
    mov rax, 3
    mov rdi, rbx
    syscall
%endmacro

%macro HANDLE_EXIT 0
    mov rax, 60
    xor rdi, rdi
    syscall

_error_exit:
    mov rax, 60
    mov rdi, 1
    syscall
DEFINE_DATA
WRITE_QUINE
%endmacro

HANDLE_EXIT

