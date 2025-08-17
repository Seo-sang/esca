.text
.align 4
main:
	addi x3, x0, 12
	jal x4, 0xc //0x10으로, r4 = 0x8
	jalr x4, x4, 0//EOF로
	addi x0, x0, 0 //nop
	lbu x5, 0(x0) //0xff 읽기
	lhu x6, 4(x0)//0xff00 읽기
	lb x5, (x0) //0xffffffff 읽기
	lh x6, 4(x0) //0xffffff00 읽기
	lw x5, (x0) //0xff 읽기
	andi x7, x5, 0xf0 //r7 = 0xf0
	ori x8, x5, 0xf1 //r8 = 0xff
	xori x9, x5, 0xf //r9 = 0xf0
	slli x10, x6, 4 //r10 = 0x0ffffff0
	srli x11, x6, 4 //r11 = 0xfffff000
	srai x12, x6, 4 //r12 = 0xfffffff0
	addi x5, x0, -8
	addi x6, x0, 8
	slt x7, x5, x6 //r7 = 1
	slti x7, x5, 0xffffffff //r7 = 0
	sltu x7, x5, x6 //r7 = 0
	sltiu x7, x5, 0xffffffff //r7 = 1
	lw x5, 0x8(x0) //r5 = 65
	lw x6, 0xc(x0) //r6 = 19
	add x7, x5, x6 //r7 = 84
	sub x8, x6, x5 //r8 = -46
	and x9, x5, x6 //r9 = 0x1
	or x10, x5, x6 //r10 = 0x53
	xor x11, x5, x6 //r11 = 0x52
	lui x5, 0xfffff //r5 = 0xfffff000
	auipc x6, 0xffff
	addi x6, x0, 8
	sll x7, x5, x6 //r7 = 0x00fffff0
	srl x7, x5, x6 //r7 = 0xfff00000
	sra x7, x5, x6 //r7 = 0xfffffff0
	addi x5, x0, 0xff
	sb x5, 0x10(x0) //0xff00ffff로 변경
	lw x6, 0x10(x0) //r6 = 0xff00ffff
	sh x5, 0x12(x0) //0x00ffff00로 변경
	lw x6, 0x10(x0) //r6 = 0x00ffff00
	sw x5, 0x10(x0) //0x000000ff로 변경
	lw x6, 0x10(x0) //r6 = 0x000000ff
	addi x5, x0, 0xffffff00
	addi x6, x0, 0x4
	jalr x4, x4, 0
	beq x5, x6, 4
	bne x5, x5, 4
	blt x6, x5, 4
	bge x5, x6, 4
	bltu x5, x6, 4
	bgeu x5, x6, -0xc4
