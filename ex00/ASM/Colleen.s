; Sadly, printf is required because of positional arguments.
section .text
	global main
	extern printf

quine:
	mov rdi, format
	mov rsi, 10
	mov rdx, 9
	mov rcx, 34
	mov r8, format

	push rbx
	call printf wrt ..plt
	pop rbx

	ret

main:
	push rbx
	call quine
	pop rbx

	; Return 0
	mov rax, 0
	ret

section .data
format:
	db "; Sadly, printf is required because of positional arguments.%1$csection .text%1$c%2$cglobal main%1$c%2$cextern printf%1$c%1$cquine:%1$c%2$cmov rdi, format%1$c%2$cmov rsi, 10%1$c%2$cmov rdx, 9%1$c%2$cmov rcx, 34%1$c%2$cmov r8, format%1$c%1$c%2$cpush rbx%1$c%2$ccall printf wrt ..plt%1$c%2$cpop rbx%1$c%1$c%2$cret%1$c%1$cmain:%1$c%2$cpush rbx%1$c%2$ccall quine%1$c%2$cpop rbx%1$c%1$c%2$c; Return 0%1$c%2$cmov rax, 0%1$c%2$cret%1$c%1$csection .data%1$cformat:%1$c%2$cdb %3$c%4$s%3$c%1$csection .note.GNU-stack%1$c"
section .note.GNU-stack
