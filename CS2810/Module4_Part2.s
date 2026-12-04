	.text
.global _start
_start:
	mov r2, #0x35
	ANDS r3, r2, #0x0F
	
	mov r7, #1
	svc 0