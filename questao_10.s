.equ READ_INT, 1
.equ PRINT_INT, 4
.text
.global _start
_start:
	mov r7, #READ_INT
	swi 4
	mov r3, r0
	cmp r3, #0
	ble error_exit
	cmp r3, #1
	beq n_one
	cmp r3, #2
	beq n_two
	mov r1, #1
	mov r2, #1
	sub r3, r3, #2
fib_loop:
	cmp r3, #0
	beq print_result_ok
	add r4, r1, r2
	mov r1, r2
	mov r2, r4
	sub r3, r3, #1
	b fib_loop
n_one:
	mov r2, #1
	b print_result_ok
n_two:
	mov r2, #1
	b print_result_ok
error_exit:
	mov r0, #0
	b print_exit
print_result_ok:
	mov r0, r2
print_exit:
	mov r7, #PRINT_INT
	swi 4
	b halt
halt:
	b halt