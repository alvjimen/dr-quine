section .data
    filename db "quine.asm", 0                     ; File name to output the quine
    format db "section .data%1$c    filename db %2$cquine.asm%2$c, 0                     ; File name to output the quine%1$c    format db %2$c%3$s%2$c, 0%1$csection .text%1$c    extern dprintf%1$c    global _start%1$c%1$c_start:%1$c    mov rax, 2%1$c    lea rdi, [filename]%1$c    mov rsi, 577%1$c    mov rdx, 420%1$c    syscall%1$c    test rax, rax%1$c    js _error_exit%1$c    mov rbx, rax%1$c    mov rdi, rbx%1$c    lea rsi, [format]%1$c    mov rdx, format%1$c    call dprintf%1$c    mov rax, 3%1$c    mov rdi, rbx%1$c    syscall%1$c    mov rax, 60%1$c    xor rdi, rdi%1$c    syscall%1$c_error_exit:%1$c    mov rax, 60%1$c    mov rdi, 1%1$c    syscall", 0
section .text
    extern dprintf
    global _start

_start:
    ; Open the file
    mov rax, 2                                     ; syscall: open
    lea rdi, [filename]                            ; filename pointer
    mov rsi, 577                                   ; flags: O_WRONLY | O_CREAT | O_TRUNC
    mov rdx, 420                                   ; mode: 0644 (rw-r--r--)
    syscall
    test rax, rax                                  ; Check if rax < 0 (error)
    js _error_exit                                 ; Exit if syscall failed
    mov rbx, rax                                   ; Save file descriptor

    ; Prepare arguments for dprintf
    mov rdi, rbx                                   ; First argument: file descriptor
    lea rsi, [format]                              ; Second argument: format string
    mov rdx, 10                             ; Third argument: '\n'
    mov rcx, 34                               ; Fourth argument: '\"'
    lea r8, [format]                               ; Fifth argument: format string itself

    ; Align the stack to 16 bytes (required for calling functions like dprintf)
    ;sub rsp, 8                                     ; Align stack to 16 bytes
    call dprintf wrt ..plt                         ; Call dprintf
    ;add rsp, 8                                     ; Restore stack alignment

    ; Close the file
    mov rax, 3                                     ; syscall: close
    mov rdi, rbx                                   ; file descriptor
    syscall

    ; Exit the program
    mov rax, 60                                    ; syscall: exit
    xor rdi, rdi                                   ; exit code 0
    syscall

_error_exit:
    ; Handle errors
    mov rax, 60                                    ; syscall: exit
    mov rdi, 1                                     ; exit code 1
    syscall

