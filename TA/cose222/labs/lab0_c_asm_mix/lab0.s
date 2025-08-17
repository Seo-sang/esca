.text
.align 4

	beq zero, ra, -8
	la sp, stack
	j	compare

.align 4
L1:
	j L1


.data
.align 4
stack:
	.space 1024
