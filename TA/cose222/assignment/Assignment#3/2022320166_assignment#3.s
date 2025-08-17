.globl __start

.text
.align 4

__start:
  li t0, 0    #t0 holds the row index (0 to 3)
  li t1, 8    #t1 holds the column index (0 to 7)
  
outer_loop:
  li t2, 0   #reset the swap flag t2 to zero
  li t3, 0   #initialize the column index t3 to zero
  
inner_loop:
  la a0, Input_data
  add a0, a0, t0  #calculate the address of the current row
  add a0, a0, t3  #calculate the address of the current element
  lw t4, 0(a0)    #load Input_data[t0][t3]
  addi a0, a0, 4  #move to the next element
  lw t5, 0(a0)    #load Input_data[t0][t3+4]
  
  bge t4, t5, no_swap  #compare t4 and t5 (Input_data[t0] and Input_data[t0][t3+4]
  #swap Input_data[t0][t3] and Input_data[t0][t3+4] if needed
  sw t5, 0(a0)    #store t5 in Input_data[t0][t3+4]
  sw t4, -4(a0)   #store t4 in Input_data[t0][t3]
  li t2, 1        #set the swap flag to 1
  
no_swap:
  addi t3, t3, 4  #increase the column index
  bge  t3, t1, inner_loop  #check if we reached the end of the row
  j inner_loop
  beqz t2, done   #check if we made any swaps in this pass
  addi t0, t0, 4  #increase the row index
  j outer_loop

done:
  li a7, 10
  ecall      #terminate the program

.data
.align 4
Input_data:
  .word 2, 0, -7, -1, 8, -4, 10
  .word -9, -16, 15, 13, 1, 4, -3, 14
  .word -8, -10, -15, 6, -13, -5, 9, 12
  .word -11, -14, -6, 11, 5, 7, -2, -12
Outpu_data:
  .word 0, 0, 0, 0, 0, 0, 0, 0
  .word 0, 0, 0, 0, 0, 0, 0, 0
  .word 0, 0, 0, 0, 0, 0, 0, 0
  .word 0, 0, 0, 0, 0, 0, 0, 0
  