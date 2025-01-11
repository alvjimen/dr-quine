%macro DEFINE_DATA 0
section .data
    digits db '0123456789'
    filename db "Sully_%i.s", 0                  ; File name to output the quine
    integer equ 5
    base_length equ 10
    minus_character equ 0x2D
    dquotes_hex_value equ 0x22
    newline_hex_value equ 0x0a
    null_character_end_of_a_string_hex_value equ 0x0
    format db "%%macro DEFINE_DATA 0%nsection .data%n    filename db %dGrace_kid.s%d, 0                  ; File name to output the quine%n    dquotes_hex_value equ 0x22%n    newline_hex_value equ 0x0a%n    null_character_end_of_a_string_hex_value equ 0x0%n    format db %d%s%d, null_character_end_of_a_string_hex_value%n    newline_str: db newline_hex_value, null_character_end_of_a_string_hex_value%n    dquotes_str: db dquotes_hex_value, null_character_end_of_a_string_hex_value%n    exit_succesfully equ 0x00%n    exit_failure equ 0x01%n    sys_write equ 0x01%n    sys_exit equ 0x3c%n    delimiter_character equ %d%%%d%n    delimiter_string equ %ds%d%n    delimiter_newline equ %dn%d%n    delimiter_double_quotes equ %dd%d%n    write_len_one_byte equ 0x01%n    advance_one_char_len equ 0x01%n    delimiter_flag equ 0x01%n    null_ptr equ 0x00%nsection .bss%n    output_fd: resb 4%nsection .text%n    global _start%n%%endmacro%n%%macro WRITE_QUINE 0%nwrite_char:%n    mov rax, sys_write%n    mov rdx, write_len_one_byte%n    syscall%n    ret%n%ngprintf:%n.initialize_registers:%n    xor r12, r12%n    xor r13, r13%n    xor rbx, rbx%n    xor r15, r15%n    jmp .get_char%n%n.check:%n    cmp rax, write_len_one_byte%n    jne .failure%n%n%n.jmp_r13:%n    mov rax, r13%n    mov r13, null_ptr%n    jmp rax%n%n.write_double_quotes:%n    lea r15, dquotes_str%n    call .generic_write_string%n%n.write_newline:%n    lea r15, newline_str%n    call .generic_write_string%n%n.write_string:%n    lea r15, format%n%n.generic_write_string:%n.initialize_counter_for_loop_write_string:%n    xor r14, r14%n%n.loop_write_string:%n.set_string_for_write_in_write_string:%n    mov al, [r15 + r14]%n%n.check_null_byte_in_write_string:%n    test al, al%n    jz .toggle_flag%n%n.set_params_for_write_in_write_string:%n    mov rdi, [output_fd]%n    lea rsi, [r15 + r14]%n    call write_char%n%n.advance_r14_counter:%n    lea r14, [r14 + advance_one_char_len]%n    jmp .loop_write_string%n%n.done_write_string:%n    mov r15, null_ptr%n%n%n.delimiter_format:%n    cmp al, delimiter_string%n    je .write_string%n    cmp al, delimiter_newline%n    je .write_newline%n    cmp al, delimiter_double_quotes%n    je .write_double_quotes%n    mov r13, .call_write_char%n%n.toggle_flag:%n    xor rbx, delimiter_flag%n%n.check_jmpable_r13:%n    test r13, r13%n    jnz .jmp_r13%n%n.advance_index:%n    lea r12, [r12 + advance_one_char_len]%n%n.get_char:%n    xor rax, rax%n    mov al, [format + r12]%n    test al, al%n    jz .succesfully%n    test rbx, delimiter_flag%n    jnz .delimiter_format%n    cmp al, delimiter_character%n    je .toggle_flag%n%n.call_write_char:%n    mov rdi, [output_fd]%n    lea rsi, [format + r12]           ; Address of the string%n    call write_char%n    jmp .advance_index%n%n.failure:%n    mov rdi, exit_failure%n    jmp .exit%n%n.succesfully:%n    mov rdi, exit_succesfully%n%n.exit:%n    mov rax, sys_exit%n    syscall%n%n%n_start:%n    ; Open the file%n    mov rax, 2%n    lea rdi, [filename]%n    mov rsi, 577%n    mov rdx, 420%n    syscall%n    test rax, rax%n    js _error_exit%n    mov [output_fd], rax%n    mov rdi, rbx%n    lea rsi, [format]%n    mov rdx, 10%n    mov rcx, 34%n    lea r8, [format]%n    call gprintf%n    mov rax, 3%n    mov rdi, rbx%n    syscall%n%%endmacro%n%n%%macro HANDLE_EXIT 0%n    mov rax, 60%n    xor rdi, rdi%n    syscall%n%n_error_exit:%n    mov rax, 60%n    mov rdi, 1%n    syscall%nDEFINE_DATA%nWRITE_QUINE%n%%endmacro%n%nHANDLE_EXIT%n%n", null_character_end_of_a_string_hex_value
    newline_str: db newline_hex_value, null_character_end_of_a_string_hex_value
    dquotes_str: db dquotes_hex_value, null_character_end_of_a_string_hex_value
    exit_succesfully equ 0x00
    exit_failure equ 0x01
    sys_write equ 0x01
    sys_exit equ 0x3c
    delimiter_character equ "%"
    delimiter_string equ "s"
    delimiter_newline equ "n"
    delimiter_double_quotes equ "d"
    delimiter_int equ "i"
    write_len_one_byte equ 0x01
    advance_one_char_len equ 0x01
    delimiter_flag equ 0x01
    null_ptr equ 0x00
    buffer_len equ 35000
