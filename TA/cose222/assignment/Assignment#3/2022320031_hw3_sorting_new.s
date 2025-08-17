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
.align 4
.globl __start



__start:

  li t4, 32 #total num of elements, will be decreased at the end of each outer loop
  li t3, 31 #total num of elements - 1, immutable
  
outer_loop:
  
  la t0, Input_data
  #load address of the given data
  la t1, Input_data
  
  li t6, 0
  #element counter reset
  #inner loop run, t6가 32이 되면 inner loop 반복 종료 , outer loop 다시 시작 
  

inner_loop:

  addi t1, t1, 4
  ##slli t5, t6, 4
  ##add t1, t5, t0
  #setting current location
  
  lw s0, 0(t1)
  lw s1, 4(t1)
  blt s0, s1, no_swap
  # compare two nums, branch if s0<s1
  
  sw s1, 0(t1)
  sw s0, 4(t1)
  #swap s0 and s1
  
no_swap:
  addi t6, t6, 1
  #increment element counter
  
  bne t6, t3, inner_loop
  #continue the inner loop (t3 is 31)
  
  addi t4, t4, -1
  
  #beq t4, zero, exit_outer
  #continue the outer loop if the was any swap
  
  bne t4, zero, outer_loop
  
  
exit_outer:

  la t0, Input_data
  la t3, Output_data
  li t4, 32
  li t1, 0
  
  copy_loop:
    lw s0, 0(t0)
    sw s0, 0(t3)
    
    addi t0, t0, 4
    addi t3, t3, 4
    addi t4, t4, -1
    bne t4, zero, copy_loop
    
    la t0, Output_data
    j Exit
    
Exit: j Exit
  
  
  
  
