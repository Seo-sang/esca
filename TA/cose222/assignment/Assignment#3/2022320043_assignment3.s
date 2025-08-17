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

.globl _start
.text

_start:

    # Load array addresses
    la a0, Input_data
    la a1, Output_data

    # Load array sizes (32 elements)
    li a2, 32

outer_loop:
    # Reset the inner loop flag
    li t0, 0

    # Load the a1 address
    la a3, Output_data

inner_loop:
    # Load elements from both arrays
    lw t1, 0(a0)    # Load element from Input_data
    lw t2, 0(a3)    # Load element from Output_data

    # Compare the elements
    bge t1, t2, no_swap  # If a1 >= a2, no need to swap

    # Swap elements
    sw t1, 0(a3)    # Store a1 in Output_data
    sw t2, 0(a0)    # Store a2 in Input_data

    no_swap:
    # Update array addresses
    addi a0, a0, 4  # Increment Input_data pointer
    addi a3, a3, 4  # Increment Output_data pointer

    # Update inner loop counter
    addi t0, t0, 1

    # Check if inner loop is done
    beq t0, a2, inner_done

    # Continue inner loop
    j inner_loop

inner_done:
    # Update array addresses for the next pass
    la a0, Input_data
    la a1, Output_data

    # Update outer loop counter
    addi a2, a2, -1

    # Check if outer loop is done
    beqz a2, done

    # Continue outer loop
    j outer_loop

done:
    # Exit program
    li a7, 10    # Exit system call code
    ecall
