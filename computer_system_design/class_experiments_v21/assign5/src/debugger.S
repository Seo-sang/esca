// ------------------------------------------
//  Author: Prof. Taeweon Suh
//          Computer Science & Engineering
//          College of Informatics, Korea Univ.
//  Date:   March 29, 2020
// ------------------------------------------

#include "uart_init.s"


.macro DEBUGGER
//.global debugger

debugger:
	stmea sp, {r0-r12,lr,pc} //store all registers
	mrs r10, cpsr
	UART_init	// UART Initialization

	//UART setting
	ldr r0, =uart_TX_RX_FIFO0
	ldr r1, =uart_Channel_sts_reg0
	ldr r3, =Print_data_start
	ldr r4, =Print_data_end

print:
	//check Tx FIFO empty
	ldr r2, [r1]
	and r2, r2, #0x8
	cmp r2, #0x8
	bne print

	//print_line
	ldrb r5, [r3], #1
	str r5, [r0] //send using uart

	//check r0
	ldr r6, =Print_r0
	cmp r3, r6
	ldreq r7, [sp]
	moveq r9, #0
	bleq print_register
	//check r1
	ldr r6, =Print_r1
	cmp r3, r6
	ldreq r7, [sp, #4]
	moveq r9, #0
	bleq print_register
	//check r2
	ldr r6, =Print_r2
	cmp r3, r6
	ldreq r7, [sp, #8]
	moveq r9, #0
	bleq print_register
	//check r3
	ldr r6, =Print_r3
	cmp r3, r6
	ldreq r7, [sp, #12]
	moveq r9, #0
	bleq print_register
	//check r4
	ldr r6, =Print_r4
	cmp r3, r6
	ldreq r7, [sp, #16]
	moveq r9, #0
	bleq print_register
	//check r5
	ldr r6, =Print_r5
	cmp r3, r6
	ldreq r7, [sp, #20]
	moveq r9, #0
	bleq print_register
	//check r6
	ldr r6, =Print_r6
	cmp r3, r6
	ldreq r7, [sp, #24]
	moveq r9, #0
	bleq print_register
	//check r7
	ldr r6, =Print_r7
	cmp r3, r6
	ldreq r7, [sp, #28]
	moveq r9, #0
	bleq print_register
	//check r8
	ldr r6, =Print_r8
	cmp r3, r6
	ldreq r7, [sp, #32]
	moveq r9, #0
	bleq print_register
	//check r9
	ldr r6, =Print_r9
	cmp r3, r6
	ldreq r7, [sp, #36]
	moveq r9, #0
	bleq print_register
	//check r10
	ldr r6, =Print_r10
	cmp r3, r6
	ldreq r7, [sp, #40]
	moveq r9, #0
	bleq print_register
	//check r11
	ldr r6, =Print_r11
	cmp r3, r6
	ldreq r7, [sp, #44]
	moveq r9, #0
	bleq print_register
	//check r12
	ldr r6, =Print_r12
	cmp r3, r6
	ldreq r7, [sp, #48]
	moveq r9, #0
	bleq print_register
	//check r13
	ldr r6, =Print_r13
	cmp r3, r6
	moveq r7, sp
	moveq r9, #0
	bleq print_register
	//check r14
	ldr r6, =Print_r14
	cmp r3, r6
	ldreq r7, [sp, #52]
	moveq r9, #0
	bleq print_register
	//check r15
	ldr r6, =Print_r15
	cmp r3, r6
	ldreq r7, [sp, #56]
	moveq r9, #0
	bleq print_register

	//print nzcv
	ldr r6, =Print_nzcv
	cmp r3, r6
	moveq r7, r10
	bleq print_nzcv

	//print mode
	ldr r6, =Print_mode
	cmp r3, r6
	moveq r7, r10
	bleq print_mode

	//print cpsr
	ldr r6, =Print_cpsr
	cmp r3, r6
	moveq r7, r10
	moveq r9, #0
	bleq print_register


	//end debugger
	cmp r3, r4
	beq debugger_end

	b print


debugger_end:
	msr cpsr, r10
	ldmfd sp, {r0-r12,lr}
	mov pc, lr


print_register:
	//check empty
	ldr r2, [r1]
	and r2, r2, #0x8
	cmp r2, #0x8
	bne print_register

	//stored at r7
	mov r8, #0xf0000000
	and r8, r7, r8 //clear all bits except MSB(byte)
	mov r8, r8, lsr #28

	//is digit or alpha?
	cmp r8, #10
	//make alpha
	addge r8, r8, #55
	//make digit
	addlt r8, r8, #48

	add r9, r9, #1
	cmp r9, #5
	moveq r8, #95 //change to '_'
	movne r7, r7, lsl #4 //shift right exept 5th turn
	strb r8, [r0] //send using UART

	//check end print register
	cmp r9, #9
	moveq pc, lr



	b print_register

print_nzcv:
	//check empty
	ldr r2, [r1]
	and r2, r2, #0x8
	cmp r2, #0x8
	bne print_nzcv

	//check N
	and r8, r7, #0x80000000
	cmp r8, #0
	moveq r8, #0x6e
	movne r8, #0x4E
	strb r8, [r0]

	//check Z
	and r8, r7, #0x40000000
	cmp r8, #0
	moveq r8, #0x7a
	movne r8, #0x5a
	strb r8, [r0]

	//check C
	and r8, r7, #0x20000000
	cmp r8, #0
	moveq r8, #0x63
	movne r8, #0x43
	strb r8, [r0]

	//check V
	and r8, r7, #0x10000000
	cmp r8, #0
	moveq r8, #0x76
	moveq r8, #0x56
	strb r8, [r0]

	mov pc, lr

print_mode:
	//check empty
	ldr r2, [r1]
	and r2, r2, #0x8
	cmp r2, #0x8
	bne print_mode

	//check user
	and r8, r7, #0x0000001f
	cmp r8, #0b10000
	moveq r5, #0x55
	moveq r6, #0x53
	moveq r7, #0x52

	//check fiq
	cmp r8, #0b10001
	moveq r5, #0x46
	moveq r6, #0x49
	moveq r7, #0x51

	//check irq
	cmp r8, #0b10010
	moveq r5, #0x49
	moveq r6, #0x52
	moveq r7, #0x51

	//check svc
	cmp r8, #0b10011
	moveq r5, #0x53
	moveq r6, #0x56
	moveq r7, #0x43

	//check monitor
	cmp r8, #0b10110
	moveq r5, #0x4d
	moveq r6, #0x4f
	moveq r7, #0x4e

	//check abort
	cmp r8, #0b10111
	moveq r5, #0x41
	moveq r6, #0x42
	moveq r7, #0x54

	//check hypervisor
	cmp r8, #0b11010
	moveq r5, #0x48
	moveq r6, #0x59
	moveq r7, #0x50

	//check undefined
	cmp r8, #0b11011
	moveq r5, #0x55
	moveq r6, #0x4e
	moveq r7, #0x44

	//check system
	cmp r8, #0b11111
	moveq r5, #0x53
	moveq r6, #0x59
	moveq r7, #0x53

	//send using UART
	strb r5, [r0]
	strb r6, [r0]
	strb r7, [r0]

	mov pc, lr //return



forever_debug:
	nop
	b forever_debug

.endm
