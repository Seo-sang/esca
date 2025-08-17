// ------------------------------------------
//  Author: Prof. Taeweon Suh
//          Computer Science & Engineering
//          College of Informatics, Korea Univ.
//  Date:   May 06, 2020
// ------------------------------------------

#include "csd_zynq_peripherals.h"
#include "uart_init.s"

#define	TIMER_INITIAL	0x2000000

.align 5

csd_vector_table:
	b .
	b .
	b .
	b .
	b .
	b .
	b csd_IRQ_ISR
	b .

.global main
main:

	UART_init	//UART initialization
	// Disable interrupt: CPSR'I = 1
	cpsID i

	cps #0x12	   	       // IRQ mode 
	ldr	r13,=irq_stack_top // Stack pointer setup for IRQ mode

	cps #0x13		          // supervisor mode
	ldr	r13,=svc_stack_top // Stack pointer setup for SVC mode

	cps #0x11		          // FIQ mode
	ldr	r13,=fiq_stack_top // Stack pointer setup for FIQ mode

	cps #0x1F	             // SYS mode 

	// Set VBAR (Vector Base Address Register) to my vector table
	ldr     r0, =csd_vector_table
	mcr     p15, 0, r0, c12, c0, 0
	dsb
	isb

	// Enable interrupt: CPSR'I = 0
	cpsIE i

// ---------------------------
// Generic Interrupt Controller (GIC) setup - Begin
// ---------------------------

	// CPU Interface ID Register
	ldr r0, =GICC_IIDR
	ldr r3, [r0]

	// CPU Controller Type Register
	ldr r0, =GICD_TYPER
	ldr r3, [r0]

	// CPU Binary Pointer Register
	ldr r0, =GICC_BPR
	ldr r3, [r0]

	// Distributor Control Register
	ldr r0, =GICD_CTLR
	ldr r1, [r0]
	mov r2, #1       // Enable
	orr r1, r1, r2
	str r1, [r0]
	ldr r3, [r0]

	 // Interrupt Set-Enable Register 0
	ldr r0, =GICD_ISENABLER0
	ldr r1, [r0]
	mov r2, #1 << 29   // Enable #29 (Private Timer)
	orr r1, r1, r2
	str r1, [r0]
	ldr r3, [r0]

	// According to specifications, 
	// Cortex-A9 supports 5-bit version of priority format [7:3] in secure world
	// ( 0 -> 8 -> 16 -> 24...)

	// Interrupt Priority Register #7
	ldr r0, =GICD_PRIOR7
	ldr r1, [r0]
	mov r2, #0x10 << 8    // Priority 16 for ID# 29 (Private Timer)
	orr r1, r1, r2
	str r1, [r0]
	ldr r3, [r0]

	// CPU Interface Control Register
	ldr r0, =GICC_CTLR
	ldr r1, [r0]
	mov r2, #1        // Enable
	orr r1, r1, r2
	str r1, [r0]
	ldr r3, [r0]

 	// CPU Interface Interrupt Priority Mask Register
	ldr r0, =GICC_PMR
	ldr r1, [r0]
	mov r2, #0xFF     // Lowest
	orr r1, r1, r2
	str r1, [r0]
	ldr r3, [r0]

// ---------------------------
// Generic Interrupt Controller (GIC) setup - End
// ---------------------------


// ---------------------------
// Private Timer setup - Begin
// ---------------------------

 	// Private Timer Load Register
	ldr r0, =PRIVATE_LOAD
 	ldr r1, =TIMER_INITIAL
 	str r1, [r0]

 	// Private Timer Control Register
  	ldr r0, =PRIVATE_CONTROL
 	mov r1, #10 << 8   // Prescalar
 	orr r1, r1, #7     // IRQ Enable, Auto-Reload, Timer Enable
 	str r1, [r0]

// ----------------------------
// Private Timer setup - End
// ----------------------------

	ldr r0, =PRIVATE_COUNTER
	ldr r1, =PRIVATE_STATUS
	ldr r2, =GICD_ISPENDR0

forever:
	nop
	b forever


// ----------------------------
// Interrupt Service Routines (ISRs) - Begin
// ----------------------------

