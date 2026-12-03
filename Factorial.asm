.data
input_prompt:   .asciiz "Enter a non-negative integer: "
result_prompt:  .asciiz "Factorial of %d = %llu\n"
negative_prompt: .asciiz "Factorial is not defined for negative numbers.\n"
newline:        .asciiz "\n"

.text
main:
    # Print input prompt
    li $v0, 4
    la $a0, input_prompt
    syscall

    # Read user input
    li $v0, 5
    syscall
    move $t0, $v0  # $t0 = user input

    # Check if input is non-negative
    bgez $t0, calculate_factorial
    j negative_input

calculate_factorial:
    # Calculate factorial
    move $a0, $t0  # argument for factorial function
    jal factorial
    
    li $v0, 4
    la $a0, newline
    syscall

    j exit_program

negative_input:
    # Print error message for negative input
    li $v0, 4
    la $a0, negative_prompt
    syscall

exit_program:
    # Exit program
    li $v0, 10
    syscall

factorial:
   li $t1, 1
calculate_recursive:
    mul $t1, $t1, $a0
    subi $a0, $a0, 1
    bnez $a0, calculate_recursive
    # call factorial recursivelyr
    li $v0, 1
    move $a0, $t1  # result
    syscall
    jr $ra