.equ READ_INT, 1
.equ PRINT_INT, 4
.text
.global _start
_start:
	mov r7, #READ_INT
	swi 4
	mov r1, r0
	cmp r1, #0
	blt error_negative
	mov r2, #10
	bl check_div
	mov r2, #5
	bl check_div
	mov r2, #2
	bl check_div
	mov r2, #1
	bl check_div
	b halt
error_negative:
	mov r0, #0
	mov r7, #PRINT_INT
	swi 4
	b halt
check_div:
	push {r0, r3, lr}
	mov r0, r1
	mov r3, r2
remainder_loop:
	cmp r0, r3
	blt check_print
	sub r0, r0, r3
	b remainder_loop
check_print:
	cmp r0, #0
	bne div_done
	mov r0, r3
	mov r7, #PRINT_INT
	swi 4
div_done:
	pop {r0, r3, pc}
halt:
	b halt