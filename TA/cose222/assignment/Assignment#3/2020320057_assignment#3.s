.global __start

.text
.align 4

__start:
  la a0, arr
  la a4, result
  sub t2, a4, a0
  srai a1, t2, 2    # how many elements(32 in examples)?

outer_loop:
  addi  a1, a1, -1  # outer loop : repeat as many time as the array size
  blez   a1, end    # end condition : sort every elements
  
  li    a2, 0       # a2 : parameter that used as comparing in inner loop

inner_loop:
  add   a3, a0, a2  # a3 : temporary parameter
  lw    t0, 0(a3)   
  
  addi  a3, a3, 4
  lw    t1, 0(a3)   # t0, t1 : neighboring numbers that we want to compare
  
  bge   t0, t1, stop_swap  #if t0>=t1 : don't need to swap because this is descending order sort
  
  sw    t0, 0(a3)          #else : swap t0 and t1
  sw    t1, -4(a3)         #       using sw with negative immediate

stop_swap:
  addi  a2, a2, 4          # when end swap, increase a2 so move next numbers
  li    t2, 124            # for ending one outer_loop, we need to calculate by comparing a2 and t2(=124).
  blt   a2, t2, inner_loop # The reason 124 is we should avoid comparing last element.
                           # Because when it happens, t1 can reach another data
  
  j outer_loop             # If add a2+4, move next outer_loop
  
end:
  la    a0, arr            # When we finish sort, save outcomes to result array.
  la    a4, result
  li    a2, 128
copy_loop:                 # So load address, save it one by one as we did last assignment.
  lw    t0, 0(a0)
  sw    t0, 0(a4)
  addi  a0, a0, 4
  addi  a4, a4, 4
  addi  a2, a2, -4
  bnez  a2, copy_loop
  
halt:                      # For ending the program.
  j halt
  

.data
.align 4
Input_data: 
arr: .word 2, 0, -7, -1, 3, 8, -4, 10
      .word -9, -16, 15, 13, 1, 4, -3, 14
      .word -8, -10, -15, 6, -13, -5, 9, 12
      .word -11, -14, -6, 11, 5, 7, -2, -12

Output_data: 
result:  .word 0, 0, 0, 0, 0, 0, 0, 0
          .word 0, 0, 0, 0, 0, 0, 0, 0
          .word 0, 0, 0, 0, 0, 0, 0, 0
          .word 0, 0, 0, 0, 0, 0, 0, 0  