section .bss
    output_fd: resb 4
    buffer_int: resb 12
    buffer_filename: resb 30
    buffer_sprintf: resb buffer_len

section .text
    global _start
%endmacro
%macro WRITE_QUINE 0
%define length rcx
%define return_register rax
%define string_1 rdi
%define character_string_1 al
%define size_of_byte 1
%define increment_length length + size_of_byte
%define pointer_character_string_1 string_1 + length
ft_strlen:
.init_to_zero_rcx:
    xor length, length

.move_byte_from_rdi_plus_rcx_to_al:
    mov character_string_1, [pointer_character_string_1]

.check_null_character:
    test character_string_1, character_string_1
    jz .set_return_value

.increment_rcx:
    lea length, [increment_length]
    jmp .move_byte_from_rdi_plus_rcx_to_al

.set_return_value:
    mov return_register, length

.return:
    ret

%macro WRITE 0
    mov rax, sys_write
    syscall
%endmacro

write_char:
    mov rdx, write_len_one_byte
    WRITE
    ret

;rdi fd
;rsi string
write_string:
    .backup_fd:
    mov r8, rdi
    .put_string_to_get_the_len:
    mov rdi, rsi
    call ft_strlen
    .restore_fd:
    mov rdi, r8
    .put_the_len_to_the_write:
    mov rdx, return_register
    WRITE
    ret




%define n edi
%define long_n rdi
%define buffer rsi
%define if_null_pointer_jmp jz
%define if_counter_not_zero_jmp jnz
%define if_greater_equal_jmp jge
%define character_digit cl
%define advance_one_position 1
%define increment_buffer buffer + advance_one_position
%define if_lower_jmp jl
%define number_to_divide rax
%define divisor_number rdi
%define div_remainder rdx
%define save_remainder r12
%define div_quotient rax
%define counter_of_digits r8
itob:
.check_params:
    test buffer, buffer
    if_null_pointer_jmp .done
.initialize_vars:
    xor counter_of_digits, counter_of_digits
.use_long_besides_int:
    movsx long_n, n
    cmp long_n, 0
    if_greater_equal_jmp .positive
.negative:
    neg long_n
    mov byte [buffer], minus_character
.advance_buffer:
    lea buffer, [increment_buffer]
.positive:
    cmp long_n, base_length
    if_lower_jmp .write_char
    jmp .first_run

.loop:
    mov long_n, div_quotient
.first_run:
    xor div_remainder, div_remainder
    mov number_to_divide, long_n
    mov divisor_number, base_length
    idiv divisor_number
    push div_remainder
    lea counter_of_digits, [counter_of_digits + advance_one_position]
    cmp div_quotient, base_length
    if_greater_equal_jmp .loop
    mov long_n, div_quotient
    jmp .write_char

.loop_write:
    pop long_n
    lea counter_of_digits, [counter_of_digits - advance_one_position]


