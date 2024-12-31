; Outside of the program comment
section .data
    dquotes_hex_value equ 0x22
    newline_hex_value equ 0x0a
    null_character_end_of_a_string_hex_value equ 0x0
    format: db "; Outside of the program comment%nsection .data%n    dquotes_hex_value equ 0x22%n    newline_hex_value equ 0x0a%n    null_character_end_of_a_string_hex_value equ 0x0%n    format: db %d%s%d, null_character_end_of_a_string_hex_value%n    newline_str: db newline_hex_value, null_character_end_of_a_string_hex_value%n    dquotes_str: db dquotes_hex_value, null_character_end_of_a_string_hex_value%n    exit_succesfully equ 0x00%n    exit_failure equ 0x01%n    sys_write equ 0x01%n    sys_exit equ 0x3c%n    standartoutput_fd equ 0x01%n    delimiter_character equ %d%%%d%n    delimiter_string equ %ds%d%n    delimiter_newline equ %dn%d%n    delimiter_double_quotes equ %dd%d%n    write_len_one_byte equ 0x01%n    advance_one_char_len equ 0x01%n    delimiter_flag equ 0x01%n    null_ptr equ 0x00%n%nsection .text%n    global _start%n%nwrite_char:%n    mov rax, sys_write%n    mov rdx, write_len_one_byte%n    syscall%n    ret%n%n_start:%n.printf:%n.initialize_registers:%n    xor r12, r12%n    xor r13, r13%n    xor rbx, rbx%n    xor r15, r15%n    jmp .get_char%n%n.check:%n    cmp rax, write_len_one_byte%n    jne .failure%n%n%n.call_r13:%n    mov rax, r13%n    mov r13, null_ptr%n    call rax%n%n.write_double_quotes:%n    lea r15, dquotes_str%n    call .generic_write_string%n%n.write_newline:%n    lea r15, newline_str%n    call .generic_write_string%n%n.write_string:%n    lea r15, format%n%n.generic_write_string:%n.initialize_counter_for_loop_write_string:%n    xor r14, r14%n%n.loop_write_string:%n.set_string_for_write_in_write_string:%n    mov al, [r15 + r14]%n%n.check_null_byte_in_write_string:%n    test al, al%n    jz .toggle_flag%n%n.set_params_for_write_in_write_string:%n    mov rdi, standartoutput_fd%n    lea rsi, [r15 + r14]%n    call write_char%n%n.advance_r14_counter:%n    lea r14, [r14 + advance_one_char_len]%n    jmp .loop_write_string%n%n.done_write_string:%n    mov r15, null_ptr%n%n%n.delimiter_format:%n    cmp al, delimiter_string%n    je .write_string%n    cmp al, delimiter_newline%n    je .write_newline%n    cmp al, delimiter_double_quotes%n    je .write_double_quotes%n    mov r13, .call_write_char%n%n.toggle_flag:%n    xor rbx, delimiter_flag%n%n.check_callable_r13:%n    test r13, r13%n    jnz .call_r13%n%n.advance_index:%n    lea r12, [r12 + advance_one_char_len]%n%n.get_char:%n    xor rax, rax%n    mov al, [format + r12]%n    test al, al%n    jz .succesfully%n    test rbx, delimiter_flag%n    jnz .delimiter_format%n    cmp al, delimiter_character%n    je .toggle_flag%n%n.call_write_char:%n    mov rdi, standartoutput_fd%n    lea rsi, [format + r12]           ; Address of the string%n    call write_char%n    jmp .advance_index%n%n.failure:%n    mov rdi, exit_failure%n    jmp .exit%n%n.succesfully:%n    mov rdi, exit_succesfully%n%n.exit:%n    mov rax, sys_exit%n    syscall%n%nsection .note.GNU-stack%n", null_character_end_of_a_string_hex_value
    newline_str: db newline_hex_value, null_character_end_of_a_string_hex_value
    dquotes_str: db dquotes_hex_value, null_character_end_of_a_string_hex_value
    exit_succesfully equ 0x00
    exit_failure equ 0x01
    sys_write equ 0x01
    sys_exit equ 0x3c
    standartoutput_fd equ 0x01
    delimiter_character equ "%"
    delimiter_string equ "s"
    delimiter_newline equ "n"
    delimiter_double_quotes equ "d"
    write_len_one_byte equ 0x01
    advance_one_char_len equ 0x01
    delimiter_flag equ 0x01
    null_ptr equ 0x00

section .text
    global _start

write_char:
    mov rax, sys_write
    mov rdx, write_len_one_byte
    syscall
    ret

_start:
.printf:
.initialize_registers:
    xor r12, r12
    xor r13, r13
    xor rbx, rbx
    xor r15, r15
    jmp .get_char

.check:
    cmp rax, write_len_one_byte
    jne .failure


.call_r13:
    mov rax, r13
    mov r13, null_ptr
    call rax

.write_double_quotes:
    lea r15, dquotes_str
    call .generic_write_string

.write_newline:
    lea r15, newline_str
    call .generic_write_string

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
    mov rdi, standartoutput_fd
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

.check_callable_r13:
    test r13, r13
    jnz .call_r13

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
    mov rdi, standartoutput_fd
    lea rsi, [format + r12]           ; Address of the string
    call write_char
    jmp .advance_index

.failure:
    mov rdi, exit_failure
    jmp .exit

.succesfully:
    mov rdi, exit_succesfully

.exit:
    mov rax, sys_exit
    syscall

section .note.GNU-stack
