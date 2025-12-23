.equ READ_INT, 1
.equ PRINT_INT, 4

.text
.global _start

_start:
	mov r7, #READ_INT
	swi 4
	mov r1, r0
	mul r2, r1, r1
	mul r3, r2, r1
	mov r4, #-5
	mul r3, r3, r4
	mov r4, #17
	mul r5, r2, r4
	add r6, r3, r5
	add r6, r6, r1
	sub r6, r6, #7
	mov r0, r6
	mov r7, #PRINT_INT
	swi 4
	b halt
halt:
	b halt