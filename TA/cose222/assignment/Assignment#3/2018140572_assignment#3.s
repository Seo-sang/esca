
.globl __start

.text
.align 4

__start:                      # process of insertion sort

        la   t0, Input_data   # load address from Input_data
	la   t1, Output_data  # load address from Output_data
	sub  t2, t1, t0       # get diiference between address of Input_data and Output_data
        addi a0, x0, 4        # j = 1 (4 bit -> 1 word)
        lw   tp, 0(t0)        # get 0st data from Input_data
        sw   tp, 0(t1)        # store that data into Output_data
        addi gp, x0, 0        # initialize k value to 0 in gp

copy_loop:                       # process of copy value from Input_data to Output_data
        addi gp, gp, 4           # k = k+1
        beq  gp, t2, first_loop  # if k = n -> go to first_loop 
        add  t3, gp, t0          # add k value to address of Input_data(t0)
        lw   tp, 0(t3)           # load value from Input_data
        add  t3, gp, t1          # add k value to address of Output_data(t1)
        sw   tp, 0(t3)           # store data into Output_data
        j    copy_loop           # go to copy_loop

first_loop:                   # process of choosing pivot value(jth element)
        addi a0, a0, 4        # j = j+1
        beq  a0, t2, end      # if (j=n) then go to end -> j = 1 to n-1
        add  t3, a0, t1       # add j at address of Output_data(t1)
	lw   s1, 0(t3)        # get jth integer from Input_data
        addi a1, a0, -4       # i = j-1
        add  t3, a1, t1       # add i at address of Output_data(t1)
	lw   s0, 0(t3)        # get ith integer from Input_data to compare with jth integer
        
second_loop:                    # process of finding location of pivot value
        addi t3, zero, -4       # store -1 in t3(tmp data)
        bge  t3, a1, myself     # if (i<= -1) go to myself
        bge  s0, s1, myself     # if (ith integer >= jth integer) go to myself
        addi a2, a1, 4          # m <- i+1
        add  t3, a2, t1         # add m at address of Output_data(t1)
        sw   s0, 0(t3)          # copy ith integer and store it into (m=i+1)th place
	addi a1, a1, -4         # i = i-1
        add  t3, a1, t1         # add i at address of Output_data(t1)
        lw   s0, 0(t3)          # get ith data from Output_data
        j    second_loop        # go to second_loop
myself:                         # remaining part of first_loop
        addi a3, a1, 4          # store i+1 value in temporary location(a3)
        add  t3, a3, t1         # add (i+1) at address of Output_data(t1)
        sw   s1, 0(t3)          # store jth value in (i+1)th place
	j    first_loop         # go to first_loop
end:
        ebreak                  # end process

.data
.align 4
Input_data:    .word  2, 0, -7, -1, 3, 8, -4, 10 
               .word  -9, -16, 15, 13, 1, 4, -3, 14
               .word  -8, -10, -15, 6, -13, -5, 9, 12
               .word  -11, -14, -6, 11, 5, 7, -2, -12
               
Output_data:   .word  0, 0, 0, 0, 0, 0, 0, 0
               .word  0, 0, 0, 0, 0, 0, 0, 0
               .word  0, 0, 0, 0, 0, 0, 0, 0
               .word  0, 0, 0, 0, 0, 0, 0, 0 
