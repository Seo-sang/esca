

.globl __start

.text
.align 4

__start:

        la   t0, Input_data      # load Input_data address to t0(auipc addi)
	la   t1, Output_data     # load Output_data address to t1(auipc addi)
	li   t2, 31              # set t2 to 31(total amount of data - 1)
        li   t3, 31              # set t3 to 31(used for compare in output instruction)

sorting:
	lw   s0, 0(t0)    # load word(32bit) t0 to s0
        lw   s1, 4(t0)    # load next word from t0 + 4 to s1
        blt  s0, s1, shift# if s0 < s1 do shift instruction        
        addi t0, t0, 4    # move the array pointer by one element	
        addi t2, t2, -1   # decrease the total amount of data left to be sorted
        beq  t2, zero, output  # if t2==0 sorting complete do output instruction(write to output_data)
        
	j    sorting      # jump back to sorting(loop)

shift:
        sw   s0, 4(t0)    # set t0[k] as value of s0
        sw   s1, 0(t0)    # set t0[k+1] as value of s1 = shifting the two value
        la   t0, Input_data      # set t0 to start of Input_data again
	li   t2, 31              # set t2 back to 31(total amount of data -1)
        j    sorting      # jump back to sorting(main loop)
        
        
output:
        lw   s0, 0(t0)      # reading the array from the back input_data  
        sw   s0, 124(t1)      # writing the array from the back output_data
        beq  t2, t3, loop # ends writing since the copy is complete
        addi t0, t0, -4     # moving the array pointer down by 1 element k -> k-1
        addi t1, t1, -4     # moving the array pointer down by 1 element k -> k-1
        addi t2, t2, 1      # written element += 1
        
        j output            # jump back to output(write loop)
	


loop:  
        nop	              # just an example pseudo code
        la   t0, Input_data      # load Input_data address to t0(auipc addi)
	la   t1, Output_data  # load Output_data address to t1(auipc addi)  
        j loop              # infinite loop
        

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
