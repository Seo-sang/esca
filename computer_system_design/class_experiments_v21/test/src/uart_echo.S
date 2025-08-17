// ------------------------------------------
//  Author: Prof. Taeweon Suh
//          Computer Science & Engineering
//          College of Informatics, Korea Univ.
//  Date:   April 27, 2020
// ------------------------------------------

#include "uart_regs.h"
#include "uart_init.s"

#define csd_LED_ADDR 0x41200000
#define max_num		 0x100

.global main

main:

	UART_init     // UART Initialization

	ldr r0, =uart_TX_RX_FIFO0
	ldr r1, =uart_Channel_sts_reg0
	ldr r2, =csd_LED_ADDR //r0 is base address of LED
	ldr r3, =menu_start
	ldr r4, =menu_end
	mov r5, #1 //init LED

//print menu
print:
	cmp r3, r4
	beq recvloop

	//check Tx FIFO empty
	ldr r6, [r1]
	and r6, r6, #0x8
	cmp r6, #0x8
	bne print

	//read data
	ldrb r6, [r3], #1 //read 1byte
	str r6, [r0] //send using uart
	b print

//select number
recvloop:
	// check empty: bit#1 is Rx FIFO empty or not (1: empty, 0: not empty)
	ldr r6, [r1]
	and r6, r6, #1<<1
	cmp r6, #0b10

	beq led

	// read data and transmit it back to sender
	ldr r6, [r0]
	str r6, [r0]
	str r6, [r4] //save data to read in C code

	// if you type "return" (it seems like 
	// only 13 is stored in the buffer, which is "carriage return")
	// so, send "line feed" as well
	cmp r3, #13   // 0xD (13) is carriage return in ASCII
	moveq r4, #10 // 0xA (10) is linefeed in ASCII
	streq r4, [r0]

led:
	bl loop
	b recvloop


loop:
	strb r5, [r2] //led on
	str r0, [sp] //uart FIFO address
	str r1, [sp, #4] //uart channel reg
	str r2, [sp, #8] //LED address
	str r3, [sp, #12] //menu start address
	str r4, [sp, #16] //menu end address
	str r5, [sp, #20] //led status
	str lr, [sp, #24] //store link register

	bl uart_main //delay

	ldr r0, [sp] //uart FIFO address
	ldr r1, [sp, #4] //uart channel reg
	ldr r2, [sp, #8] //LED address
	ldr r3, [sp, #12] //menu start address
	ldr r4, [sp, #16] //menu end address
	ldr r5, [sp, #20] //led status
	ldr lr, [sp, #24] //load link register

	lsl	 r5, r5, #1 //shift left
	ldr r6, =max_num
	cmp r5, r6 //check last LED
	moveq r5, #1 //if LD7, goto LD0

	mov pc, lr


.data
.align 4

menu_start:
	.ascii "-------------- LED On Duration --------------"
	.byte 0x0D
	.byte 0x0A
	.ascii "1. 100ms    2. 200ms    3. 300ms    4. 400ms"
	.byte 0x0D
	.byte 0x0A
	.ascii "5. 500ms    6. 600ms    7. 700ms    8. 1sec"
	.byte 0x0D
	.byte 0x0A
	.ascii "---------------------------------------------"
	.byte 0x0D
	.byte 0x0A
	.ascii "Select: "
menu_end:
	.space 1
