.equ READ_INT, 1
.equ PRINT_INT, 4
.text
.global _start
_start:
	mov r7, #READ_INT
	swi 4
	mov r1, r0
	cmp r1, #20
	ble result_zero
	
	cmp r1, #90
	bge result_zero
result_one:
	mov r0, #1
	b print_result
result_zero:
	mov r0, #0
print_result:
	mov r7, #PRINT_INT
	swi 4
	b halt
halt:
	b halt