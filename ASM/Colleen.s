; Asked comment.
section .text
	global main

quine:
	lea rdi, [format]
	mov rsi, 10
	mov rdx, 9
	mov rcx, 34
	lea r8,  [format]

	call printf wrt ..plt

	ret

main:
	call quine
	xor rax, rax
	ret

section .data
	newline: db 0x0a
	format: db "; Asked comment.', 0x0a, 'section .text%1$c%2$cglobal main%1$c%2$cextern printf%1$c%1$cquine:%1$c%2$cmov rdi, format%1$c%2$cmov rsi, 10%1$c%2$cmov rdx, 9%1$c%2$cmov rcx, 34%1$c%2$cmov r8, format%1$c%1$c%2$c%2$ccall printf wrt ..plt%1$c%2$c%1$c%2$cret%1$c%1$cmain:%1$c%2$c%2$ccall quine%1$c%2$c%1$c%2$c; Return 0%1$c%2$cmov rax, 0%1$c%2$cret%1$c%1$csection .data%1$cformat:%1$c%2$cdb %3$c%4$s%3$c, 0%1$csection .note.GNU-stack%1$c", 0
section .note.GNU-stack
