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

.text
.align 4
.globl __start

__start:
    la a0, Input_data       # Input_data의 주소 load
    la a1, Output_data      # Output_data의 주소 load
    li a2, 32               # element의 개수 저장해 두기
    li t0, 0                # outer loop counter 초기화

outer_loop:
    li t1, 0                # inner loop counter 초기화
    li t2, 1                # 하나의 outer_loop마다 swap의 발생 여부를 알려주는 값: swap이 발생했다면 1, 없었다면 0이 됨

inner_loop:
    lw t3, 0(a0)            # 현재 element load
    lw t4, 4(a0)            # 다음 element load
    bge t3, t4, no_swap     # 만약 t3 >= t4라면, 올바른 순서이므로, swap 불필요하여 no_swap으로 branch
    sw t4, 0(a0)            # t3과 t4를 swap
    sw t3, 4(a0)
    li t2, 1                # 이 코드가 실행되었다는 것은, no_swap으로 branch되지 않았다는, 즉 swap이 일어났다는 것이므로, 1을 넣어줌
no_swap:
    addi t1, t1, 1          # inner loop counter 증가
    addi a0, a0, 4          # 다음 pair로의 이동을 위해 Input_data를 가리키는 주소 증가
    bne t1, a2, inner_loop  # 아직 현재 element가 마지막 element에 도달하지 않았다면, inner_loop를 반복하기
    beqz t2, done           # 바로 위에서 inner_loop로 branch되지 않았다는 것은, 한 outer_loop 내에서의 inner_loop의 반복이 종료되었다는 것. 
                            # 그런데 이번 outer_loop동안 아무 swap도 발생하지 않았단 것은, 이제 더이상 정렬할 필요 없이 정렬이 완수되었음 을 의미하므로,
                            # sorting 이후 과정인 done으로 branch
    addi t0, t0, 1          # outer loop counter 증가
    li t2, 0                # swap 알려주는 값 초기화
    la a0, Input_data       # 다시 Input_data의 처음을 가리키도록 a0 초기화
    j outer_loop            # outer_loop 반복

done: # 여태까지의 과정은 Input_data 내의 element를 sort한 것이므로, 이 완료된 결과를 Output_data에 최종적으로 옮겨야 함.
    la a0, Input_data # 다시 a0에 Input_data 주소 넣기
    la a1, Output_data # 다시 a1에 Output_data 주소 넣기
    li a2, 32 # element 개수

copy_loop: # Input_data의 모든 element를 하나씩 Output_data로 복사해넣는 과정
    lw t3, 0(a0) # Input_data element 하나를 load하여 Output_data에 write
    sw t3, 0(a1) 
    addi a0, a0, 4 # 다음 element를 가리키기 위해 주소값에 4 더함
    addi a1, a1, 4 
    addi a2, a2, -1 # 남은 옮겨야 할 element의 개수를 하나 줄임
    bnez a2, copy_loop # 남은 옮겨야 할 element의 개수 = 0이면 (다 했으면) copy_loop을 다시 반복하지 않고 내려감
 
    # program 종료 
    li a7, 10
    ecall
