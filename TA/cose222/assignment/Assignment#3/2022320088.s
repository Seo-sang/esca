
.globl __start
.text
.align 4
__start:
la t0, Input_data # Input_data의 메모리 주소를 t0에 저장
la t1, Output_data # Output_data의 메모리 주소를 t1에 저장
sub t2, t1, t0 # 워드의 갯수 계산해서 t2에 저장
srai t2, t2, 2 # 계속해서 워드의 갯수 계산
addi t4, t2, 0 # t2를 t4에 복사 (원래 데이터의 길이 저장)
copy_data:
lw s0, 0(t0) # t0에서 워드를 읽어 s0에 저장
sw s0, 0(t1) # s0의 워드를 t1에 저장
addi t2, t2, -1 # t2 값을 1 감소
beq t2, zero, initial # 모든 워드가 복사되면 'initial'로 이동
addi t0, t0, 4 # 다음 워드의 주소로 이동
addi t1, t1, 4 # 다음 저장 위치로 이동
j copy_data # 'copy_data'로 다시 이동
initial:
la t1, Output_data # Output_data의 메모리 주소를 다시 t1에 저장
addi t3, t4, -1 # 외부 루프와 내부 루프 모두 워드 수 - 1번 반복 필요
addi t2, t3, 0 # t3를 t2에 복사 (내부 루프를 위한 초기화)
bubble_sort:
li s2, 0 # swap 발생 여부를 확인하는 플래그 초기화
inner_loop:
beq t3, zero, check_swap # 내부 루프가 완료되면 check_swap 이동
lw s0, 0(t1) # 현재 워드 값을 s0에 저장
lw s1, 4(t1) # 다음 워드 값을 s1에 저장
blt s0, s1, swap_values # s0 < s1일때 위치 바꿈(swap)
addi t3, t3, -1 # t3 값을 1 감소
addi t1, t1, 4 # 다음 워드로 이동
j inner_loop # 루프 돎
swap_values:
li s2, 1 # swap 발생 표시
Assignment #3 
2
sw s1, 0(t1) # s1의 값을 현재 위치에 저장
sw s0, 4(t1) # s0의 값을 다음 위치에 저장
addi t3, t3, -1 # t3 값을 1 감소
addi t1, t1, 4 # 다음 워드로 이동
j inner_loop
check_swap:
beq s2, zero, end # swap이 발생하지 않았으면 정렬이 완료된 것으로 간주하고 종료
addi t2, t2, -1 # t2 값을 1 감소
beq t2, zero, end # 외부 루프 완료되면 종료
addi t3, t2, 0 # t2의 값을 t3에 복사
la t1, Output_data # Output_data의 주소를 다시 t1에 저장
j bubble_sort # 'bubble_sort'로 다시 이동
end:
j end # 종료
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