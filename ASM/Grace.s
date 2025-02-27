%macro DEFINE_DATA 0
section .data
    filename db "Grace_kid.s", 0                  ; File name to output the quine
    dquotes_hex_value equ 0x22
    newline_hex_value equ 0x0a
    null_character_end_of_a_string_hex_value equ 0x0
    format db "%%macro DEFINE_DATA 0%nsection .data%n    filename db %dGrace_kid.s%d, 0                  ; File name to output the quine%n    dquotes_hex_value equ 0x22%n    newline_hex_value equ 0x0a%n    null_character_end_of_a_string_hex_value equ 0x0%n    format db %d%s%d, null_character_end_of_a_string_hex_value%n    newline_str: db newline_hex_value, null_character_end_of_a_string_hex_value%n    dquotes_str: db dquotes_hex_value, null_character_end_of_a_string_hex_value%n    exit_succesfully equ 0x00%n    exit_failure equ 0x01%n    sys_write equ 0x01%n    sys_close equ 0x03%n    sys_exit equ 0x3c%n    delimiter_character equ %d%%%d%n    delimiter_string equ %ds%d%n    delimiter_newline equ %dn%d%n    delimiter_double_quotes equ %dd%d%n    write_len_one_byte equ 0x01%n    advance_one_char_len equ 0x01%n    delimiter_flag equ 0x01%n    null_ptr equ 0x00%nsection .bss%n    output_fd: resb 4%nsection .text%n    global _start%n%%endmacro%n%%macro WRITE_QUINE 0%nwrite_char:%n    mov rax, sys_write%n    mov rdx, write_len_one_byte%n    syscall%n    ret%n%ndprintf:%n.save_registers:%n    push r12%n    push r13%n    push r14%n    push r15%n    push rbx%n%n.initialize_registers:%n    xor r12, r12%n    xor r13, r13%n    xor rbx, rbx%n    xor r15, r15%n    jmp .get_char%n%n.check:%n    cmp rax, write_len_one_byte%n    jne .failure%n%n%n.jmp_r13:%n    mov rax, r13%n    mov r13, null_ptr%n    jmp rax%n%n.write_double_quotes:%n    lea r15, dquotes_str%n    jmp .generic_write_string%n%n.write_newline:%n    lea r15, newline_str%n    jmp .generic_write_string%n%n.write_string:%n    lea r15, format%n%n.generic_write_string:%n.initialize_counter_for_loop_write_string:%n    xor r14, r14%n%n.loop_write_string:%n.set_string_for_write_in_write_string:%n    mov al, [r15 + r14]%n%n.check_null_byte_in_write_string:%n    test al, al%n    jz .toggle_flag%n%n.set_params_for_write_in_write_string:%n    mov rdi, [output_fd]%n    lea rsi, [r15 + r14]%n    call write_char%n%n.advance_r14_counter:%n    lea r14, [r14 + advance_one_char_len]%n    jmp .loop_write_string%n%n.done_write_string:%n    mov r15, null_ptr%n%n%n.delimiter_format:%n    cmp al, delimiter_string%n    je .write_string%n    cmp al, delimiter_newline%n    je .write_newline%n    cmp al, delimiter_double_quotes%n    je .write_double_quotes%n    mov r13, .call_write_char%n%n.toggle_flag:%n    xor rbx, delimiter_flag%n%n.check_jmpable_r13:%n    test r13, r13%n    jnz .jmp_r13%n%n.advance_index:%n    lea r12, [r12 + advance_one_char_len]%n%n.get_char:%n    xor rax, rax%n    mov al, [format + r12]%n    test al, al%n    jz .succesfully%n    test rbx, delimiter_flag%n    jnz .delimiter_format%n    cmp al, delimiter_character%n    je .toggle_flag%n%n.call_write_char:%n    mov rdi, [output_fd]%n    lea rsi, [format + r12]%n    call write_char%n    jmp .advance_index%n%n.failure:%n    mov rax, exit_failure%n    jmp .exit%n%n.succesfully:%n    mov rax, exit_succesfully%n%n.exit:%n.restore_registers:%n    pop rbx%n    pop r15%n    pop r14%n    pop r13%n    pop r12%n    ret%n%n_start:%n.open:%n    O_CREAT_OR_O_TRUNC equ 577%n    OPEN_PERMISSIONS equ 420%n    syscall_open equ 2%n    mov rax, syscall_open%n    lea rdi, [filename]%n    mov rsi, O_CREAT_OR_O_TRUNC%n    mov rdx, OPEN_PERMISSIONS%n    syscall%n.check_open_return:%n    cmp rax, 0%n    jl .failure%n.write_in_fd:%n    mov [output_fd], rax%n    call dprintf%n.close_fd:%n    mov rax, sys_close%n    mov rdi, [output_fd]%n    syscall%n.end_of_program:%n.succesfully:%n    xor rdi, rdi%n    jmp .exit%n.failure:%n    mov rdi, 1%n.exit:%n    mov rax, 60%n    syscall%n%%endmacro%n%n%%macro HANDLE_EXIT 1%n%%1%nWRITE_QUINE%n%%endmacro%n%nHANDLE_EXIT DEFINE_DATA%n%n", null_character_end_of_a_string_hex_value
    newline_str: db newline_hex_value, null_character_end_of_a_string_hex_value
    dquotes_str: db dquotes_hex_value, null_character_end_of_a_string_hex_value
    exit_succesfully equ 0x00
    exit_failure equ 0x01
    sys_write equ 0x01
    sys_close equ 0x03
    sys_exit equ 0x3c
    delimiter_character equ "%"
    delimiter_string equ "s"
    delimiter_newline equ "n"
    delimiter_double_quotes equ "d"
    write_len_one_byte equ 0x01
    advance_one_char_len equ 0x01
    delimiter_flag equ 0x01
    null_ptr equ 0x00
