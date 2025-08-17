.globl __start

.text
.align 4

__start:
        
        la t0, Input_data  # t0: the address of Input_data
        la t1, Output_data  # t1: the address of Output_data is stored in t1
        sub t2, t1, t0
        srai t2, t2, 2  #t2: the number of values that should be iterated

selection_sort:
        beq t2, zero, exit1  # exit condition of outer loop

        mv t3, t0  # t3: address of number being checked in for_loop
        mv t4, t0  # t4: address of the current maximum value
        lw s0, 0(t0)  # s0: value of the 1st index, s0 will keep track of the maximum value
        
        for_loop:
                lw s1, 0(t3)  # s1: current value which will be compared with s0
                ble s1, s0, skip  # if s1 is bigger than s0, update s0 to s1
                mv s0, s1  # update maximum value
                mv t4, t3  # update address of maximum value
                
                skip:
                addi t3, t3, 4  # increase index by 1
                sub t6, t3, t0  
                srai t6, t6, 2  # t6: current index
                beq t6, t2, skip2  # if one iteration is over
                j for_loop
                
        skip2:
        lw t5, 0(t0)  # t5: temp used for swap process
        sw s0, 0(t0)  # move the maximum value to the front of the memory
        sw t5, 0(t4)  # swap process
                
        addi t2, t2, -1  # numbers to itertate deacreases by 1 
        addi t0, t0, 4  # start address of iteration moves to the next word
        j selection_sort
                
exit1:
  la t0, Input_data  # initialize t0 to the start address of data
  mv s2, zero  # s2: index of data being copied
  sub t2, t1, t0  
  srai t2, t2, 2  # t2: number of words that have to be copied
  copy:
    lw s3, 0(t0)  # load the word in Input_data
    sw s3, 0(t1)  # and copy it to Ouput_data
    addi t0, t0, 4  # move to the address of the next word of Input_data
    addi t1, t1, 4  # move to the address of the next word of Output_data
    addi s2, s2, 1  # increase the index by 1
    beq s2, t2, exit  # exit loop if all words in Input_data is copied to Output_data
    j copy

exit:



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
