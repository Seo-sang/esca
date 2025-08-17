
.globl __start

.text
.align 4

# buble sort를 활용한 sorting 구현
__start:
        la    t0, Input_data
	la    t1, Output_data
        
        # loop 과정에서 사용할 변수들 초기화
        sub   t2, t1, t0
        srai  t2, t2, 2  # 단어의 개수 저장 (outer_loop의 count로 활용)
        addi  t4, t0, 0  # input_data의 초기 위치 저장
        addi  t5, t2, 0  # 단어의 개수 저장 (정렬 후 input_data의 값을 output_data로 옮길 때 count로 활용) 

outer_loop:
        addi t3, t2, -1 # inner loop count 초기화
        beq  t3, zero, end_loop # t2의 값이 0이 될 때 t3가 음수가 되어 무한 루프를 도는 것을 방지
        lw   s0, 0(t0) # inner loop 초기 조건
        
inner_loop:
        addi t0, t0, 4 # 다음 단어의 location으로 이동
        lw   s1, 0(t0) # 다음 단어 로드

        # 조건에 해당하지 않을시 값 변경
        blt  s1, s0, skip 
        addi s2, s0, 0 # temp value를 활용한 값 변경
        addi s0, s1, 0
        addi s1, s2, 0 
        
        # 메모리 값 변경 
        addi t0, t0, -4 
        sw   s0, 0(t0)
        addi t0, t0, 4
        sw   s1, 0(t0)
        
skip:   addi t3, t3, -1 # decrement inner loop count
        beq  t3, zero, inner_break # inner loop count가 0이 되면 loop 탈출
        
        addi s0, s1, 0 # s0에 s1의 값을 저장하여 다음 비교로 이동
        j    inner_loop

inner_break: 
        addi t2, t2, -1 # decrement outer loop count
        beq  t2, zero, end_loop # outer loop count가 0이 되면 loop 탈출
        addi t0, t4, 0 # 다음 비교를 위해 t0을 초기 위치로 복구
        j    outer_loop
        
end_loop:
        # 정렬이 완료된 input_data를 output_data로 옮김 
        lw   s0, 0(t4)
        sw   s0, 0(t1)
        addi t5, t5, -1
        beq  t5, zero, end_code
        addi t4, t4, 4
        addi t1, t1, 4
        j    end_loop

end_code:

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
