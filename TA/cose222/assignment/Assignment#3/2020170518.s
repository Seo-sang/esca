
.globl __start
.text
.align 4
__start:
 
 la t0, Input_data
 la t1, Output_data
 li t2, 31
 mv s0, t0
 
 outer_loop:
 li t4, 0
 
 inner_loop:
 lw t5, 0(s0)
 lw t6, 4(s0)
 
 bge t5, t6, no_swap
 
 sw t5, 4(s0)
 sw t6, 0(s0)
 
 li t4, 1
 
 no_swap:
 addi s0, s0, 4
 addi t2, t2, -1
 bnez t2, inner_loop
 beqz t4, sorted
 li t4, 0
 li t2, 31
 mv s0, t0
 bnez t2, outer_loop
 
 sorted:
 li s1, 32
 
 copy_loop:
 lw s2, 0(t0)
 sw s2, 0(t1)
 addi s1, s1, -1
 addi t0, t0, 4
 addi t1, t1, 4
 bnez s1, copy_loop
 
 
 
 
 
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
