# Number 5

.data
    prompt:            .asciiz "Enter an integer value: \n"
    label_shift:       .asciiz "Result using shifts and addition (15x): "
    label_verify:      .asciiz "\nVerification result using mult (15x): "

.text
    # Prompt
    li $v0, 4
    la $a0, prompt
    syscall
    
    # move answer
    li $v0, 5
    syscall
    move $t0, $v0        
   
    # $t1 = x * 16 (shift left by 4)
    sll $t1, $t0, 4  
    
    # $t2 = (x * 16) - x = 15 * x         
    sub $t2, $t1, $t0     

    # Print shift/addition result label
    li $v0, 4
    la $a0, label_shift
    syscall

    # Print shift/addition  value
    li $v0, 1
    move $a0, $t2
    syscall

  
    # Multiply input by 15
    li   $s0, 15         
    mult $t0, $s0    
    # result goes to Hi/Lo registers
    mflo $t3        
         
    # result label
    li $v0, 4
    la $a0, label_verify
    syscall

    # show  value
    li $v0, 1
    move $a0, $t3
    syscall

   