

.data
    prompt:       .asciiz "Enter an integer value: \n"
    result_label: .asciiz "Two's complement result: "

.text
    # Prompt the user for an integer
    li $v0, 4
    la $a0, prompt
    syscall
    
    #  Read the integer input
    li $v0, 5
    syscall
    move $t0, $v0       

    #  Calculate Two's Complement using ONLY XOR and ADD:   
    addi $t1, $zero, -1   
    xor $t2, $t0, $t1     

    # Add 1 to complete the two's complement
    addi $t3, $zero, 1    
    add $t4, $t2, $t3    

    # the result label
    li $v0, 4
    la $a0, result_label
    syscall

    # show answer
    li $v0, 1
    move $a0, $t4
    syscall

   