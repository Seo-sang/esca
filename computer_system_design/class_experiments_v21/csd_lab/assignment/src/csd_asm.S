#include "csd_zynq_peripherals.h"
#include "uart_init.s"

// (prescalar+1)*(load+1)=333`000`000 (333.3MHZ)
#define	TIMER_INITIAL 0x2DC6C0

.extern task1_c
.extern task2_c
.extern task3_c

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

	UART_init // uart 설정 세팅

	// 각 모드 별로 스택 만들기
	cpsID i // Disable interrupt: CPSR'I = 1

	cps #0x12	   	       // IRQ mode
	ldr	r13,=irq_stack_top // Stack pointer setup for IRQ mode

	cps #0x13		       // supervisor mode
	ldr	r13,=svc_stack_top // Stack pointer setup for SVC mode

	cps #0x11		          // FIQ mode
	ldr	r13,=fiq_stack_top // Stack pointer setup for FIQ mode

	cps #0x1F	             // SYS mode

	// Set VBAR (Vector Base Address Register) to my vector table
	ldr     r0, =csd_vector_table // 만든 벡터 테이블의 주소를 r0에
	mcr     p15, 0, r0, c12, c0, 0 // 만든 벡터 테이블의 주소를 시스템에 알림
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
// tcb setup
	// TCB1 setup
	ldr r0, =TCB1_top
	ldr r1, =task1_stack_top
	str r1, [r0]
	sub r0, r0, #4

	ldr r1, =TCB2_top
	str r1, [r0]
	sub r0, r0, #4

	ldr r1, =TCB3_top
	str r1, [r0]
	sub r0, r0, #4

	ldr r1, =TIMER_INITIAL
	ldr r2, [r1]
	str r1, [r0]
	sub r0, r0, #4

	mov r1, #1
	str r1, [r0]
	sub r0, r0, #4

	mov r1, #0
	str r1, [r0]
	sub r0, r0, #8

	ldr r1, =task1_stack_top
	sub r0, r0, #56

	ldr r1, =task1_c
	add r1, r1, #4
	str r1, [r0]

	//TCB2 setup
	ldr r0, =TCB2_top
	ldr r1, =task2_stack_top
	str r1, [r0]
	sub r0, r0, #4

	ldr r1, =TCB3_top
	str r1, [r0]
	sub r0, r0, #4

	ldr r1, =TCB1_top
	str r1, [r0]
	sub r0, r0, #4

	ldr r1, =TIMER_INITIAL
	ldr r2, [r1]
	str r1, [r0]
	sub r0, r0, #4

	mov r1, #1
	str r1, [r0]
	sub r0, r0, #4

	mov r1, #0
	str r1, [r0]
	sub r0, r0, #8

	ldr r1, =task1_stack_top
	sub r0, r0, #56

	ldr r1, =task2_c
	add r1, r1, #4
	str r1, [r0]

	// TCB3 setup
	ldr r0, =TCB3_top
	ldr r1, =task3_stack_top
	str r1, [r0]
	sub r0, r0, #4

	ldr r1, =TCB1_top
	str r1, [r0]
	sub r0, r0, #4

	ldr r1, =TCB2_top
	str r1, [r0]
	sub r0, r0, #4

	ldr r1, =TIMER_INITIAL
	ldr r2, [r1]
	str r1, [r0]
	sub r0, r0, #4

	mov r1, #1
	str r1, [r0]
	sub r0, r0, #4

	mov r1, #0
	str r1, [r0]
	sub r0, r0, #8

	ldr r1, =task1_stack_top
	sub r0, r0, #56

	ldr r1, =task3_c
	add r1, r1, #4
	str r1, [r0]


// ---------------------------
// Private Timer setup - Begin
// ---------------------------

 	// Private Timer Load Register
	ldr r0, =PRIVATE_LOAD
 	ldr r1, =TIMER_INITIAL
 	str r1, [r0]

 	// Private Timer Control Register
  	ldr r0, =PRIVATE_CONTROL
 	mov r1, #110 << 8   // Prescalar (prescalar+1)*(load+1)=333000000
 	orr r1, r1, #7     // IRQ Enable, Auto-Reload, Timer Enable
 	str r1, [r0]


	cps #0x10 // user 모드로 전환
	ldr r0, =CURRENT_RUNNING
	ldr r1, =TCB1_top
	str r1, [r0] // current running에 tcb1_top 저 장
	ldr r0, =CURRENT_TCB_POINTER
	sub r1, r1, #80
	str r1, [r0] // current TCB pointer에 r0 저장 영역 저장

	b task1_c

