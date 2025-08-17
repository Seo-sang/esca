// ------------------------------------------
//  Author: Prof. Taeweon Suh
//          Computer Science & Engineering
//          College of Informatics, Korea Univ.
//  Date:   March 29, 2020
// ------------------------------------------

#define csd_LED_ADDR 0x41200000
#define max_num		 0x100

.extern csd_main

.global main
main:
	ldr r0, =csd_LED_ADDR //r0 is base address of LED
	ldr sp, =stack
	mov r1, #1 //init LED


loop:
	strb r1, [r0] //led on
	str r0, [sp] //store base address
	str r1, [sp, #4] //store current LED
	str r2, [sp, #8] //store max_num

	bl csd_main //delay

	ldr r0, [sp] //load base address
	ldr r1, [sp, #4] //load current LED

	lsl	 r1, r1, #1 //shift left
	ldr r2, =max_num
	cmp r1, r2 //check last LED
	moveq r1, #1 //if LD7, goto LD0
	b loop

forever:
	nop
	b forever



.data
.align 4

stack:
	.space 1024
