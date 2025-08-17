.globl __start

.text
.align 4
__start:
  # Input_data가 저장된 메모리의 첫 번째 주소값을 t0에 저장
  la t0, Input_data
  # Output_data가 저장된 메모리의 첫 번째 주소값을 t1에 저장
  la t1, Output_data
  
  
  # sorting 알고리즘 : 버블 sort 알고리즘 
  
  # Input_data 전체를 처음부터 훑는 과정이 총 32번 발생 -> 1번째 for문에서 사용할 변수 i 초기화 -> t2 레지스터 사용
  addi t2, zero, 0  #i
  # 인접 요소끼리 비교하는 과정은 총 31번 발생 -> 2번째 for 문에서 사용할 변수 j 초기화 -> t3 레지스터 사용
  addi t3, zero, 0
  # t2 레지스터에 저장된 값이 32인지 비교하기 위한 값
  addi t4, zero, 32 
  # t3 레지스터에 저장된 값이 31인지 비교하기 위한 값
  addi t5, zero, 31 #31

# 첫 번째 for문 
# t2에 저장된 값이 32가 되면 for문 종료 후 done1으로 branch
for1: beq t2, t4, done1
# 두 번째 for문 
# t3에 저장된 값이 31이 되면 for문 종료  done2으로 branch
  for2: beq  t3, t5, done2
        # (t3에 저장된 값)번째 Input data를 load해서 s0 레지스터에 저장 
        lw   s0, 0(t0)
        # 바로 전 줄에서 load한 데이터의 바로 다음 데이터를 load해서 s1 레지스터에 저장
        lw   s1, 4(t0)
        # s1 < s0 이면 pass로 branch, 아닌 경우 다음 줄 실행
        blt  s1, s0, pass
        # s1 > s0인 경우 ascending하는 경우이므로 두 값(s0, s1에 저장된 데이터)를  바꿔주기
        # s2 레지스터에 s0에 저장된 값을 임시로 저장
        add s2, zero, s0
        # s1에 저장된 값을 (t1+0)의 주소값을 가지는 메모리에 write
        sw  s1, 0(t1)
        # s1에 저장된 값을 (t0+0)의 주소값을 가지는 메모리에 write
        sw  s1, 0(t0)
        # s2에 저장된 값을 (t1+4)의 주소값을 가지는 메모리에 write
        sw  s2, 4(t1)
        # s2에 저장된 값을 (t0+4)의 주소값을 가지는 메모리에 write
        sw  s2, 4(t0)
        pass:
          # t0에 저장된 주소값을 +4한 값으로 변경하여 Input_data의 다음 데이터 연산 준비
          addi t0, t0, 4
          # t1에 저장된 주소값을 +4한 값으로 변경하여 Output_data의 다음 메모리 주소값 준비
          addi t1, t1, 4
        # 2번째 for문의 branch condition에 영향을 주는 t3 레지스터에 저장된 값을 +1만큼 변경
        addi t3, t3, 1
        # for2 첫번째 부분으로 jump
        j  for2
  done2: 
    # t0은 Input_data의 가장 마지막 값의 메모리 주소값이므로 다시 첫 번째 data 주소로 되돌림
    la  t0, Input_data
    # t1은 Output_data의 가장 마지막 값의 메모리 주소값이므로 다시 첫 번째 data 주소로 되돌림
    la t1, Output_data
    # 1번째 for문의 branch condition에 영향을 주는 t2 레지스터에 저장된 값을 +1만큼 변경
    addi t2, t2, 1
    # 2번째 for문의 branch condition에 영향을 주는 t3 레지스터에 저장된 값을 0으로 되돌림
    sub t3, t3, t5
  j for1
done1:
        # 이중 for문이 모두 끝났을 때
        # 코드가 끝나도 CPU는 계속 돌게 하기 위한 코드
        la  t0, Output_data   # just an example pseudo code
        nop	              # just an example pseudo code
        mv   t1, t0           # just an example pseudo code
        j done1
        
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