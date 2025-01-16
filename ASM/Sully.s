%macro DEFINE_DATA 0
section .data
    digits db '0123456789', 0
    filename db "Sully_%i.s", 0
    objectname db "Sully_%i.o", 0
    executablename db "./Sully_%i", 0
    program db "/nix/store/6a24md3zrb4jg5mg9b77jwdpnf74n7b8-nasm-2.16.01/bin/nasm", 0
    ld_program db "/nix/store/061ybr50r1m2jnvih4vvpgmgwb37df3r-gcc-wrapper-12.2.0/bin/ld", 0
    flag_output db "-o", 0
    rm_program db "/nix/store/l9mg93sgx50y88p5rr6x1vib6j1rjsds-coreutils-9.1/bin/rm", 0
    flag_to_introduce_a_macro db "-D", 0
    macro_to_check_in_executable_to_reduce_index db "CHILD", 0
    flag_to_introduce_archictecture db "-f", 0
    archictecture db "elf64", 0
    base_length equ 10
    minus_character equ 0x2D
    dquotes_hex_value equ 0x22
    newline_hex_value equ 0x0a
    null_character_end_of_a_string_hex_value equ 0x0
    format db "%%macro DEFINE_DATA 0%nsection .data%n    digits db '0123456789', 0%n    filename db %dSully_%%i.s%d, 0%n    objectname db %dSully_%%i.o%d, 0%n    executablename db %d./Sully_%%i%d, 0%n    program db %d/nix/store/6a24md3zrb4jg5mg9b77jwdpnf74n7b8-nasm-2.16.01/bin/nasm%d, 0%n    ld_program db %d/nix/store/061ybr50r1m2jnvih4vvpgmgwb37df3r-gcc-wrapper-12.2.0/bin/ld%d, 0%n    flag_output db %d-o%d, 0%n    rm_program db %d/nix/store/l9mg93sgx50y88p5rr6x1vib6j1rjsds-coreutils-9.1/bin/rm%d, 0%n    flag_to_introduce_a_macro db %d-D%d, 0%n    macro_to_check_in_executable_to_reduce_index db %dCHILD%d, 0%n    flag_to_introduce_archictecture db %d-f%d, 0%n    archictecture db %delf64%d, 0%n    base_length equ 10%n    minus_character equ 0x2D%n    dquotes_hex_value equ 0x22%n    newline_hex_value equ 0x0a%n    null_character_end_of_a_string_hex_value equ 0x0%n    format db %d%s%d, null_character_end_of_a_string_hex_value%n    newline_str: db newline_hex_value, null_character_end_of_a_string_hex_value%n    dquotes_str: db dquotes_hex_value, null_character_end_of_a_string_hex_value%n    exit_succesfully equ 0x00%n    exit_failure equ 0x01%n    sys_write equ 0x01%n    sys_exit equ 0x3c%n    delimiter_character equ %d%%%d%n    delimiter_string equ %ds%d%n    delimiter_newline equ %dn%d%n    delimiter_double_quotes equ %dd%d%n    delimiter_int equ %di%d%n    write_len_one_byte equ 0x01%n    advance_one_char_len equ 0x01%n    delimiter_flag equ 0x01%n    null_ptr equ 0x00%nsection .bss%n    output_fd: resb 4%n    index_sully: resb 4%n    buffer_int: resb 12%n    buffer_filename: resb 30%n    buffer_executablename: resb 30%n    buffer_objectname: resb 30%n    buffer_execve: resb 8 * 7%n    waitpid_status: resq 1%n%nsection .text%n    global _start%n%%endmacro%n%%macro WRITE_QUINE 0%n%%define length rcx%n%%define return_register rax%n%%define string_1 rdi%n%%define character_string_1 al%n%%define size_of_byte 1%n%%define increment_length length + size_of_byte%n%%define pointer_character_string_1 string_1 + length%nft_strlen:%n.init_to_zero_rcx:%n    xor length, length%n%n.move_byte_from_rdi_plus_rcx_to_al:%n    mov character_string_1, [pointer_character_string_1]%n%n.check_null_character:%n    test character_string_1, character_string_1%n    jz .set_return_value%n%n.increment_rcx:%n    lea length, [increment_length]%n    jmp .move_byte_from_rdi_plus_rcx_to_al%n%n.set_return_value:%n    mov return_register, length%n%n.return:%n    ret%n%n%%macro WRITE 0%n    mov rax, sys_write%n    syscall%n%%endmacro%n%nwrite_char:%n    mov rdx, write_len_one_byte%n    WRITE%n    ret%n%nwrite_string:%n    .backup_fd:%n    mov r8, rdi%n    .put_string_to_get_the_len:%n    mov rdi, rsi%n    call ft_strlen%n    .restore_fd:%n    mov rdi, r8%n    .put_the_len_to_the_write:%n    mov rdx, return_register%n    WRITE%n    ret%n%n%%define exit_syscall 60%n%%define n edi%n%%define long_n rdi%n%%define buffer rsi%n%%define if_null_pointer_jmp jz%n%%define if_counter_not_zero_jmp jnz%n%%define if_greater_equal_jmp jge%n%%define character_digit cl%n%%define advance_one_position 1%n%%define increment_buffer buffer + advance_one_position%n%%define if_lower_jmp jl%n%%define number_to_divide rax%n%%define divisor_number rdi%n%%define div_remainder rdx%n%%define save_remainder r12%n%%define div_quotient rax%n%%define counter_of_digits r8%nitob:%n.check_params:%n    test buffer, buffer%n    if_null_pointer_jmp .done%n.initialize_vars:%n    xor counter_of_digits, counter_of_digits%n.use_long_besides_int:%n    movsx long_n, n%n    cmp long_n, 0%n    if_greater_equal_jmp .positive%n.negative:%n    neg long_n%n    mov byte [buffer], minus_character%n.advance_buffer:%n    lea buffer, [increment_buffer]%n.positive:%n    cmp long_n, base_length%n    if_lower_jmp .write_char%n    jmp .first_run%n%n.loop:%n    mov long_n, div_quotient%n.first_run:%n    xor div_remainder, div_remainder%n    mov number_to_divide, long_n%n    mov divisor_number, base_length%n    idiv divisor_number%n    push div_remainder%n    lea counter_of_digits, [counter_of_digits + advance_one_position]%n    cmp div_quotient, base_length%n    if_greater_equal_jmp .loop%n    mov long_n, div_quotient%n    jmp .write_char%n%n.loop_write:%n    pop long_n%n    lea counter_of_digits, [counter_of_digits - advance_one_position]%n%n%n.write_char:%n    mov character_digit, [digits + long_n]%n    mov [buffer], character_digit%n    lea buffer, [increment_buffer]%n    test counter_of_digits, counter_of_digits%n    if_counter_not_zero_jmp .loop_write%n%n.null_char_write:%n    mov byte [buffer], null_character_end_of_a_string_hex_value%n%n.done:%n    lea rax, buffer_int%n    ret%n%ndprintf_function:%n    mov rdi, [output_fd]%n    call write_char%n    ret%n%nsprintf_function:%n    mov al, [rsi]%n    mov [rdi], al%n    lea rdi, [rdi + advance_one_char_len]%n    mov byte [rdi], null_character_end_of_a_string_hex_value%n    ret%n%n%n%ngprintf:%nwordsize equ 4%ndwordsize equ 2 * wordsize%npointersize equ dwordsize%n.save_registers:%n    push r12%n    push r13%n    push r14%n    push r15%n    push rbx%n.use_stack:%n    sub rsp, pointersize%n    mov [rsp], rdi%n    sub rsp, pointersize%n    mov [rsp], rsi%n    sub rsp, pointersize%n    mov [rsp], rdx%n    sub rsp, pointersize%n    mov [rsp], r8; parameter%n%n%n.initialize_registers:%n    xor r12, r12%n    xor r13, r13%n    xor rbx, rbx%n    xor r15, r15%n    mov r8, rcx%n    xor r9, r9%n    jmp .get_char%n%n.check:%n    cmp rax, write_len_one_byte%n    jne .failure%n%n%n.jmp_r13:%n    mov rax, r13%n    xor r13, r13%n    jmp rax%n%n.write_int:%n    mov r8, [rsp]%n    mov edi, r8d;%n    mov rsi, buffer_int%n    call itob%n    mov r15, rax%n    jmp .generic_write_string%n%n%n.write_double_quotes:%n    lea r15, dquotes_str%n    jmp .generic_write_string%n%n.write_newline:%n    lea r15, newline_str%n    jmp .generic_write_string%n%n.write_string:%n    mov r15, r8%n%n.generic_write_string:%n.initialize_counter_for_loop_write_string:%n    xor r14, r14%n%n.loop_write_string:%n.set_string_for_write_in_write_string:%n    mov al, [r15 + r14]%n%n.check_null_byte_in_write_string:%n    test al, al%n    jz .toggle_flag%n%n.set_params_for_write_in_write_string:%n    mov rdi, [rsp + 2 * pointersize]%n    lea rdi, [rdi + r9]%n    lea rsi, [r15 + r14]%n    call [rsp + 3 * pointersize]%n    lea r9, [r9 + 1]%n%n.advance_r14_counter:%n    lea r14, [r14 + advance_one_char_len]%n    jmp .loop_write_string%n%n.done_write_string:%n    mov r15, null_ptr%n%n%n.delimiter_format:%n    cmp al, delimiter_string%n    je .write_string%n    cmp al, delimiter_newline%n    je .write_newline%n    cmp al, delimiter_double_quotes%n    je .write_double_quotes%n    cmp al, delimiter_int%n    je .write_int%n    mov r13, .call_write_char%n%n.toggle_flag:%n    xor rbx, delimiter_flag%n%n.check_jmpable_r13:%n    test r13, r13%n    jnz .jmp_r13%n%n.advance_index:%n    lea r12, [r12 + advance_one_char_len]%n%n.get_char:%n    mov rax, [rsp + pointersize]%n    mov al, [rax + r12]%n    test al, al%n    jz .succesfully%n    test rbx, delimiter_flag%n    jnz .delimiter_format%n    cmp al, delimiter_character%n    je .toggle_flag%n%n.call_write_char:%n    mov rdi, [rsp + 2 * pointersize]%n    lea rdi, [rdi + r9]%n    mov rsi, [rsp + pointersize]%n    lea rsi, [rsi + r12]%n    call [rsp + 3 * pointersize]%n    lea r9, [r9 + 1]%n    jmp .advance_index%n%n.failure:%n    mov rax, exit_failure%n    jmp .exit%n%n.succesfully:%n    mov rax, exit_succesfully%n%n.exit:%n.restore_stack:%n    add rsp, pointersize * 4%n.restore_registers:%n    pop rbx%n    pop r15%n    pop r14%n    pop r13%n    pop r12%n    ret%n%nexecve:%n.son:%nexecve_syscall equ 59%nmov rax, execve_syscall%nsyscall%n%nmov rax, exit_syscall%nmov rdi, 1%nsyscall%n%nwaitpid:%n    mov rdi, rax%n    sys_waitpid equ 61%n    mov rax, sys_waitpid%n    mov rsi, waitpid_status%n    xor rdx, rdx        ; WNOHANG%n    syscall%n    cmp rax, -1%n    je .failure%n    mov rax, [waitpid_status]%n    and rax, 0xFF%n    test rax, rax%n    jnz .failure%n    .failure:%n    ret%n%ncall_fork:%n.fork:%n    sys_fork equ 57%n    mov rdi, [buffer_execve]%n    lea rsi, [buffer_execve]%n    xor rdx, rdx%n    mov rax, sys_fork%n    syscall%n    cmp rax, 0%n    jl .failure%n    jz  execve%n.failure:%n    ret%n%n_start:%n.set_index_sully:%nINDEX_SULLY equ %i%n%%ifdef CHILD%n    mov dword [index_sully], INDEX_SULLY - 1%n%%else%n    mov dword [index_sully], INDEX_SULLY%n%%endif%ncmp dword [index_sully], 0%njl .succesfully%n%n.set_filename:%n    lea rdi, sprintf_function%n    lea rsi, [buffer_filename]%n    lea rdx, [filename]%n    mov r8d, [index_sully]%n    call gprintf%n%n.open:%n    syscall_open equ 2%n    O_CREAT equ 64%n    O_TRUNC equ 512%n    O_RDWR equ 1%n    OPEN_FLAGS equ O_CREAT + O_TRUNC + O_RDWR%n    CREATION_MODES equ 0o644%n    mov rax, syscall_open%n    lea rdi, [buffer_filename]%n    mov rsi, OPEN_FLAGS%n    mov rdx, CREATION_MODES%n    syscall%n.check_open:%n    test rax, 0%n    jl .failure%n.save_fd:%n    mov [output_fd], eax%n%n.write_on_file_buffer:%n    lea rdi, dprintf_function%n    mov rsi, rax%n    lea rdx, [format]%n    lea rcx, [format]%n    mov r8d, [index_sully]%n    call gprintf%n.close:%n    mov rax, 3%n    mov rdi, [output_fd]%n    syscall%n.set_objectname:%n    lea rdi, sprintf_function%n    lea rsi, [buffer_objectname]%n    lea rdx, [objectname]%n    mov r8d, [index_sully]%n    call gprintf%n%n.set_executable:%n    lea rdi, sprintf_function%n    lea rsi, [buffer_executablename]%n    lea rdx, [executablename]%n    mov r8d, [index_sully]%n    call gprintf%n%n%n.compiling_params_execve:%n    mov qword [buffer_execve], program%n    mov qword [buffer_execve + 8], flag_to_introduce_a_macro%n    mov qword [buffer_execve + 16], macro_to_check_in_executable_to_reduce_index%n    mov qword [buffer_execve + 24], flag_to_introduce_archictecture%n    mov qword [buffer_execve + 32], archictecture%n    mov qword [buffer_execve + 40], buffer_filename%n    mov qword [buffer_execve + 48], null_ptr%n%n.create_compiling_child:%n    call call_fork%n.father_check_fork_and_waitpid:%n    cmp rax, 0%n    jl .failure%n    call waitpid%n    test rax, rax%n    jnz .failure%n    .linking_params_execve:%n    mov qword [buffer_execve], ld_program%n    mov qword [buffer_execve + 8], buffer_objectname%n    mov qword [buffer_execve + 16], flag_output%n    mov qword [buffer_execve + 24], buffer_executablename%n    mov qword [buffer_execve + 32], null_ptr%n.create_linking_child:%n    call call_fork%n    cmp rax, 0%n    jl .failure%n    call waitpid%n    test rax, rax%n    jnz .failure%n.deleting_object_file_params_execve:%n    mov qword [buffer_execve], rm_program%n    mov qword [buffer_execve + 8], buffer_objectname%n    mov qword [buffer_execve + 16], null_ptr%n%n.delete_object_file_child:%n    call call_fork%n    cmp rax, 0%n    jl .failure%n    call waitpid%n    test rax, rax%n    jnz .failure%n.executing_program:%n    mov qword [buffer_execve], buffer_executablename%n    mov qword [buffer_execve + 8], null_ptr%n.execute_program_child:%n    call call_fork%n    cmp rax, 0%n    jl .failure%n    call waitpid%n    test rax, rax%n    jnz .failure%n%n.succesfully:%n    xor rdi, rdi%n    jmp .exit%n.failure:%n    mov rdi, 1%n.exit:%n    mov rax, exit_syscall%n    syscall%n%%endmacro%n%n%%macro FT 1%n%%1%nWRITE_QUINE%n%%endmacro%n%nFT DEFINE_DATA%n%n", null_character_end_of_a_string_hex_value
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
section .bss
    output_fd: resb 4
    index_sully: resb 4
    buffer_int: resb 12
    buffer_filename: resb 30
    buffer_executablename: resb 30
    buffer_objectname: resb 30
    buffer_execve: resb 8 * 7
    waitpid_status: resq 1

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

