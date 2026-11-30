# Ma nguon 2 -- thu tuc tier
.data
prompt: .asciiz "Nhap dien nang (kWh): "
msg:    .asciiz "Bac: "
.text
.globl main
main:
  li   $v0, 4
  la   $a0, prompt
  syscall
  li   $v0, 5           # doc kWh, ket qua o $v0
  syscall
  
  # >>> dat tham so va goi tier
  add $s0, $zero, $v0
  jal tier
  
  # >>> in "Bac: " roi in ket qua cua tier
  li $v0, 4
  la $a0, msg
  syscall
  li $v0, 1
  add $a0, $zero, $s1
  syscall 
  
  li   $v0, 10
  syscall
# tier: $a0 = dien nang (kWh), tra ve $v0 = bac gia (1..4)
tier:
# >>> xac dinh bac theo Bang 
  li   $s1, 1           # gia su bac 1
  slti $t0, $s0, 101    # $t0 = 1 neu kWh <= 100
  bne  $t0, $zero, In
  li   $s1, 2
  slti $t0, $s0, 151    # kWh <= 150
  bne  $t0, $zero, In
  li   $s1, 3
  slti $t0, $s0, 201    # kWh <= 200
  bne  $t0, $zero, In
  li   $s1, 4           # con lai: bac 4
  
  In:
  jr   $ra
