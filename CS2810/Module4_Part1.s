	.text
	.global _start
_start:
	@ r1 = a
	ldr r0, =a
	ldr r1, [r0]
	
	@ r2 = b
	ldr r0, =b
	ldr r2, [r0]
	
	@ r3 = c
	ldr r0, =c
	ldr r3, [r0]
	
	@ r4 = d
	ldr r0, =d
	ldr r4, [r0]
	
	@ add
	add r5, r1, r2
	
	@ subtract
	sub r6, r3, r4

	@ multiply
	mul r8, r5, r6
	ldr r0, =result
	str r8, [r0]
	
	@ terminate the program
	mov r7, #1
	svc 0
	
	.data
a: .word 25
b: .word 40
c: .word 33
d: .word 12
result: .word 0