%define exit_syscall 60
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

sprintf_function:
    mov al, [rsi]
    mov [rdi], al
    lea rdi, [rdi + advance_one_char_len]
    mov byte [rdi], null_character_end_of_a_string_hex_value
    ret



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
    sub rsp, pointersize
    mov [rsp], r8; parameter


.initialize_registers:
    xor r12, r12
    xor r13, r13
    xor rbx, rbx
    xor r15, r15
    mov r8, rcx
    xor r9, r9
    jmp .get_char

.check:
    cmp rax, write_len_one_byte
    jne .failure


.jmp_r13:
    mov rax, r13
    xor r13, r13
    jmp rax

.write_int:
    mov r8, [rsp]
    mov edi, r8d;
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
    mov r15, r8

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
    mov rdi, [rsp + 2 * pointersize]
    lea rdi, [rdi + r9]
    lea rsi, [r15 + r14]
    call [rsp + 3 * pointersize]
    lea r9, [r9 + 1]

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
    mov rax, [rsp + pointersize]
    mov al, [rax + r12]
    test al, al
    jz .succesfully
    test rbx, delimiter_flag
    jnz .delimiter_format
    cmp al, delimiter_character
    je .toggle_flag

.call_write_char:
    mov rdi, [rsp + 2 * pointersize]
    lea rdi, [rdi + r9]
    mov rsi, [rsp + pointersize]
    lea rsi, [rsi + r12]
    call [rsp + 3 * pointersize]
    lea r9, [r9 + 1]
    jmp .advance_index

