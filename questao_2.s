.equ READ_INT, 1
.equ PRINT_INT, 4
.text
.global _start
.global divide_signed
_start:
	mov r7, #READ_INT
	swi 4
	mov r1, r0
	mov r7, #READ_INT
	swi 4
	mov r2, r0
	mul r3, r1, r1
	mov r4, #5
	mul r3, r3, r4
	mov r4, #33
	mul r5, r2, r4
	mov r6, #6 	
	mov r0, r5 	
	mov r1, r6 	
	bl divide_signed
	mov r5, r0 	
	add r0, r3, r5
	mov r7, #PRINT_INT
	swi 4
	b halt
divide_signed:
	push {r2, r3, r4, lr}
	mov r2, #0
	mov r3, #0
	cmp r0, #0
	bge div_r1_sign_check
	rsb r0, r0, #0
	eor r3, r3, #1
div_r1_sign_check:
	cmp r1, #0
	bge division_loop
	rsb r1, r1, #0
	eor r3, r3, #1
division_loop:
	cmp r0, r1
	blt division_done
	sub r0, r0, r1
	add r2, r2, #1
	b division_loop
division_done:
	cmp r3, #1
	bne div_return
	rsb r2, r2, #0
div_return:
	mov r0, r2 	
	pop {r2, r3, r4, pc}
halt:
	b halt