.equ READ_INT, 1
.equ PRINT_INT, 4
.text
.global _start
_start:
	mov r7, #READ_INT
	swi 4
	mov r1, r0
	cmp r1, #35
	bge max_eligibility
	cmp r1, #30
	bge gov_eligibility
	cmp r1, #21
	bge dep_eligibility
	cmp r1, #18
	bge council_eligibility
	mov r0, #0
	b print_result
max_eligibility:
	mov r0, #4
	b print_result
gov_eligibility:
	mov r0, #3
	b print_result
dep_eligibility:
	mov r0, #2
	b print_result
council_eligibility:
	mov r0, #1
	b print_result
print_result:
	mov r7, #PRINT_INT
	swi 4
	b halt
halt:
	b halt