.failure:
    mov rax, exit_failure
    jmp .exit

.succesfully:
    mov rax, exit_succesfully

.exit:
.restore_stack:
    add rsp, pointersize * 4
.restore_registers:
    pop rbx
    pop r15
    pop r14
    pop r13
    pop r12
    ret

execve:
.son:
execve_syscall equ 59
mov rax, execve_syscall
syscall

mov rax, exit_syscall
mov rdi, 1
syscall

waitpid:
    mov rdi, rax
    sys_waitpid equ 61
    mov rax, sys_waitpid
    mov rsi, waitpid_status
    xor rdx, rdx        ; WNOHANG
    syscall
    cmp rax, -1
    je .failure
    mov rax, [waitpid_status]
    and rax, 0xFF
    test rax, rax
    jnz .failure
    .failure:
    ret

call_fork:
.fork:
    sys_fork equ 57
    mov rdi, [buffer_execve]
    lea rsi, [buffer_execve]
    xor rdx, rdx
    mov rax, sys_fork
    syscall
    cmp rax, 0
    jl .failure
    jz  execve
.failure:
    ret

_start:
.set_index_sully:
INDEX_SULLY equ 5
%ifdef CHILD
    mov dword [index_sully], INDEX_SULLY - 1
%else
    mov dword [index_sully], INDEX_SULLY
