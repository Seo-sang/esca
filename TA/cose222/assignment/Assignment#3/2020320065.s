
.globl __start
.text
.align 4
__start:
    
    la t0, Input_data 
    # Store the address of the first value of Input_data in t0
    
    la t1, Output_data 
    # Store the address of the first value of Output_data in t0
    
    li a0, 32 
    # Store the total number of values in a0
    my_loop1:
    li t3, 0 
    # Store 0 in t3. If swap occurs when sorting, then 1 or 0 
    mv t2, t0 
    # Copy the address value of t0 to t2
    addi s0, t0, 28 
    # Address of the last value in a line 4*7 =28 
    li a1, 8 
    # Number of one line values to copy after sorting is complete
my_loop2:
    lw t4, 0(t2) 
    # Store the value in t2 + 0 in t4
    lw t5, 4(t2) 
    # Store the value in t2 + 4 in t5
    bge t4, t5, no_swap 
    # Go to no_swap, if t4 is less than t5
    sw t4, 4(t2) 
    # Swap
    sw t5, 0(t2) 
    # Swap
    li t3, 1 
    # Store 1 in t3 because swap occurred
no_swap:
    addi t2, t2, 4 
    # Add 4 to t2
    bne s0, t2, my_loop2 # Go to my_loop2 if t2 equals s0 which is the address of the end value of row, 
    beq t3, zero, copy 
    # Go to 'copy' when one line is fully aligned => t3 = 0
    j my_loop1 
    # Jump to my_loop1 if small value moved to right
copy: 
    #Copy the value to Output_data when the alignment of a line is complete
    lw s1, 0(t0) 
    # Store the value of t0 + 0 address to s1
    sw s1, 0(t1) 
    # Store the value of s1 in t1 + 0 address
    addi a1, a1, -1 
    # add -1 to a1
    beq a1, zero, next_row # Go to next_row if all values are copied
    addi t0, t0, 4 
    # Plus 4 to t0 to move on to the next address
    addi t1, t1, 4 
    # Plus 4 to t1 to move on to the next address
    
    j copy 
    # Jump to copy
next_row:
    addi a0, a0, -8 
    # Exclude the number of sorted values from the total number
    
    beq a0, zero, finish 
    # Go to finish if all values are aligned
    addi t0, t0 4 
    # Move to the address of the first value in the next line of Input_data by adding 4
    
    addi t1, t1 4 
    # Move to the address of the first value in the next line of Output_data by adding 4
    j my_loop1 
    # Jump to My_loop1
finish: 
    # Finish the code
    j finish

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