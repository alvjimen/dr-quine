; Outside of the program comment
section .data
	format: db "; Outside of the program comment", 0
	delimiter equ 0x25
	dquotes equ 0x22
	string equ "s"
	tab equ 0x09
	newline equ 0x0a
	standartinput_fd equ 0x01
	sys_write equ 0x01
	sys_exit equ 0x3c
	write_len equ 0x01
	advance_one_char_len equ 0x01
	true equ 0x01
	false equ 0x01

section .text
	global _start

;TODO DEL comments besides the first one and the only in main function
write_char:
    mov rax, sys_write
    mov rdx, write_len
    syscall
    ret


_start:
	xor r12, r12
	xor rbx, rbx
    jmp .get_char

.delimiter_format:
	xor rbx, rbx
	jmp .exit

.delimiter:
	xor rbx, true
	test rbx, rbx
	jz .call_write_char

.advance_index:
	lea r12, [r12 + advance_one_char_len]

.get_char:
	xor rax, rax
	mov al, [format + r12]
	test al, al
	jz .exit
	cmp al, delimiter
	je .delimiter
	cmp rbx, true

.call_write_char:
	mov rdi, standartinput_fd
    lea rsi, [format + r12]           ; Address of the string
	call write_char
	jmp .advance_index

.exit:
	; inside the main function
    mov rax, 60               ; Syscall number for sys_exit (60)
    xor rdi, rdi              ; Exit code 0
    syscall                   ; Call the kernel
section .note.GNU-stack
