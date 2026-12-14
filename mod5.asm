.data
	# Menu Prompts 
	welcomeMessage: .asciiz "Welcome - Please select from the following options.\n" 
	prompt: .asciiz "1 View Balance | 2 Deposit | 3 Withdraw | 4 Exit \n" 
	currentBal: .asciiz "Current Balance: $"
	depositPrompt: .asciiz "Deposit amount: " 
	depositAccept: .asciiz "Deposit accepted.\n"
	wdPrompt: .asciiz "Withdraw amount: "
	newline: .asciiz "\n"
	goodbyeMessage: .asciiz "Goodbye!\n" 
	
	# Error Messages
	
	errorMenu: .asciiz "Invalid choice. Please select 1,2,3, or 4. \n"
	errorDep: .asciiz "Deposit must be greater than zero. Balance is unchanged.\n"
	errorWithd: .asciiz "Withdraw must be greater than zero. Balance is unchanged. \n"
	errorFunds: .asciiz "Insufficient funds. Balance unchanged. \n"
	
	
.text
.globl main
	
main:	
	# Initial balance: $s0 = $500 
	
	li $s0, 500
	
menu_loop:	
	
	# Atm welcome message
	li $v0, 4
	la $a0, welcomeMessage 
	syscall 
	
	# Prompts the user to choose an option
	li $v0, 4
	la $a0, prompt
	syscall
	
	# Get's user's option and moves it to $t0	
	li $v0, 5
	syscall
	move $t0, $v0 
	
	# Decision branches 	
	beq     $t0, 1, do_balance  # Option 1: View balance
        beq     $t0, 2, do_deposit  # Option 2: Deposit
        beq     $t0, 3, do_withdraw # Option 3: Withdraw
        beq     $t0, 4, exit_atm    # Option 4: Exit

        # Unrecognized menu choice
        li      $v0, 4
        la      $a0, errorMenu
        syscall
        
        # Return to menu
        j       menu_loop           
	
	
	
# OPTION 1: VIEW BALANCE

do_balance:

       # Print "Current balance: $"
       li      $v0, 4             
       la      $a0, currentBal
       syscall

       # Print balance value
       li      $v0, 1             
       move    $a0, $s0            
       syscall

       # Print newline
       li      $v0, 4              
       la      $a0, newline
       syscall

       j       menu_loop
	
#---------------------------------------------------------	
# OPTION 2: DEPOSIT FUNDS

do_deposit:

      # Prompt for deposit amount
      li      $v0, 4
      la      $a0, depositPrompt
      syscall

      # Read deposit amount ($t0 = deposit amount)
      li      $v0, 5
      syscall
      move    $t0, $v0            

      # Validation: Deposit must be > 0
      blez    $t0, err_deposit_invalid

      # Valid transaction: Update balance (balance = balance + deposit)
      add     $s0, $s0, $t0       

      li      $v0, 4
      la      $a0, depositAccept
      syscall
      j       menu_loop

# Shows error message
err_deposit_invalid:

      li      $v0, 4
      la      $a0, errorDep
      syscall
      j       menu_loop		
      
      
      
#----------------------------------------------------------------      
      
# OPITION 3: WITHDRAW FUNDS

do_withdraw:
      # Prompt for withdrawal amount
      li      $v0, 4
      la      $a0, wdPrompt
      syscall

      # Read withdrawal amount -  $t0 = withdrawal amount
      li      $v0, 5
      syscall
      move    $t0, $v0         

      # Validation 1: Amount must be > 0
      blez    $t0, err_withdraw_zero

      # Validation 2: Amount cannot exceed current balance ($t0 > $s0)
      bgt     $t0, $s0, err_withdraw_funds

      # Valid transaction: Deduct from balance (balance = balance - withdrawal)
      sub     $s0, $s0, $t0       
      j       menu_loop

err_withdraw_zero:
      li      $v0, 4
      la      $a0, errorWithd
      syscall
      j       menu_loop

err_withdraw_funds:
      li      $v0, 4
      la      $a0, errorFunds
      syscall
      j       menu_loop      
    
    
    
#-----------------------------------------------------------------    
    
# OPTION 4: EXIT

exit_atm:

      # Print goodbye message
      li      $v0, 4              
      la      $a0, goodbyeMessage
      syscall

      # Syscall 10: exit
      li      $v0, 10            
      syscall  
                  