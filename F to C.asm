.data 
getinput:.asciiz "please enter the number in fernheit: "
output:.asciiz "the number in celsius = "
subb:.double -32
mull:.double 5
divv:.double 9
.text 
main:
li $v0 ,4
la $a0,getinput
syscall
li $v0 ,7
syscall
mov.d $f2,$f0

ldc1 $f6,subb
add.d $f4,$f2,$f6
ldc1 $f6,mull
mul.d $f4,$f4,$f6
ldc1 $f6,divv
div.d $f4,$f4,$f6

li $v0,4
la $a0,output
syscall

li $v0 ,3
mov.d $f12,$f4
syscall

li $v0,10
syscall