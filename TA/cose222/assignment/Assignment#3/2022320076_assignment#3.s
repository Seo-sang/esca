

.text
.align 4
.globl __start

__start:
    # Load array address into a0 and array size into t0
    la a0, Input_data
    la a1, Output_data
    sub t6, a1, a0 
    srai t6, t6, 2 # t6는 총 자료의 수
    addi a2, a1, 4 # a2는 outloop에서 정렬이 되지 않은 최대 인덱스를 가리킴. outloop에서 초기에 4를 빼므로 a1의 시작위치에서 4를 더함
    j outloop
    
#Bubble sort 사용
outloop:
    addi t0, a0, 0
    addi t1, t0, 4 # t0, t1은 각각 초기 인덱스를 가리킴
    addi a2, a2, -4
    beq t1, a2, paste # outloop 탈출 조건은 끝을 가리키는 a2가 점점 작아지면서 초깃값으로 주는 t1과 같아진다면 paste로 가서 output data로 값을 복사한다.
inloop:
    beq t1, a2, outloop # inloop에서 t1이 커지다가 a2와 같아지면 새로운 outloop를 돈다.
    lw t2, 0(t0)
    lw t3, 0(t1) # t2, t3은 각각 t0, t1이 가리키는 메모리에 있는 값 
    
    blt t2, t3, swap
    addi t0, t0, 4
    addi t1, t1, 4 # 각각 다음 주소를 가리킴
    j inloop


# swap에 도착하면 메모리에서 값을 교체해줌
swap:
    addi t4, t2, 0 # t4는 임시변수 
    addi t2, t3, 0
    addi t3, t4, 0
    sw t2, 0(t0) 
    sw t3, 0(t1) # 메모리에 기록
    addi t0, t0, 4
    addi t1, t1, 4 # 각각 다음 주소를 가리킴
    j inloop


# paste에 도착하면 input_data를 output_data에 복사해줌
paste:
    beq t6, zero, exit
    lw t1, 0(a0)
    sw t1, 0(a1)
    addi a0, a0, 4
    addi a1, a1, 4
    addi t6, t6, -1
    j paste
    
exit:
    j exit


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


