.global __start

.text
.align 4                          #align to 4-byte boundary for proper memory access

__start:

        addi t3, zero, 0          #initialize number of sorted elements
        li t2, 31                 #counter for outer(i) loop
        
i_loop_s:
        
        la t0, Input_data         #load address of Input_data into t0     
	la t1, Output_data        #load address of Output_data into t1
        sub t4, t2, t3            #inner(j) loop count = outer(i) loop count - number of sorted elements
        
j_loop_s:
      
        lw s0, 0(t0)              #load word at address 0(t0) into s0
        lw s1, 4(t0)              #load word at address 4(t0) into s1
        
        bge s0, s1, no_swap       #if s0 => s1, continue no_swap
        
        #swap the numbers
        sw s0, 4(t0)              #store word in s0 into address 4(t0) in Input_data
        sw s1, 0(t0)              #store word in s1 into address 0(t0) in Input_data
        sw s0, 4(t1)              #store word in s0 into address 4(t1) in Output_data
        sw s1, 0(t1)              #store word in s1 into address 0(t1) in Output_data
        j  increment              #continue increment
          
no_swap:
        #store value without swapping
        sw s0, 0(t1)              #store word in s0 into address 0(t1) in Input_data
        sw s1, 4(t1)              #store word in s1 into address 4(t1) in Input_data
        
increment:
        addi t0, t0, 4            #increase address to next value in Input_data
        addi t1, t1, 4            #increase address to next value in Output_data
        addi t4, t4, -1           #decrement of t4(inner loop count) by 1
        bne t4, zero, j_loop_s    #if t4 != 0, continue j_loop_s

j_loop_end:
        
        addi t3, t3, 1            #increase number of sorted elements
        blt t3, t2, i_loop_s      #if t3 < t2, continue i_loop_s
        
i_loop_end:

ret                               #return from subroutine

.data
.align 4	                  #align to 4-byte boundary for proper memory access
Input_data:	.word	2, 0, -7, -1, 3, 8, -4, 10
		.word	-9, -16, 15, 13, 1, 4, -3, 14
		.word	-8, -10, -15, 6, -13, -5, 9, 12
		.word	-11, -14, -6, 11, 5, 7, -2, -12

Output_data:	.word	0, 0, 0, 0, 0, 0, 0, 0
		.word	0, 0, 0, 0, 0, 0, 0, 0
		.word	0, 0, 0, 0, 0, 0, 0, 0
		.word	0, 0, 0, 0, 0, 0, 0, 0