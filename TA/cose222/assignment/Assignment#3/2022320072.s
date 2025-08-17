
.global __start
.text
.align 4
__start:
 
addi t3, zero, 0 #sets the value of register t3 to 0. 
 
li t2, 31 #oads the immediate value 31 into register t2. 
 
first_loop_s:
 
 
la t0, Input_data 
#load the addresses of arrays Input_data and Output_data into registers t0 and 
t1, respectively. 
la t1, Output_data
 
 
sub t4, t2, t3 #subtracts the value in register t3 from the value in register t2 and stores the result in 
register t4. 
 
second_loop_s:
 
 
lw s0, 0(t0) #load 32-bit words from memory addresses pointed to by t0 and t0 + 4 into registers s0 
and s1. 
 
lw s1, 4(t0) 
 
 
bge s0, s1, no_swap #subtracts the value in register t3 from the value in register t2 and stores the 
result in register t4 
 
 
 
 
#swap the value
 
sw s0, 4(t0) 
 
sw s1, 0(t0) #store the values of s0 and s1 back into memory addresses pointed to by t0 and t0 + 4. 
 
sw s0, 4(t1) 
 
sw s1, 0(t1) #store the swapped values in memory locations pointed to by t1 and t1 + 4. 
 
j increment # jump goes to the increment label, 
 
no_swap:
 
 
sw s0, 0(t1) 
 
sw s1, 4(t1) #instructions store the original values of s0 and s1 into memory locations pointed to by 
t1 and t1 + 4. 
 
increment:
 
addi t0, t0, 4 
 
addi t1, t1, 4 #increment the memory addresses (t0 and t1) and decrease the loop counter (t4). 
 
addi t4, t4, -1 
 
bne t4, zero, second_loop_s #checks if t4 is not equal to zero and jumps back to the j_loop_s label 
to continue the inner loop. 
second_loop_end:
 
 
addi t3, t3, 1 #increments the loop counter t3 by 1. 
 
blt t3, t2, first_loop_s # conditional branch instruction checks if t3 is less than t2 and jumps back to 
the i_loop_s label if true 
 
first_loop_end:
ret 
.data
.align 4
Input_data: 
.word 2, 0, -7, -1, 3, 8, -4, 10
.word -9, -16, 15, 13, 1, 4, -3, 14
.word -8, -10, -15, 6, -13, -5, 9, 12
.word -11, -14, -6, 11, 5, 7, -2, -12
Output_data: .word 0, 0, 0, 0, 0, 0, 0, 0
.word 0, 0, 0, 0, 0, 0, 0, 0
.word 0, 0, 0, 0, 0, 0, 0, 0
.word 0, 0, 0, 0, 0, 0, 0, 0