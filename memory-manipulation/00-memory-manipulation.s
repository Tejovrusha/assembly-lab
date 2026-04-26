.data 
a: .word 10			
b: .word 20			
result: .word 0		

.text
.global _start
_start:
	LDR r0, =a
	LDR r1, [r0]
	LDR r2, =b
	LDR r3, [r2]
	LDR r4, =result
	
	ADD r1, r1, r3
	SUB r3, r3, #5
	MUL r5, r1, r3
	
	STR r1, [r0]
	STR r3, [r2]
	STR r5, [r4]
	
stop:
	B stop
