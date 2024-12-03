%macro DEFINE_DATA 0
section .bss
    executable resb 30
    source resb 30
    execute resb 100

section .data
    source_format db "Sully_%d.s", 0
    executable_format db "Sully_%d", 0
    compiling_format db "nasm -w+all -DCHILD=1 -f elf64 %s -o %s.o", 0
    linking_format db "gcc -nostartfiles %s.o -o %s", 0
    execute_format db "./%s", 0
    SYS_EXIT equ 5
    format db "%%macro DEFINE_DATA 0%1$csection .bss%1$c    executable resb 30%1$c    source resb 30%1$c    execute resb 100%1$c%1$csection .data%1$c    source_format db %2$cSully_%%d.s%2$c, 0%1$c    executable_format db %2$cSully_%%d%2$c, 0%1$c    compiling_format db %2$cnasm -w+all -DCHILD=1 -f elf64 %%s -o %%s.o%2$c, 0%1$c    linking_format db %2$cgcc -nostartfiles %%s.o -o %%s%2$c, 0%1$c    execute_format db %2$c./%%s%2$c, 0%1$c    SYS_EXIT equ %4$d%1$c    format db %2$c%3$s%2$c, 0%1$csection .text%1$c    extern dprintf%1$c    extern sprintf%1$c    extern system%1$c    global _start%1$c%1$c%%endmacro%1$c%%macro SPRINTF4 4%1$c    lea rdi, [%%1]%1$c    lea rsi, [%%2]%1$c    lea rdx, [%%3]%1$c    lea rcx, [%%4]%1$c    call sprintf wrt ..plt%1$c%%endmacro%1$c%%macro SPRINTF 3%1$c    lea rdi, [%%1]%1$c    lea rsi, [%%2]%1$c    mov rdx, %%3%1$c    call sprintf wrt ..plt%1$c%%endmacro%1$c%%macro SYSTEM 1%1$c    lea rdi, [%1]%1$c    call system wrt ..plt%1$c%%endmacro%1$c%%macro WRITE_QUINE 0%1$c_start:%1$c    ;Get the executable and source%1$c    mov r12, SYS_EXIT%1$c%%ifdef CHILD%1$c    lea r12, [r12 - 1]%1$c%%endif%1$c    cmp r12, 0%1$c    jl _error_exit%1$c    SPRINTF executable, executable_format, r12%1$c    SPRINTF source, source_format, r12%1$c    ; Open the file%1$c    mov rax, 2%1$c    lea rdi, [source]%1$c    mov rsi, 577%1$c    mov rdx, 420%1$c    syscall%1$c    test rax, rax%1$c    js _error_exit%1$c    mov rbx, rax%1$c    mov rdi, rbx%1$c    lea rsi, [format]%1$c    mov rdx, 10%1$c    mov rcx, 34%1$c    lea r8, [format]%1$c    mov r9, r12%1$c    call dprintf wrt ..plt%1$c    ;Close Fd%1$c    mov rax, 3%1$c    mov rdi, rbx%1$c    syscall%1$c    SPRINTF4 execute, compiling_format, source, executable%1$c    SYSTEM execute%1$c    test rax, rax%1$c    jnz _error_exit; error on system%1$c    test r12, r12%1$c    SPRINTF4 execute, linking_format, executable, executable%1$c    SYSTEM execute%1$c    test rax, rax%1$c    jnz _error_exit; error on system%1$c    test r12, r12%1$c    jz _error_exit; zero don't execute the executable file%1$c    SPRINTF4 execute, execute_format, executable, executable%1$c    SYSTEM execute%1$c    test rax, rax%1$c    jnz _error_exit; error on system%1$c%%endmacro%1$c%1$c%%macro HANDLE_EXIT 0%1$cDEFINE_DATA%1$cWRITE_QUINE%1$c    mov rax, 60%1$c    xor rdi, rdi%1$c    syscall%1$c%1$c_error_exit:%1$c    mov rax, 60%1$c    mov rdi, 1%1$c    syscall%1$c%%endmacro%1$c%1$cHANDLE_EXIT%1$c%1$c", 0
section .text
    extern dprintf
    extern sprintf
    extern system
    global _start

%endmacro
%macro SPRINTF4 4
    lea rdi, [%1]
    lea rsi, [%2]
    lea rdx, [%3]
    lea rcx, [%4]
    call sprintf wrt ..plt
%endmacro
%macro SPRINTF 3
    lea rdi, [%1]
    lea rsi, [%2]
    mov rdx, %3
    call sprintf wrt ..plt
%endmacro
%macro SYSTEM 1
    lea rdi, [%1]
    call system wrt ..plt
%endmacro
%macro WRITE_QUINE 0
_start:
    ;Get the executable and source
    mov r12, SYS_EXIT
%ifdef CHILD
    lea r12, [r12 - 1]
%endif
    cmp r12, 0
    jl _error_exit
    SPRINTF executable, executable_format, r12
    SPRINTF source, source_format, r12
    ; Open the file
    mov rax, 2
    lea rdi, [source]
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
    mov r9, r12
    call dprintf wrt ..plt
    ;Close Fd
    mov rax, 3
    mov rdi, rbx
    syscall
    SPRINTF4 execute, compiling_format, source, executable
    SYSTEM execute
    test rax, rax
    jnz _error_exit; error on system
    test r12, r12
    SPRINTF4 execute, linking_format, executable, executable
    SYSTEM execute
    test rax, rax
    jnz _error_exit; error on system
    test r12, r12
    jz _error_exit; zero don't execute the executable file
    SPRINTF4 execute, execute_format, executable, executable
    SYSTEM execute
    test rax, rax
    jnz _error_exit; error on system
%endmacro

%macro HANDLE_EXIT 0
DEFINE_DATA
WRITE_QUINE
    mov rax, 60
    xor rdi, rdi
    syscall

_error_exit:
    mov rax, 60
    mov rdi, 1
    syscall
%endmacro

HANDLE_EXIT

