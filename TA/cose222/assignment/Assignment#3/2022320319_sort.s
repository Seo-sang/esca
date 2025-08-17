.globl __start

.text
.align 4

__start:
      la s0, Input_data
      la s1, Output_data
      sub t3, s1, s0 #length of data
      addi t0, s0, 0 #t0=s0
      addi t1, s1, 0 #t1=s1
      j    copy

copy: #input data is copied to output data by loop
      bge t0, s1, main #if t0>=s1 : jump to main (stop loop)
      lw t4, 0(t0)
      sw t4, 0(t1)
      addi t0, t0, 4
      addi t1, t1, 4
      j    copy
      
main: #initialize a0 index 1 and do sort
      li a0, 0
      j    sort
      
sort: #bubble sort
      addi a0, a0, 4
      bge a0, t3, exit #if a0>=t3 : jump to exit and stop program / for(int i=0; i<n; i++)
      li a1, 0 #a1=0 and used for bubble part / int j=0;
      sub a2, t3, a0 #a2=t3-i-1
      addi a2, a2, -1
      j    bubble #call bubble and come back later

bubble:
      bge a1, a2, sort #if a1>=a2 then go back to sort / for(j; j<n-1-i; j++)
      add s0, s1, a1 #s0=s1+a1
      lw t0, 0(s0) #t0=arr[j]
      lw t1, 4(s0) #t1=arr[j+1]
      blt t0, t1, swap #arr[j]<arr[j+1] then swap
      addi a1, a1, 4 #a1=a1+1;
      j    bubble

swap: #swap t0, t1 by using t2 temporary
      addi t2, t0, 0
      addi t0, t1, 0
      addi t1, t2, 0
      sw t0, 0(s0)
      sw t1, 4(s0)
      j    bubble #swap ended and go back to bubble
      
exit:
      li t0, 0x123 #checking program ended properly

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