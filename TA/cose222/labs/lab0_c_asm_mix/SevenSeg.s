	.file	"SevenSeg.c"
	.option nopic
	.attribute arch, "rv32i2p0_m2p0_a2p0_c2p0"
	.attribute unaligned_access, 0
	.attribute stack_align, 16
	.text
	.align	1
	.globl	SevenSeg
	.type	SevenSeg, @function
SevenSeg:
	addi	sp,sp,-32
	sw	s0,28(sp)
	addi	s0,sp,32
	li	a5,-57344
	addi	a5,a5,12
	sw	a5,-20(s0)
	lw	a5,-20(s0)
	li	a4,18
	sw	a4,0(a5)
.L2:
	j	.L2
	.size	SevenSeg, .-SevenSeg
	.ident	"GCC: (GNU) 10.1.0"
