.text
.align 4
main:
	addi r3, r0, 12
	jal r4,  0x10 //0x10으로, r4 = 0x8
	jalr r4, r4, 0//EOF로
	addi r0, r0, 0 //nop
	lbu r5, 0(r0) //0xff 읽기
	lhu r6, 4(r0)//0xff00 읽기
	lb r5, (r0) //0xffffffff 읽기
	lh r6, 4(r0) //0xffffff00 읽기
	lw r5, (r0) //0xff 읽기
	andi r7, r5, 0xf0 //r7 = 0xf0
	ori r8, r5, 0xf1 //r8 = 0xff
	xori r9, r5, 0xf //r9 = 0xf0
	slli r10, r6, 4 //r10 = 0x0ffffff0
	srli r11, r6, 4 //r11 = 0xfffff000
	srai r12, r6, 4 //r12 = 0xfffffff0
	addi r5, r0, -8
	addi r6, r0, 8
	slt r7, r5, r6 //r7 = 1
	slti r7, r5, 0xffffffff //r7 = 0
	sltu r7, r5, r6 //r7 = 0
	sltiu r7, r5, 0xffffffff //r7 = 1
	lw r5, 0x8(r0) //r5 = 65
	lw r6, 0xc(r0) //r6 = 19
	add r7, r5, r6 //r7 = 84
	sub r8, r6, r5 //r8 = -46
	and r9, r5, r6 //r9 = 0x1
	or r10, r5, r6 //r10 = 0x53
	xor r11, r5, r6 //r11 = 0x52
	lui r5, 0xfffff //r5 = 0xfffff000
	auipc r6, 0xffff
	addi r6, r0, 8
	sll r7, r5, r6 //r7 = 0x00fffff0
	srl r7, r5, r6 //r7 = 0xfff00000
	sra r7, r5, r6 //r7 = 0xfffffff0
	addi r5, r0, 0xff
	sb r5, 0x10(r0) //0xff00ffff로 변경
	lw r6, 0x10(r0) //r6 = 0xff00ffff
	sh r5, 0x12(r0) //0x00ffff00로 변경
	lw r6, 0x10(r0) //r6 = 0x00ffff00
	sw r5, 0x10(r0) //0x000000ff로 변경
	lw r6, 0x10(r0) //r6 = 0x000000ff
	addi r5, r0, 0xffffff00
	addi r6, r0, 0x4
	jalr r4, r4, 0
	beq r5, r6, 4
	bne r5, r5, 4
	blt r6, r5, 4
	bge r5, r6, 4
	bltu r5, r6, 4
	bgeu r5, r6, -0xc4
