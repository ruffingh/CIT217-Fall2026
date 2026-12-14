#  (4x / 3) * y

.data
    prompt_x:     .asciiz "Enter an integer value for x: \n"
    prompt_y:     .asciiz "Enter an integer value for y: \n"
    result_label: .asciiz "Result of (4x / 3) * y = "

.text
    
    addi $s0, $zero, 4   
    addi $s1, $zero, 3    

    # Prompt for x
    li $v0, 4
    la $a0, prompt_x  
    syscall
    
    li $v0, 5
    syscall
    move $t0, $v0        
    
    #  Prompt  for y
    li $v0, 4
    la $a0, prompt_y  
    syscall
    
    li $v0, 5
    syscall
    move $t1, $v0       

    #   4 * x 
    mul $t2, $t0, $s0     

    #(4 * x) / 3 
    div $t2, $s1        

    # ((4x / 3) * y)
    mul $t4, $t3, $t1     
    
    # result label
    li $v0, 4
    la $a0, result_label
    syscall

    # show answer
    li $v0, 1
    move $a0, $t4
    syscall

 