%endif
cmp dword [index_sully], 0
jl .succesfully

.set_filename:
    lea rdi, sprintf_function
    lea rsi, [buffer_filename]
    lea rdx, [filename]
    mov r8d, [index_sully]
    call gprintf

.open:
    syscall_open equ 2
    O_CREAT equ 64
    O_TRUNC equ 512
    O_RDWR equ 1
    OPEN_FLAGS equ O_CREAT + O_TRUNC + O_RDWR
    CREATION_MODES equ 0o644
    mov rax, syscall_open
    lea rdi, [buffer_filename]
    mov rsi, OPEN_FLAGS
    mov rdx, CREATION_MODES
    syscall
.check_open:
    test rax, 0
    jl .failure
.save_fd:
    mov [output_fd], eax

.write_on_file_buffer:
    lea rdi, dprintf_function
    mov rsi, rax
    lea rdx, [format]
    lea rcx, [format]
    mov r8d, [index_sully]
    call gprintf
.close:
    mov rax, 3
    mov rdi, [output_fd]
    syscall
.set_objectname:
    lea rdi, sprintf_function
    lea rsi, [buffer_objectname]
    lea rdx, [objectname]
    mov r8d, [index_sully]
    call gprintf

.set_executable:
    lea rdi, sprintf_function
    lea rsi, [buffer_executablename]
    lea rdx, [executablename]
    mov r8d, [index_sully]
    call gprintf


