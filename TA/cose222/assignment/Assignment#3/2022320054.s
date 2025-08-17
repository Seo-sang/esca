.data
.align 4
Input_data: .word 2, 0, -7, -1, 3, 8, -4, 10
 
.word -9, -16, 15, 13, 1, 4, -3, 14
 
.word -8, -10, -15, 6, -13, -5, 9, 12
 
.word -11, -14, -6, 11, 5, 7, -2, -12
Output_data: .word 0, 0, 0, 0, 0, 0, 0, 0
 
.word 0, 0, 0, 0, 0, 0, 0, 0
 
.word 0, 0, 0, 0, 0, 0, 0, 0
 
.word 0, 0, 0, 0, 0, 0, 0, 0

.text
.globl __start
__start:
la t0, Input_data
la t1, Output_data
la t3, Output_data
addi t3, t3, -4

loo1:
la t2, Input_data
j loop2

loop2:
lw s0, 0(t2)
lw s1, 4(t2)
blt s1, s0, L1
addi t2, t2, 4
beq t2, t3, save
j loop2

L1:
sw s0, 4(t2)
sw s1, 0(t2)
j loop2

save:
addi t3, t3, -4
sw s1, 0(t1)
addi t1, t1, 4
beq t0, t3, exit
j loop1

exit:
sw s0, 0(t1)
j exit