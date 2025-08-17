.globl __start

.text
.align 4

__start:
        addi t2, zero, 0    #initialize sorted element,t2=0
        li t3, 31           #load immediate value 31(outer loop count) to t3     

outer_loop:
        la t0, Input_data    #load the address of Input_data to t0
        la t1, Output_data   #load the address of Output_data to t1
        sub t4, t3, t2       #inner loop count(t4) = inner loop count(t3) - sorted element(t2)

inner_loop:
        lw s0, 0(t0)    #load Input_data to s0
        lw s1, 4(t0)    #load 0uput_data to s1

        bge s0, s1, no_swap    #if s0 >= s1, enter no_swap

swap:
        sw s0, 4(t0)    #store value in s0 to Input_data(t0)
        sw s1, 0(t0)    #store value in s1 to Input_data(t0)
        sw s0, 4(t1)    #store value in s0 to Ouput_data(t1)
        sw s1, 0(t1)    #store value in s1 to Output_data(t1)
        j skip          #enter skip section
        
no_swap:
        sw s0, 0(t1)    #store value in s0 to Output_data(t1)
        sw s1, 4(t1)    #store value in s1 to Output_data(t1)
      
skip:
        addi t0, t0, 4              #Input_data(t0) increment by 4
        addi t1, t1, 4              #Output_data(t1) increment by 4
        addi t4, t4, -1             #inner loop count(t4) decrement by 1
        bne t4, zero, inner_loop    #if t4 != 0, enter inner_loop
        
inner_end:
        addi t2, t2, 1              #sorted element(t2) increment by 1
        blt t2, t3, outer_loop      #if t2 < t3, enter outer loop
               
done:
        ret    #return the value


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