csd_IRQ_ISR:

	stmfd sp!, {r0-r12, lr}

 	// Interrupt Ack
  	ldr r0, =GICC_IAR
	ldr r3, [r0]

	//------------------------------------
	//Set next hour, minute, second start
	//------------------------------------
	//r4 : hour, r5 : minute, r6 : second
	ldr r0, =hour_value
	ldr r4, [r0]
	ldr r0, =minute_value
	ldr r5, [r0]
	ldr r0, =second_value
	ldr r6, [r0]

	//Set second
	add r6, r6, #1
	cmp r6, #60
	moveq r6, #0
	addeq r5, r5, #1

	//Set minute
	cmp r5, #60
	moveq r5, #0
	addeq r4, r4, #1

	//Set hour
	cmp r4, #24
	moveq r4, #0
	moveq r5, #0
	moveq r6, #0

	ldr r0, =hour_value
	str r4, [r0]
	ldr r0, =minute_value
	str r5, [r0]
	ldr r0, =second_value
	str r6, [r0]

	//------------------------------------
	//Set next hour, minute, second end
	//------------------------------------

	//------------------------------------
	//Send using UART start
	//------------------------------------
	ldr r0, =uart_TX_RX_FIFO0
	ldr r1, =uart_Channel_sts_reg0

uart_send:
	//check Tx FIFO empty
	ldr r7, [r1]
	and r7, r7, #0x8
	cmp r7, #0x8
	bne uart_send

	//send hour
	mov r8, #0x30
	cmp r4, #20
	movge r8, #0x32
	subge r4, r4, #20
	cmp r4, #10
	movge r8, #0x31
	subge r4, r4, #10

	str r8, [r0]

	add r4, r4, #0x30
	str r4, [r0]

	//print space
	mov r8, #0x20
	str r8, [r0]
	//print ':'
	mov r8, #0x3a
	str r8, [r0]
	//print space
	mov r8, #0x20
	str r8, [r0]

	//send minute
	mov r8, #0x30
	cmp r5, #50
	movge r8, #0x35
	subge r5, #50
	cmp r5, #40
	movge r8, #0x34
	subge r5, #40
	cmp r5, #30
	movge r8, #0x33
	subge r5, #30
	cmp r5, #20
	movge r8, #0x32
	subge r5, #20
	cmp r5, #10
	movge r8, #0x31
	subge r5, #10

	str r8, [r0]

	add r5, r5, #0x30
	str r5, [r0]

	//print space
	mov r8, #0x20
	str r8, [r0]
	//print ':'
	mov r8, #0x3a
	str r8, [r0]
	//print space
	mov r8, #0x20
	str r8, [r0]

	//send second
	mov r8, #0x30
	cmp r6, #50
	movge r8, #0x35
	subge r6, #50
	cmp r6, #40
	movge r8, #0x34
	subge r6, #40
	cmp r6, #30
	movge r8, #0x33
	subge r6, #30
	cmp r6, #20
	movge r8, #0x32
	subge r6, #20
	cmp r6, #10
	movge r8, #0x31
	subge r6, #10

	str r8, [r0]

	add r6, r6, #0x30
	str r6, [r0]

	//next line
	mov r8, #0x0a
	str r8, [r0]
	mov r8, #0x0d
	str r8, [r0]

	//------------------------------------
	//Send using UART end
	//------------------------------------

 	// Clear Interrupt Status bit
  	ldr r0, =PRIVATE_STATUS
  	mov r1, #1
	str r1, [r0]

 	// End-of-Interrupt
  	ldr r0, =GICC_EOIR
	str r3, [r0]

	ldmfd sp!, {r0-r12, lr}
	subs pc, lr, #4

// ----------------------------
// Interrupt Service Routines (ISRs) - End
// ----------------------------

.data
.align 4

irq_stack:     .space 1024
irq_stack_top:
fiq_stack:     .space 1024
fiq_stack_top:
svc_stack:     .space 1024
svc_stack_top:

hour_value:		.word 0x0
minute_value:	.word 0x0
second_value:	.word 0xffffffff
