  #cose222 Computer Architecture
  #2021170413 LIM JANGHO
  #Bubble Sort in RISC_V Assembly Code

.globl __start

.text
.align 4

__start:

              la    t0, Input_data      #input_data address load     not change
              la    t1, Output_data     #output_data address load    not change
           
threshold:
              addi  t3, t0, 0           #copy t0 value    this value will be change
              addi  t4, t1, 0           #copy t1 value    this value will be change
              

loop_time:
              sub   t2, t4, t0          #determine how many time loop executed?
              srai  t2, t2, 2
              addi  t2, t2, -1          #looptime. 31 30 29,,,
              beq   t2, zero, stop      #if looptime is zero, it's stop

   
sorted:                                 #It is bubble sort algorithm
             
              lw    s0, 0(t3)           #load two elements
              lw    s1, 4(t3)           #load two elements
              bgt   s0, s1, change_thr  #compare two elements. if so is bigger, Not change
                  
              addi  s2, s0, 0           #change two value
              addi  s0, s1, 0           
              addi  s1, s2, 0           #using temporaly cell

              sw    s0, 0(t3)           #saved changed values
              sw    s1, 4(t3)
              
change_thr:                            
              addi  t3, t3, 4          #shift pointing address. 
              addi  t2, t2, -1         #reduce 1 on loop time.
              beq   t2, zero, saved    #if loop time is done,saved sorted value.
              j     sorted             #not done, excute sorted again.
              
saved:                                 
              sw    s1, 124(t4)        #saved s1 value to output's last cell 
              addi  t4, t4, -4         #change t4 value for next save
              addi  t3, t0, 0          #reset t3 on t0 for new sort
              
              j     loop_time          
              
stop:
              sw    s0, 124(t4)        #save for first data
              li    t0, 0x12345678     #finished signal
              j     stop               #infinity loop
              
.data
.align 4
Input_data:   .word 2, 0, -7, -1, 3, 8, -4, 10
              .word -9, -16, 15, 13, 1, 4, -3, 14
              .word -8, -10, -15, 6, -13, -5, 9, 12
              .word -11, -14, -6, 11, 5, 7, -2, -12
Output_data:  .word 0, 0, 0, 0, 0, 0, 0, 0
              .word 0, 0, 0, 0, 0, 0, 0, 0
              .word 0, 0, 0, 0, 0, 0, 0, 0
              .word 0, 0, 0, 0, 0, 0, 0, 0