.compiling_params_execve:
    mov qword [buffer_execve], program
    mov qword [buffer_execve + 8], flag_to_introduce_a_macro
    mov qword [buffer_execve + 16], macro_to_check_in_executable_to_reduce_index
    mov qword [buffer_execve + 24], flag_to_introduce_archictecture
    mov qword [buffer_execve + 32], archictecture
    mov qword [buffer_execve + 40], buffer_filename
    mov qword [buffer_execve + 48], null_ptr
.create_compiling_child:
    call call_fork
.father_check_fork_and_waitpid:
    cmp rax, 0
    jl .failure
    call waitpid
    test rax, rax
    jnz .failure
.linking_params_execve:
    mov qword [buffer_execve], ld_program
    mov qword [buffer_execve + 8], buffer_objectname
    mov qword [buffer_execve + 16], flag_output
    mov qword [buffer_execve + 24], buffer_executablename
    mov qword [buffer_execve + 32], null_ptr
.create_linking_child:
    call call_fork
    cmp rax, 0
    jl .failure
    call waitpid
    test rax, rax
    jnz .failure
.deleting_object_file_params_execve:
    mov qword [buffer_execve], rm_program
    mov qword [buffer_execve + 8], buffer_objectname
    mov qword [buffer_execve + 16], null_ptr

.delete_object_file_child:
    call call_fork
    cmp rax, 0
    jl .failure
    call waitpid
    test rax, rax
    jnz .failure
.executing_program:
    mov qword [buffer_execve], buffer_executablename
    mov qword [buffer_execve + 8], null_ptr
.execute_program_child:
    call call_fork
    cmp rax, 0
    jl .failure
    call waitpid
    test rax, rax
    jnz .failure

.succesfully:
    xor rdi, rdi
    jmp .exit
.failure:
    mov rdi, 1
.exit:
    mov rax, exit_syscall
    syscall
%endmacro

%macro FT 1
%1
WRITE_QUINE
%endmacro

FT DEFINE_DATA

