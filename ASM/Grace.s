section .data
    filename db "Grace_kid.s", 0        ; File name (null-terminated)
    format db "section .data%1$c    filename db %2$cquine.asm%2$c, 0%1$c    format db %2$c%3$s%2$c, 0%1$csection .text%1$c    extern dprintf%1$c    global _start%1$c%1$c_start:%1$c    mov rax, 2%1$c    lea rdi, [filename]%1$c    mov rsi, 577%1$c    mov rdx, 420%1$c    syscall%1$c    test rax, rax%1$c    js _error_exit%1$c    mov rbx, rax%1$c    mov rdi, rbx%1$c    lea rsi, [format]%1$c    mov rdx, format%1$c    call dprintf%1$c    mov rax, 3%1$c    mov rdi, rbx%1$c    syscall%1$c    mov rax, 60%1$c    xor rdi, rdi%1$c    syscall%1$c_error_exit:%1$c    mov rax, 60%1$c    mov rdi, 1%1$c    syscall", 0

section .text
    global _start
    extern dprintf

_start:
    ; Open the file
    mov rax, 2                         ; syscall: open
    lea rdi, [filename]                ; filename pointer
    mov rsi, 577                       ; flags: O_WRONLY | O_CREAT | O_TRUNC
    mov rdx, 420                       ; mode: rw-r--r--
    syscall
    test rax, rax                      ; Check if rax < 0 (error)
    js _error_exit                     ; Exit if syscall failed
    mov rbx, rax                       ; Save file descriptor

    ; Write to the file
    mov rdi, rbx                       ; file descriptor
    lea rsi, [format]                 ; message pointer
    call dprintf wrt ..plt             ; call: dprintf
    test rax, rax                      ; Check if rax < 0 (error)
    js _error_exit                     ; Exit if syscall failed

    ; Close the file
    mov rax, 3                         ; syscall: close
    mov rdi, rbx                       ; file descriptor
    syscall

    ; Exit the program
    mov rax, 60                        ; syscall: exit
    xor rdi, rdi                       ; exit code 0
    syscall

_error_exit:
    ; Handle errors
    mov rax, 60                        ; syscall: exit
    mov rdi, 1                         ; exit code 1
    syscall
