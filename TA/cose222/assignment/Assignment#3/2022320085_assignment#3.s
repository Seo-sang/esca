.globl __start

.text
.align 4

#I used bubble sort algorithm.
__start:

  la t0, Input_data #load the address of input_data
  la t1, Output_data #load the address of output_data
  sub t2, t1, t0 #t2 <= t1-t0 (for calculate the length of input_data)
  srai t2, t2, 2 #divide t2 by 4 => length of input_data
  addi t3, t2, -1 #t3: parameter i = t2-1
  
  mv t5, t0 #t5: point current position
  
loop1:

  ble t3, zero, end1 # if (i<=0) exit the loop1
  mv t4, zero #t4: parameter j=0
  
loop2:
  bge t4, t3, end2 #if (j>=i) exit the loop2
  slli t6, t4, 2 # t6 = t4 * 4 (for update t5)
  add t5, t0, t6 #update t5 (address of input_data + j*4)
  lw s0, 0(t5) #load the first data (current position)
  lw s1, 4(t5) #load the second data
  bge s0, s1, notchange #if (first data >= second data) don't change the position of data
  #if first data is smaller then second data, exchange the value
  sw s0, 4(t5) #exchange the values (store first data in second position)
  sw s1, 0(t5) #exchange the values (store second data in first position)

notchange:
  addi t4, t4, 1 #update parameter j (j++)
  j loop2 #repeat the loop2 (jump to loop2)
  
end2:
  addi t3, t3, -1 #update parameter i (i--)
  j loop1 #repeat the loop1 (jump to loop1)

end1:

#copy input_data to output_data
copy:
  #repeat the loop for len(input_data)
  ble t2, zero, end #if (t2<=0) exit the 'copy' loop
  lw s0, 0(t0) #load input_data to s0
  sw s0, 0(t1) #store the value in s0 to output_data
  addi t0, t0, 4 #input_data address +4
  addi t1, t1, 4 #output_data address +4
  addi t2, t2, -1 #update parameter t2--
  
  j copy #repeat the 'copy'loop

end:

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
