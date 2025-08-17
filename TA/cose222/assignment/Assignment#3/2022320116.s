
.globl __start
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
__start:
# Load the address of Input_data into a register
la a0, Input_data
# Load the address of Output_data into a register
la a1, Output_data
# Outer loop to iterate through each element
li t0, 31 
# 31 elements to sort
outer_loop:
la a0, Input_data
li t1, 0 
# Initialize a flag for swaps
li t2, 0 
# Initialize inner loop counter
# Inner loop to compare and swap adjacent elements
inner_loop:
lw t3, 0(a0) 
# Load the current element
lw t4, 4(a0) 
# Load the next element
bge t3, t4, no_swap # If t3 >= t4, no swap needed
# Swap t3 and t4
sw t3, 4(a0)
sw t4, 0(a0)
li t1, 1 
# Set the swap flag
no_swap:
addi a0, a0, 4 
# Move to the next pair of elements
addi t2, t2, 1 
# Increment inner loop counter
blt t2, t0, inner_loop # Continue inner loop if not finished
# Check if any swaps were made in this pass
beq t1,zero sorted 
# If no swaps were made, the list is sorted
# Reset the inner loop counter and continue the outer loop
li t2, 0
j outer_loop
sorted:
# Copy the sorted data to the Output_data section
la a0, Input_data
la a1, Output_data
li t2, 32
copy_loop:
lw t3, 0(a0)
sw t3, 0(a1)
addi a0, a0, 4
addi a1, a1, 4
addi t2, t2, -1
bne t2,zero copy_loop
# Exit the program
j end
end: