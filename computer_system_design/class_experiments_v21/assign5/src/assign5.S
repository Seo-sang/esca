// ------------------------------------------
//  Author: Prof. Taeweon Suh
//          Computer Science & Engineering
//          College of Informatics, Korea Univ.
//  Date:   March 29, 2020
// ------------------------------------------

#include "debugger.S"

#define csd_LED_ADDR 0x41200000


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
	beq exit_process //Is end?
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

	DEBUGGER

	mov pc, lr

exit_process:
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

Print_data_start:	.ascii	"-------------------------------------------------------------------------"
					.byte 	0x0D
					.byte	0x0A
					.ascii	"r0 = 0x"
Print_r0:
					.ascii	", r1 = 0x"
Print_r1:
					.ascii	", r2 = 0x"
Print_r2:
					.ascii	", r3 = 0x"
Print_r3:
					.byte 	0x0D
					.byte	0x0A
					.ascii	"r4 = 0x"
Print_r4:
					.ascii	", r5 = 0x"
Print_r5:
					.ascii	", r6 = 0x"
Print_r6:
					.ascii	", r7 = 0x"
Print_r7:
					.byte 	0x0D
					.byte	0x0A
					.ascii	"r8 = 0x"
Print_r8:
					.ascii	", r9 = 0x"
Print_r9:
					.ascii	", r10 = 0x"
Print_r10:
					.ascii	", r11 = 0x"
Print_r11:
					.byte 	0x0D
					.byte	0x0A
					.ascii	"r12 = 0x"
Print_r12:
					.ascii	", r13 = 0x"
Print_r13:
					.ascii	", r14 = 0x"
Print_r14:
					.ascii	", r15 = 0x"
Print_r15:

					.byte 	0x0D
					.byte	0x0A
					.ascii	"cpsr = "
Print_nzcv:
					.ascii	", IF, ARM mode, current mode = "
Print_mode:
					.ascii	" ( =0x"
Print_cpsr:
					.ascii	")"
					.byte	0x0D
					.byte	0x0A
					.ascii	"-------------------------------------------------------------------------"
					.byte 	0x0D
					.byte	0x0A
Print_data_end:
