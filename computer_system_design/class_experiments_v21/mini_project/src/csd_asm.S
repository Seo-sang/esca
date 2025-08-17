
#include "uart_init.s"
#include "csd_zynq_peripherals.h"


#define TIMER_INITIAL	0x1000000

//vector table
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

	//***********************************
	//******System Initialization********
	//***********************************

	//stack setup

	cpsID i		//Disable interrupt

	//IRQ mode
	cps #0x12
	ldr r13, =irq_stack_top

	//SVC mode
	cps #0x13
	ldr r13, =svc_stack_top

	//FIQ mode
	cps #0x11
	ldr r13, =fiq_stack_top


	//MON mode
	//cps #0x16
	//ldr r13, =mon_stack_top

	//ABT mode
	//cps #0x17
	//ldr r13, =abt_stack_top

	//HYP mode
	//cps #0x1A
	//ldr r13, =hyp_stack_top

	//UND mode
	//cps #0x1B
	//ldr r13, =und_stack_top


	//SYS mode
	cps #0x1F

	//set Vector Base Address Rgister
	ldr     r0, =csd_vector_table
	mcr     p15, 0, r0, c12, c0, 0
	dsb
	isb


	//GIC configuration(setup)

	//Enable Distributor Controller
	ldr r0, =GICD_CTLR
	ldr	r1, [r0]
	orr r1, r1, #1
	str r1, [r0]

	//Interrupt Set-Enable Register
	//Private Timmer
	ldr r0, =GICD_ISENABLER0
	ldr r1, [r0]
	mov r2, #1 << 29 //Enable Private Timer
	orr r1, r2, r2
	str r1, [r0]

	ldr r0, =GICD_PRIOR7
	ldr r1, [r0]
	orr r1, r1 , #0x10 << 8 //Private Timmer priority set to 16
	str r1, [r0]

	//Enable CPU Interface Controller
	ldr r0, =GICC_CTLR
	ldr r1, [r0]
	orr r1, r1, #1
	str r1, [r0]

	//Set interrupt priority mask
	ldr r0, =GICC_PMR
	ldr r1, [r0]
	orr r1, r1, #0xff
	str r1, [r0]


	//UART Configuration
	UART_init

	//Private Timer Configuration

	ldr r0, =PRIVATE_LOAD
	ldr r1, =TIMER_INITIAL
	str r1, [r0]

	ldr r0, =PRIVATE_CONTROL
	mov r1, #10 << 8
	orr r1, r1, #7	//IRQ enable, Auto-reload, Timer Enable
	str r1, [r0]

	cpsIE i	//Enable interrupt

	//TCB setup
	cps #0x10	//change to user mode

	ldr r0, =TCB_limit
	ldr r1, =TCB_top

	//task1
	ldr r2, =task1_stack_top	//set stack base in task1 TCB area
	ldr r5, =task1_c
	add r5, r5, #4
	mrs r4, cpsr
	ldr r3, =forever
	stmfd r1!, {r2-r5}
	sub r1, r1, #52

	//task2
	ldr r2, =task2_stack_top	//set stack base in task2 TCB area
	ldr r11, =task2_stack_top
	ldr r5, =task2_c
	add r5, r5, #4
	mrs r4, cpsr
	ldr r3, =forever
	stmfd r1!, {r2-r5}
	sub r1, r1, #52

	//task3
	ldr r2, =task3_stack_top	//set stack base in task3 TCB area
	ldr r5, =task3_c
	add r5, r5, #4
	mrs r4, cpsr
	ldr r3, =forever
	stmfd r1!, {r2-r5}
	sub r1, r1, #52

	str r1, [r0] //set TCB_limit address

	ldr sp, =task1_stack_top
	bl task1_c



forever:
	nop
	b forever



//store r6-lr first, r0-r5 second
csd_IRQ_ISR:
	sub sp, sp, #4
	stmfd sp, {r0-r5}	//store r0-r5 registers to use
	add sp, sp, #4

	//Interrupt Ack
	ldr r0, =GICC_IAR
	ldr r1, [r0]
	stmfd sp, {r1}

	sub sp, sp, #28		//set sp r0-r5, GICC_IAR

	//check now turn
	ldr r0, =turn_max
	ldr r3, [r0]
	ldr r0, =now_turn
	ldr r1, [r0]
	add r2, r1, #1
	cmp r2, r3
	movgt r2, #0
	str r2, [r0]

	ldr r0, =TCB_top	//TCB base address

loop:
	//set current TCB address
	cmp r1, #0
	subne r0, r0, #68
	sub r1, r1, #0x1
	bne loop

	//store resume address
	stmfd r0!, {lr}

	mrs r2, spsr //store spsr
	stmfd r0!, {r2}


	stmfd r0, {r6-lr}^	//store r6-lr
	add r6, r0, #-36

	mov r9, r1
	ldmfd sp!, {r0-r5}	//load GP registers
	stmfd r6!, {r0-r5}	//store rest registers


	//set next TCB address
	ldr r7, =TCB_limit
	ldr r8, [r7]

	cmp r6, r8
	ldreq r6, =TCB_top
	sub r6, r6, #68


	//load next context
	ldmfd r6!, {r0-r5}	//load r0-r5 first
	stmfd sp!, {r0, r1}	//back-up r0, r1 to load r6-lr

	mov r0, r6	//copy TCB address
	ldmfd r0, {r6-lr}^	//load r6-lr
	add r0, r0, #36


	//load spsr
	ldmfd r0!, {r1}
	msr spsr, r1

	ldmfd r0!, {lr}

	//End-of-Interrupt
	add sp, sp, #8
	ldr r0, =GICC_EOIR
	ldmfd sp, {r1}
	str r1, [r0]
	sub sp, sp, #8

	ldmfd sp!, {r0, r1} //restore r0, r1


	//return
	subs pc, lr, #4
	//movs pc, lr


.data
.align 4

//task stack
task1_stack: .space 1024
task1_stack_top:
task2_stack: .space 1024
task2_stack_top:
task3_stack: .space 1024
task3_stack_top:

//stack for each mode
user_stack:	.space 1024
user_stack_top:
irq_stack:	.space 1024
irq_stack_top:
fiq_stack:	.space 1024
fiq_stack_top:
svc_stack:	.space 1024
svc_stack_top:
mon_stack:	.space 1024
mon_stack_top:
abt_stack:	.space 1024
abt_stack_top:
hyp_stack:	.space 1024
hyp_stack_top:
und_stack:	.space 1024
und_stack_top:
sys_stack:	.space 1024
sys_stack_top:


//TCB area
TCB_base:	.space 2048
TCB_top:

//turn
now_turn:	.word 0x0
turn_max:	.word 0x2
TCB_limit:	.word 0x0
