.data
	prompt: .asciiz "Hello please enter an interger value for x. \n"
	
.text
	addi $s0, $zero, 2
	addi $s1, $zero, 3
	addi $s2, $zero, 4
	
	# Prompt user to enter value for x
	li $v0, 4
	la $a0, prompt	
	syscall
	
	# Get user's value	
	li $v0, 5
	syscall
	
	# Stores the result in $t0
	move $t0, $v0 
	
	# x^2 
	mul $t1, $t0, $t0
	
	# x^3
	mul $t2, $t1, $t0
	
	# (2 * x^2)
	mul $t3, $t1, $s0
	
	# x * 3 
	mul $t4, $t0, $s1
	
	# ADDS EVERYTHING TOGETHER
	
	# x^3 + 2x^2 = $t5
	add $t5, $t2, $t3
	
	# ($t5) + 3x = $t6
	add $t6, $t5, $t4
	
	# ($t6) + 4 = $t7 
	add $t7, $t6, $s2
	
	# Prints answer
	li $v0, 1
	move $a0, $t7     
	syscall
	
	