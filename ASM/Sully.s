%macro DEFINE_DATA 0
section .bss
    executable resb 30
    source resb 30
    execute resb 100

section .data
    source_format db "Sully_%d.s", 0
    executable_format db "Sully_%d", 0
    compiling_format db  "gcc -D CHILD %s -o %s", 0
    execute_format db "./%s", 0
    SYS_EXIT equ 5
    format db "%%macro DEFINE_DATA 0%1$csection .data%1$c    source db %2$cSully_%d.s%2$c, 0%1$c    executable_format db %2$cSully_%d%2$c, 0%1$c   SYS_EXIT equ 1%1$cformat db %2$c%3$s%2$c, 0%1$csection .text%1$c    extern dprintf%1$c    extern sprintf%1$c    global _start%1$c%%endmacro%1$c%%macro WRITE_QUINE 0%1$c_start:%1$c    ; Open the file%1$c    mov rax, 2%1$c    lea rdi, [source]%1$c    mov rsi, 577%1$c    mov rdx, 420%1$c    syscall%1$c    test rax, rax%1$c    js _error_exit%1$c    mov rbx, rax%1$c    mov rdi, rbx%1$c    lea rsi, [format]%1$c    mov rdx, 10%1$c    mov rcx, 34%1$c    lea r8, [format]%1$c    call dprintf wrt ..plt%1$c    mov rax, 3%1$c    mov rdi, rbx%1$c    syscall%1$c%%endmacro%1$c%1$c%%macro HANDLE_EXIT 0%1$c    mov rax, 60%1$c    xor rdi, rdi%1$c    syscall%1$c%1$c_error_exit:%1$c    mov rax, 60%1$c    mov rdi, 1%1$c    syscall%1$cDEFINE_DATA%1$cWRITE_QUINE%1$c%%endmacro%1$c%1$cHANDLE_EXIT%1$c%1$c", 0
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
    mov rdi, [%1]
    call system wrt ..plt
%endmacro
%macro WRITE_QUINE 0
_start:
    ;Get the executable and source
    SPRINTF executable, executable_format, SYS_EXIT
    SPRINTF source, source_format, SYS_EXIT
    ; Open the file
    mov rax, 2
    lea rdi, [source]
    mov rsi, 577
    mov rdx, 420
    syscall
    test rax, rax
    js _error_exit
    mov rbx, rax
    mov rdi, rbx            ;1
    lea rsi, [format]           ;2
    mov rdx, 10             ;3
    mov rcx, 34             ;4
    lea r8, [format]                ;4
    mov r9, SYS_EXIT                ;5
    call dprintf wrt ..plt              ;3
    ;Close Fd
    mov rax, 3
    mov rdi, rbx
    syscall
    mov rax, SYS_EXIT
    cmp rax, 0
    jl _error_exit
    SPRINTF4 execute, compiling_format, source, executable
    SYSTEM execute
    test rax, rax
    jnz _error_exit; error on system
    mov rax, SYS_EXIT
    test rax, rax
    jz _error_exit; zero don't execute the executable file
    SPRINTF execute, executable_format, SYS_EXIT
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

