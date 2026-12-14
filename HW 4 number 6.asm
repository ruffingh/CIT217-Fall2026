.data 
.text
    # a. 0x2010000a
    addi $s0, $zero, 10
    
    # b. 0x34110005
    ori  $s1, $zero, 5
    
    # c. 0x012ac022
    sub  $t8, $t1, $t2
    
    # d. 0x00184082
    srl  $t0, $t8, 1
    
    # e. 0x030f9024
    and  $s2, $t8, $a3
    
    
    li $v0,10
    syscall