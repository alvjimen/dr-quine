section .data
    digits db '0123456789'
    base_length equ 10
    minus_character equ 0x2D
    sys_write equ 0x01
    null_character_end_of_a_string_hex_value equ 0x00
section .bss
    buffer_int resb 12

section .text
    global itob
    global _start

;edi int n
;rsi pointer to buffer.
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
    ret

write_char:
    mov rax, sys_write
    mov rdi, 1;std_output
    mov rsi, buffer_int
    mov rdx, 11
    syscall
    ret

_start:
    mov edi, -214748364
    lea rsi, [buffer_int]
    call itob
    call write_char
    mov rax, 60
    syscall