.write_char:
    mov character_digit, [digits + long_n]
    mov [buffer], character_digit
    lea buffer, [increment_buffer]
    test counter_of_digits, counter_of_digits
    if_counter_not_zero_jmp .loop_write

.null_char_write:
    mov byte [buffer], null_character_end_of_a_string_hex_value

.done:
    lea rax, buffer_int
    ret

dprintf_function:
    mov rdi, [output_fd]
    call write_char
    ret

;set rdi to pointer to the char u gonna write on buffer
;set rsi to buffer
sprintf_function:
    mov al, [rsi]
    mov [rdi], al
    lea rdi, [rdi + advance_one_char_len]
    mov byte [rdi], null_character_end_of_a_string_hex_value
    ret



;TODO use parameters besides data vars.
;TODO lib create more int,... to buffer.
gprintf:
wordsize equ 4
dwordsize equ 2 * wordsize
pointersize equ dwordsize
.save_registers:
    push r12
    push r13
    push r14
    push r15
    push rbx
.use_stack:
    sub rsp, pointersize
    mov [rsp], rdi
    sub rsp, pointersize
    mov [rsp], rsi
    sub rsp, pointersize
    mov [rsp], rdx

.initialize_registers:
    xor r12, r12
    xor r13, r13
    xor rbx, rbx
    xor r15, r15
    mov r8, rcx; backup integer
%define index_sprintf_buffer r9
    xor r9, r9; index_sprintf_buffer
    jmp .get_char

.check:
    cmp rax, write_len_one_byte
    jne .failure


.jmp_r13:
    mov rax, r13
    xor r13, r13
    jmp rax

.write_int:
    mov edi, r8d
    mov rsi, buffer_int
    call itob
    mov r15, rax
    jmp .generic_write_string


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
    mov rdi, [rsp + pointersize]
    lea rdi, [rdi + r9]
    lea rsi, [r15 + r14]
    call [rsp + 2 * pointersize]
    lea r9, [r9 + 1]
    ;call write_char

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
    cmp al, delimiter_int
    je .write_int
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
    mov rax, [rsp]
    mov al, [rax + r12]
    test al, al
    jz .succesfully
    test rbx, delimiter_flag
    jnz .delimiter_format
    cmp al, delimiter_character
    je .toggle_flag

.call_write_char:
    ;mov rdi, [sprintf_buffer]
    mov rdi, [rsp + pointersize]
    lea rdi, [rdi + r9]
    mov rsi, [rsp + 0]
    lea rsi, [rsi + r12]           ; Address of the string
    call [rsp + 2 * pointersize]
    lea r9, [r9 + 1]
    ;call write_char
    jmp .advance_index

.failure:
    mov rax, exit_failure
    jmp .exit

.succesfully:
    mov rax, exit_succesfully

.exit:
.restore_stack:
    add rsp, pointersize * 3
.restore_registers:
    pop rbx
    pop r15
    pop r14
    pop r13
    pop r12
    ret


_start:
.set_filename:
    lea rdi, sprintf_function
    lea rsi, [buffer_filename]
    lea rdx, [filename]
    mov rcx, INDEX_SULLY
    call gprintf
    mov rdi, 1
    lea rsi, [buffer_filename]
    call write_string
	
.open:
    syscall_open equ 2
    O_CREAT equ 64
    O_TRUNC equ 512
    OPEN_FLAGS equ O_CREAT + O_TRUNC
    CREATION_MODES equ 0420
    INDEX_SULLY equ 5
    mov rax, syscall_open
    lea rdi, [buffer_filename]
    mov rsi, OPEN_FLAGS
    mov rdx, CREATION_MODES
    syscall
.check_open:
    test rax, 0
    jl .failure
.write_on_file_buffer:
    mov [output_fd], rax
    mov rdi, sprintf_function
    lea rsi, [buffer_filename]
    ;mov rsi, [output_fd]
    lea rsi, [buffer_sprintf]
    lea rdx, [format]
    mov rcx, INDEX_SULLY
    ;TODO Make Changes in "dprintf" -> should be "print/sprintf" for work with the params
    ;r8,r9,stack..
    call gprintf
    mov rdi, [output_fd]
    lea rsi, [buffer_sprintf]
    call write_string
.close:
    mov rax, 3
    mov rdi, [output_fd]
    syscall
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

