#assignment#3 insertionsort

.globl __start

.text
.align 4

__start:
        la   t0, Input_data      # input data 주소값 저장
	la   t1, Output_data     # output data 주소값 저장
        addi t2, t1, 0           # output_data 처음 주소값 저장(sort에서 첫번째 요소까지 왔을 때 종료하기 위해)
	sub t3, t1, t0           # difference between t1 and t2 address
	srai  t3, t3, 2          # t3에 반복횟수 저장 (word 이므로 4로 나눠서)
        lw s0, 0(t0)             # s0에 t0의 주소에 저장된 첫번째 input_data 값 load
        sw s0, 0(t1)             # t1에 저장된 주소에 s0 값 저장
        
        
insert:
        addi t3, t3, -1          # 반복횟수를 1 감소
	beq  t3, zero, end       # 반복이 끝나면 종료 (총 반복횟수는 전체 개수 - 1 번 insertion sort 이므로.)
	lw   s0, 4(t0)           # 삽입될 input_data의 값 저장
	sw   s0, 4(t1)           # output_data에 값 삽입
        addi t4, t1, 0           # 비교할 값의 주소 저장
        addi t5, t1, 4           # 삽입한 값의 주소 저장 
	addi t0, t0, 4           # t0의 주소를 다음 word로
	addi t1, t1, 4           # t1의 주소를 다음 word로
        j sort                   # sort 시작


sort:
        lw   s0, 0(t4)           # last num (비교될 값)
        lw   s1, 0(t5)           # inserted num
        blt s1, s0, insert       # 삽입된 값이 비교되는 값보다 작으면 제대로 삽입됨. 다시 insert로 가서 새로운 값 삽입
        sw s1, 0(t4)             # 삽입된 값이 더 크므로 실행. swap (값을 바꿈)
        sw s0, 0(t5)             # 위와 같음
        beq  t2, t4, insert      # 비교되는 값의 주소가 output_data의 시작 주소와 같으면, 모든 요소를 비교했으므로(즉, 삽입된 값이 가장 컸으므로)insert로
        addi t4, t4, -4          # 삽입된 값과 비교될 값이 옆으로 옮겨가므로 주소 4만큼 빼서 저장
        addi t5, t5, -4          # 삽입된 값과 비교될 값이 옆으로 옮겨가므로 주소 4만큼 빼서 저장
        j sort                   # 다시 sort


end:
        nop                      # sort 완료


.data
.align 4

Input_data:  .word 2, 0, -7, -1, 3, 8, -4, 10
             .word -9, -16, 15, 13, 1, 4, -3, 14
             .word -8, -10, -15, 6, -13, -5, 9, 12
             .word -11, -14, -6, 11, 5, 7, -2, -12

Output_data:  .word 0, 0, 0, 0, 0, 0, 0, 0
              .word 0, 0, 0, 0, 0, 0, 0, 0
              .word 0, 0, 0, 0, 0, 0, 0, 0
              .word 0, 0, 0, 0, 0, 0, 0, 0