// ----------------------------
// Interrupt Service Routines (ISRs) - Begin
// ----------------------------

csd_IRQ_ISR:
	stmfd sp!, {r0-lr}^ // 레지스터 값 보존
	sub sp, sp, #4
	str lr, [sp]
	mrs r0, spsr
	sub sp,sp,#4
	str r0, [sp]

 	// Interrupt Ack
  	ldr r0, =GICC_IAR
	ldr r3, [r0] // 누가 인터럽트를 일으켰는지를 r3에 저장

// context switch

	ldr r1, =CURRENT_RUNNING // Current_running 의 주소를 가져옴
	ldr r0, [r1] // 현재 실행 중인 프로세스의 TCB top 주소
	ldr r8, =CURRENT_TCB_POINTER // tcb pointer의 주소를 가져옴
	ldr r7, [r8] // 현재 실행 중인 프로세스의 TCB Pointer

	sub r2, r0, #16 // TCB 중 state 저장하는 영역 주소
	mov r9, #1 // ready state를 의미하는 1
	str r9, [r2] // ready state로 전환

	mov r9, #13
	mov r4, r7 // tcb에 저장할 인덱스
	add r6, sp, #8 // irq 스택에서 r0을 가리킴
iter:
	ldr r5, [r6]
	str r5, [r4]
	add r4, r4, #4
	add r6, r6, #4
	add r8, r8, #1
	subs r9, r9, #1
	bne iter

	ldr r8, [sp] // spsr 저장
	ldr r9, [sp, #4] // lr 저장
	sub r5, r7, #4
	str r9, [r5]
	sub r5, r7, #8
	str r8, [r5]

	// 교체
	sub r10, r0, #4 // 이전 TCB의 next를 가리키는 주소 저장
	ldr r0, [r10] // next TCB_Top의 주소

	str r0, [r1] // current running 변경
	sub r7, r0, #80
	ldr r8, =CURRENT_TCB_POINTER // tcb pointer의 주소를 가져옴
	str r7, [r8] // current running tcb_pointer 변경

	add r1, r0, #12 // clock tick 을 저장하고 있는 주소
	ldr r5, [r1] // 이 task의 clock ticks 저장

	// Private Timer Load Register
	ldr r2, =PRIVATE_LOAD
 	str r5, [r2]

 	// state 전환
	sub r1, r0, #16 // next_tcb의 상태 저장 주소를 r1에
	mov r9, #2 // running state를
	str r9, [r1] // running state로 전환

// --------------

 	// Clear Interrupt Status bit
  	ldr r0, =PRIVATE_STATUS
  	mov r1, #1
	str r1, [r0]

 	// End-of-Interrupt
  	ldr r0, =GICC_EOIR
	str r3, [r0]

	sub r2, r7, #4 // next tcb의 spsr 저장 주소
	ldr lr, [r2]
	sub r2, r2, #4
	ldr r3, [r2]
	msr spsr_cxsf, r3 // spsr로 복원
	ldm r7, {r0-lr}^
	subs pc, lr, #4

// ----------------------------
// Interrupt Service Routines (ISRs) - End
// ----------------------------


// 출력부
Tx_loop:
	// ---------  Check to see if the Tx FIFO is empty ------------------------------
	ldr r2, [r5]		// read Channel Status Register
	and	r2, r2, #0x8	// read Transmit Buffer Empty bit(bit[3])
	cmp	r2, #0x8		// check if TxFIFO is empty and ready to receive new data
	bne	Tx_loop			// if TxFIFO is NOT empty, keep checking until it is empty
	//------------------------------------------------------------------------------

	ldr  r4, =uart_TX_RX_FIFO0
	strb r7, [r4]	// fill the TxFIFO with 0x48
	mov  pc, lr		// return to the caller

.data
.align 4

irq_stack:     .space 1024
irq_stack_top:
fiq_stack:     .space 1024
fiq_stack_top:
svc_stack:     .space 1024
svc_stack_top:
task1_stack:	.space 1024
task1_stack_top:
task2_stack:	.space 1024
task2_stack_top:
task3_stack:	.space 1024
task3_stack_top:
TCB1: 			.space 1024
TCB1_top:
TCB2: 			.space 1024
TCB2_top:
TCB3:			.space 1024
TCB3_top:

CURRENT_RUNNING:	.space 4
CURRENT_TCB_POINTER: .space 4

