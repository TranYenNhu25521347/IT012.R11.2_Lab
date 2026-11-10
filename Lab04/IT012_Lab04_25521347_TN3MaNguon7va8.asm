#Ma nguon 7 - phan du lieu
.data
m1:      .asciiz "Thang "
m2:      .asciiz ": "
mt:      .asciiz "Tong: "
mm:      .asciiz "Thang cao nhat: "
lp:      .asciiz " ("
rp:      .asciiz ")"
nl:      .asciiz "\n"
reading: .word 1140, 1377, 1569, 1726, 1853, 1960, 2062	
         .word 2179, 2326, 2498, 2710, 2957, 3219
usage:   .space 48
# Ma nguon 8 – dien nang tung thang
.text
.globl main
main:
  la   $s0, reading     # $s0 = dia chi nen reading
  la   $s1, usage       # $s1 = dia chi nen usage
  addi $s2, $zero, 0    # i = 0
  addi $s3, $zero, 12   # n = 12 thang
Loop:
  # >>> thoat neu i == n
  beq $s2, $s3, Done
  # >>> tinh dia chi reading[i]
  sll $t1, $s2, 2
  add $t2, $t1, $s0
  # >>> $t3 = reading[i], $t4 = reading[i+1]
  lw $t3, 0($t2)
  lw $t4, 4($t2)
  # >>> $t5 = $t4 - $t3 (dien nang thang i+1)
  sub $t5, $t4, $t3
  # >>> tinh dia chi usage[i], luu $t5 vao usage[i]
  add $t6, $t1, $s1
  sw $t5, 0($t6)
  #Tong dien nang su dung
  add $s4, $s4, $t5
  slt $t7, $s5, $t5
  beq $t7, $zero, SKIP
  add $s5, $t5, $zero
  addi $s6, $s2, 1
  # >>> in “Thang “, i+1, “: ", $t5, xuong dong
  SKIP:
  li $v0, 4
  la $a0, m1
  syscall
  li $v0, 1
  addi $a0, $s2, 1
  syscall
  li $v0, 4
  la  $a0, m2
  syscall 
  li $v0, 1
  add $a0, $t5, $zero
  syscall
  li $v0, 4
  la $a0, nl
  syscall
  # >>> i = i + 1, quay lai Loop
  addi $s2, $s2, 1     
  j Loop
Done:
  li   $v0, 4
  la   $a0, mt
  syscall               # "Tong: "
  li   $v0, 1
  add  $a0, $s4, $zero
  syscall 
  li   $v0, 4
  la   $a0, nl
  syscall

  li   $v0, 4
  la   $a0, mm
  syscall               # "Thang cao nhat: "
  li   $v0, 1
  add  $a0, $s6, $zero
  syscall           
  li   $v0, 4
  la   $a0, lp
  syscall               # " ("
  li   $v0, 1
  add  $a0, $s5, $zero
  syscall   
  li   $v0, 4
  la   $a0, rp
  syscall               # ")"
  li   $v0, 4
  la   $a0, nl
  syscall
  
  li   $v0, 10
  syscall
