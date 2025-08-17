# Bubble sort algorithm
# Writer : Joonhyuk Kang

.globl __start
.text
.align 4

__start:

    # load the base address of the input data to register a0
    la a0, Input_data
    # load the base address of the output data to register a1
    la a1, Output_data

    # initialize outer loop counter
    li t0, 32
    # initialize copy loop counter
    li s1, 32

outer_loop:
    # outer loop condition statement
    beq t0, zero, copy_loop
    # initialize the inner loop counter
    li t1, 0

inner_loop:
    # number of iteration
    addi t2, t1, 1
    # inner loop condition statement
    beq t2, t0, outer_loop_end

    # t3, t4 register stores address of current and next element
    slli t3, t1, 2
    slli t4, t2, 2
    
    add t3, t3, a0
    add t4, t4, a0
    
    # t5, t6 register stores value of current and next element
    lw t5, 0(t3)
    lw t6, 0(t4)

    # if current element is smaller than next element, swap them
    blt t5, t6, swap

next_iteration:
    # increment loop counter
    addi t1, t1, 1
    j inner_loop

outer_loop_end:
    # decrement loop counter
    addi t0, t0, -1
    j outer_loop

copy_loop:
    # copy input array to output array
    lw s0, 0(a0)
    sw s0, 0(a1)
    addi a0, a0, 4
    addi a1, a1, 4
    addi s1, s1, -1
    beq s1, zero, end_loop
    j copy_loop
  

swap:
    # swap two elements in the input data
    sw t6, 0(t3)
    sw t5, 0(t4)
    j next_iteration

end_loop:
    # end loop
    j end_loop


.data

Input_data: .word 2, 0, -7, -1, 3, 8, -4, 10
            .word -9, -16, 15, 13, 1, 4, -3, 14
            .word -8, -10, -15, 6, -13, -5, 9, 12
            .word -11, -14, -6, 11, 5, 7, -2, -12
            
Output_data: .word 0, 0, 0, 0, 0, 0, 0, 0
             .word 0, 0, 0, 0, 0, 0, 0, 0
             .word 0, 0, 0, 0, 0, 0, 0, 0
             .word 0, 0, 0, 0, 0, 0, 0, 0

zero: .word 0