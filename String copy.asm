.data
getinput:.asciiz "please enter the string : "
output:.asciiz "the copy : "
str:.space 20
str1:.space 20
.text
main:
li $v0,4
la $a0,getinput
syscall

#get str
la $a0,str
li $a1,20
li $v0,8
syscall
la $s0,($a0)

la $a1,($s0)
la $a0,str1
jal strcpy

li $v0,4
la $a0,str1
syscall
#exit
li $v0,10
syscall

strcpy:
addi $sp, $sp, -4      
sw   $s0, 0($sp)       
add  $s0, $zero, $zero 

L1: 
add  $t1, $s0, $a1     
lbu  $t2, 0($t1)       
add  $t3, $s0, $a0     
sb   $t2, 0($t3)       
beq  $t2, $zero, L2    
addi $s0, $s0, 1
j L1   
             
L2: 
lw   $s0, 0($sp)       
addi $sp, $sp, 4       
jr   $ra