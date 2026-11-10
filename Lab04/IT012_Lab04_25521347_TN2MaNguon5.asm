# Ma nguon 5 – phan bac dien nang
.data
prompt: .asciiz "Nhap dien nang (kWh): "
msg:    .asciiz "Bac: "
nl:     .asciiz "\n"
 
.text
.globl main
main:
  li  $v0, 4
  la  $a0, prompt
  syscall
  li  $v0, 5            # doc kWh, ket qua o $v0
  syscall
  add $s0, $v0, $zero   # $s0 = dien nang (kWh)
  
  # >>> xac dinh bac (1..4) theo Bang 6, dat vao $s1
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
  
  # >>> in “Bac: “, roi $s1, roi xuong dong
In:
  li   $v0, 4
  la   $a0, msg
  syscall               # in "Bac: "
  li   $v0, 1
  add  $a0, $s1, $zero
  syscall               # in so bac
  li   $v0, 4
  la   $a0, nl
  syscall               # xuong dong

  li  $v0, 10
  syscall
