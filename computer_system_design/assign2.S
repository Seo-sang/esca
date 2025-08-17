// ------------------------------------------
//  Author: Prof. Taeweon Suh
//          Computer Science & Engineering
//          College of Informatics, Korea Univ.
//  Date:   March 29, 2020
// ------------------------------------------

#define csd_LED_ADDR 0x41200000

.extern csd_main

.global main
main:
	ldr r0, =Input_data
	ldr r1, =Output_data
	mov r2, r0
	mov r3, r1

loop:
	mov r4, r2 //r4 is pivot
	add r5, r4, #4 //search starting point
	cmp r5, r1
	beq _exit //Is end?
	bl	select
	add r2, r2, #4 //next starting point
	add r3, r3, #4 //store address
	b loop

select:
	ldr r6, [r4], #0 //load data
	ldr r7, [r5], #0 //load data
	cmp r6, r7 //compare
	//swap
	movgt r4, r5
	add r5, r5, #4 //increase addr
	cmp r5, r1
	bne select //is finish?
	ldr r6, [r4], #0 //load data
	str r6, [r3], #0 //store data
	ldr r6, [r2], #0 //load data
	str r6, [r4], #0 //store data
	mov pc, lr

_exit:
	ldr r6, [r4], #0
	str r6, [r3], #0

forever:
	nop
	b forever



.data
.align 4

Input_data:		.word	2, 0, -7, -1, 3, 8, -4, 10
				.word	-9, -16, 15, 13, 1, 4, -3, 14
				.word	-8, -10, -15, 6, -13, -5, 9, 12
				.word	-11, -14, -6, 11, 5, 7, -2, -12

Output_data:	.word	0, 0, 0, 0, 0, 0, 0, 0
				.word	0, 0, 0, 0, 0, 0, 0, 0
				.word	0, 0, 0, 0, 0, 0, 0, 0
				.word	0, 0, 0, 0, 0, 0, 0, 0
