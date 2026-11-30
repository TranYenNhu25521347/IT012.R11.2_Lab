# Ma nguon 7 -- sum2: $v0 = tier($a0) + tier($a1)
sum2:
  addi $sp, $sp, -12    
  sw   $ra, 0($sp)
  sw   $s0, 4($sp)
  sw   $s1, 8($sp)
  add  $s1, $a1, $zero  
  jal  tier            
  add  $s0, $v0, $zero
  add  $a0, $s1, $zero
  jal  tier          
  add  $v0, $s0, $v0
  lw   $ra, 0($sp)
  lw   $s0, 4($sp)
  lw   $s1, 8($sp)
  addi $sp, $sp, 12    
  jr   $ra