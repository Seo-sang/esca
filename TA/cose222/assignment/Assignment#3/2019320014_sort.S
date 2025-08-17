.globl __start

.text
.align 4

__start:
  la t0, Input_data # input 시작 주소 기록
  la t2, Output_data # output 시작 주소 기록
  mv t1, t0 # input 현재 주소 기록
  mv t3, t2 # output 현재 주소 기록
  
for:
  sub t6, t1, t0 # 현재 input 인덱스 계산
  add t3, t2, t6 # 현재 input 인덱스 이용해 현재 output 주소 업데이트
  lw s1, 0(t1) # a = input_data[i]
  sw s1, 0(t3) # output_data[t3] = a; 일단 현재 input을 현재 output 주소에 저장 
  
# 현재 output 앞은 모두 내림차순 정렬되어 있다고 가정하고, 현재 input이 들어갈 위치 찾기. input이 더 크면 앞의 원소와 swap하면서 알맞은 위치로 이동
while:
  # if t3 <= t2 break
  # 비교중인 output 주소가 output의 시작 주소보다 작으면 현재 input에 대해서는 비교 끝났으므로 탈출
  ble t3, t2, while_done
  
  # if output_data[t] <= output_data[t-1] break
  # input(output_data[t])이 앞의 원소보다 큰지 확인
  lw s2, 0(t3) # 값을 비교할 현재 output 로드
  addi t4, t3, -4 # 현재 output 앞 word의 주소 구하기
  lw s3, 0(t4) # 현재 output 앞 word의 값 로드
  ble s2, s3, while_done # 이미 내림차순이면 정렬이 끝났으므로 안쪽 while문 탈출
  
  # swap
  sw s2, 0(t4) # 현재 output을 output 앞 주소에 저장
  sw s3, 0(t3) # 현재 output의 앞의 값을 현재 output 주소에 저장
  
  # swap 후 다시 앞으로 이동해 두 원소 비교할 것
  addi t3, t3, -4 # 앞의 주소로 이동
  j while # while문 앞으로 돌아감
  
while_done:
  addi t1, t1, 4 # 다음 입력으로 이동
  
  # 32개 입력 다 받았으면 탈출
  sub t5, t1, t0 # 현재 input주소가 처음 시작 주소부터 얼마나 왔는지 계산
  srai t5, t5, 2 # word 단위로 변경
  addi s7, zero, 32 # 비교를 위해 임시로 32를 레지스터에 저장
  beq t5, s7, for_done # 현재 주소가 처음 주소보다 32워드 지났으면 for문 종료
  j for # 아니면 for문 앞으로 돌아감

for_done:
  j for_done # 끝났으면 여기 무한반복 (결과 확인용)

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