.globl __start

.text
.align 4

__start:
    # Load the address of Input_data, Output_data into a register
    la t0, Input_data
    la t1, Output_data
    
    li t2, 32 # Total number of elements
    mv t3, t2 # Initialize copy loop iterator

copy_loop:
    # Copying Input_data to Output_data
    lw a0, 0(t0)       # Load word from Input_data
    sw a0, 0(t1)       # Store word to Output_data

    addi t0, t0, 4     # Move to the next element in Input_data
    addi t1, t1, 4     # Move to the next position in Output_data
    
    addi t3, t3, -1    # Decrement copy loop iterator
    bgez t3, copy_loop # If copy loop iterator is non-negative, continue copying

bubble_sort:
    la t1, Output_data # Reset register to the address of Output_data

outer_loop:
    mv t4, t2 # Initialize inner loop iterator

inner_loop:
    lw a0, 0(t1)     # Load word from Output_data
    lw a1, 4(t1)     # Load next word from Output_data

    blt a0, a1, swap # If a1 > a0, jump to swap

continue_loop:
    addi t1, t1, 4      # Move to next element
    addi t4, t4, -1     # Decrement inner loop iterator by 1
    bgez t4, inner_loop # If inner loop iterator is non-negative, continue loop

    addi t2, t2, -1         # Decrement outer loop iterator by 1
    la t1, Output_data      # Resetregister to the address of Output_data
    bgez t2, outer_loop     # If outer loop iterator is non-negative, continue loop

end:
    j end                   # Infinite loop for stop execution

swap:
    # Swapping datas
    sw a1, 0(t1) 
    sw a0, 4(t1)
    
    j continue_loop # Jump back to continue inner loop


.data
.align 4
Input_data:
    .word 2, 0, -7, -1, 3, 8, -4, 10
    .word -9, -16, 15, 13, 1, 4, -3, 14
    .word -8, -10, -15, 6, -13, -5, 9, 12
    .word -11, -14, -6, 11, 5, 7, -2, -12

Output_data:
    .word 1, 2, 3, 4, 0, 0, 0, 0
    .word 0, 0, 0, 0, 0, 0, 0, 0
    .word 0, 0, 0, 0, 0, 0, 0, 0
    .word 0, 0, 0, 0, 0, 0, 0, 0