section .bss
    output_fd: resb 4
section .text
    global _start
%endmacro
%macro WRITE_QUINE 0
write_char:
    mov rax, sys_write
    mov rdx, write_len_one_byte
    syscall
    ret

dprintf:
.save_registers:
    push r12
    push r13
    push r14
    push r15
    push rbx

.initialize_registers:
    xor r12, r12
    xor r13, r13
    xor rbx, rbx
    xor r15, r15
    jmp .get_char

.check:
    cmp rax, write_len_one_byte
    jne .failure


.jmp_r13:
    mov rax, r13
    mov r13, null_ptr
    jmp rax

.write_double_quotes:
    lea r15, dquotes_str
    jmp .generic_write_string

.write_newline:
    lea r15, newline_str
    jmp .generic_write_string

.write_string:
    lea r15, format

.generic_write_string:
.initialize_counter_for_loop_write_string:
    xor r14, r14

.loop_write_string:
.set_string_for_write_in_write_string:
    mov al, [r15 + r14]

.check_null_byte_in_write_string:
    test al, al
    jz .toggle_flag

.set_params_for_write_in_write_string:
    mov rdi, [output_fd]
    lea rsi, [r15 + r14]
    call write_char

.advance_r14_counter:
    lea r14, [r14 + advance_one_char_len]
    jmp .loop_write_string

.done_write_string:
    mov r15, null_ptr


.delimiter_format:
    cmp al, delimiter_string
    je .write_string
    cmp al, delimiter_newline
    je .write_newline
    cmp al, delimiter_double_quotes
    je .write_double_quotes
    mov r13, .call_write_char

.toggle_flag:
    xor rbx, delimiter_flag

.check_jmpable_r13:
    test r13, r13
    jnz .jmp_r13

.advance_index:
    lea r12, [r12 + advance_one_char_len]

.get_char:
    xor rax, rax
    mov al, [format + r12]
    test al, al
    jz .succesfully
    test rbx, delimiter_flag
    jnz .delimiter_format
    cmp al, delimiter_character
    je .toggle_flag

.call_write_char:
    mov rdi, [output_fd]
    lea rsi, [format + r12]
    call write_char
    jmp .advance_index

.failure:
    mov rax, exit_failure
    jmp .exit

.succesfully:
    mov rax, exit_succesfully

.exit:
.restore_registers:
    pop rbx
    pop r15
    pop r14
    pop r13
    pop r12
    ret

_start:
.open:
    O_CREAT_OR_O_TRUNC equ 577
    OPEN_PERMISSIONS equ 420
    syscall_open equ 2
    mov rax, syscall_open
    lea rdi, [filename]
    mov rsi, O_CREAT_OR_O_TRUNC
    mov rdx, OPEN_PERMISSIONS
    syscall
.check_open_return:
    cmp rax, 0
    jl .failure
.write_in_fd:
    mov [output_fd], rax
    call dprintf
.close_fd:
    mov rax, sys_close
    mov rdi, [output_fd]
    syscall
.end_of_program:
.succesfully:
    xor rdi, rdi
    jmp .exit
.failure:
    mov rdi, 1
.exit:
    mov rax, 60
    syscall
%endmacro

%macro HANDLE_EXIT 1
%1
WRITE_QUINE
%endmacro

HANDLE_EXIT DEFINE_DATA

