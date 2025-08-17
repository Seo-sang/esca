# cose222 computer architecture assignment3
# 2019160331 이시혁

.globl __start

.text
.align 4

__start:
        la t0, Input_data
        la t1, Output_data
        
        li t2, 32 # number of words
        
# copy data from Input_data to Output_data

        li t3, 0 # count
        
copy_loop:
        slli t3, t3, 2
        add t4, t0, t3 # t4 : addr of input[count]
        add t5, t1, t3 # t5 : addr of output[count]
        srai t3, t3, 2
        
        
        lw s0, 0(t4) # load input data
        sw s0, 0(t5) # save @ output data
        
        addi t3, t3, 1 # i++
        blt t3, t2, copy_loop # if(i<32)
        
# bubble sort algorithm

        li t3, 0 # outer count i
        
sort_outer_loop:
        addi t4, t3, 1 # inner count j=i+1
        
sort_inner_loop:
        slli t3, t3, 2
        add t5, t1, t3  # t5 : addr of arr[i]
        srai t3, t3, 2
        
        slli t4, t4, 2
        add t6, t1, t4  # t6 : addr of arr[j]
        srai t4, t4, 2
        
        lw s0, 0(t5) # s0 : arr[i]
        lw s1, 0(t6) # s1 : arr[j]
        
        bge s0, s1, no_swap # s0 >= s1 : no_swap
        
        sw s0, 0(t6)
        sw s1, 0(t5)
        
no_swap:
        addi t4, t4, 1 # j++
        blt t4, t2, sort_inner_loop # if(j<32)
        
        addi t3, t3, 1 # i++
        blt t3, t2, sort_outer_loop # if(i<32)
        
                       
.data
.align 4
Input_data:  .word 2, 0, -7, -1, 3, 8, -4, 10
             .word -9, -16, 15, 13, 1, 4, -3, 14
             .word -8, -10, -15, 6, -13, -5, 9, 12
             .word -11, -14, -6, 11, 5, 7, -2, -12
             
Output_data: .word 0, 0, 0, 0, 0, 0, 0, 0
             .word 0, 0, 0, 0, 0, 0, 0, 0
             .word 0, 0, 0, 0, 0, 0, 0, 0
             .word 0, 0, 0, 0, 0, 0, 0, 0

