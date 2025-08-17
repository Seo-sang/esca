#include "cydf_zynq_peripherals.h"

#define TIMER_INITIAL	0x1000000

.extern cydf_main

.align 8

cydf_vector_table:
	b cydf_reset
	b cydf_undefined
	b cydf_software_interrupt
	b cydf_prefetch
	b cydf_data
	b cydf_not_used
	b cydf_irq
	b cydf_fiq

.global main
main:

	// Set VBAR (Vector Base Address Register) to my own interrupt vectors
    LDR     r0, =cydf_vector_table
    MCR     p15, 0, r0, c12, c0, 0
    dsb
    isb

	mrs	r0, cpsr			/* get the current PSR */
	mvn	r1, #0x1f			/* set up the irq stack pointer */
	and	r2, r1, r0
	orr	r2, r2, #0x13		/* Supervisor mode */
	msr	cpsr, r2
	ldr	r13,=svc_stack_top	/* Supervisor mode stack pointer */

	mrs	r0, cpsr			/* get the current PSR */
	mvn	r1, #0x1f			/* set up the system stack pointer */
	and	r2, r1, r0
	orr	r2, r2, #0x10		/* USER mode */
	msr	cpsr, r2

forever:
    svc #10
    nop
    nop
    b forever


cydf_reset:
cydf_undefined:
cydf_prefetch:
cydf_data:
cydf_not_used:
cydf_irq:
cydf_fiq:
	b .

cydf_software_interrupt:

	stmfd sp!, {r0-r12, lr}

 	// Toggle LEDs
	ldr r0, =cydf_LED_ADDR
	ldr r1, =led_initial
	ldr r2, [r1]
	eor r2, r2, #0xF  // toggle the data
	str r2, [r0]      // turn on LEDs
	str r2, [r1]      // store a new value to led_initial

	ldmfd sp!, {r0-r12, lr}
    movs pc, lr


.data
.align 4

irq_stack:     .space 1024
irq_stack_top:
fiq_stack:     .space 1024
fiq_stack_top:
svc_stack:     .space 1024
svc_stack_top:

led_initial: .word 0x5
