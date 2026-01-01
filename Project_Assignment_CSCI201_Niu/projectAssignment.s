.data
prompt: .asciiz "\nEnter a number greater than or equal to 25: \n"
error_note: .asciiz "\nPleaase enterr a number at or above 25\n"
right_note: ..asciiz "\nNumber at or above 25 entered...\n"
fib_note: .asciiz "\nFibonacci sequence\n"
syscall
.text
main:
	#lopp to request a valid number
	loop:
		li $v0, 4 #Prints string
		la $a0, prompt
		syscall

		li $v0, 5 #Reads input
		syscall
		move $t0, $v0 #copy input in $v0 to $t0

		#Was an illegal input entered?
		bltz $t0, wrong_input $Branch less than letter(s)
		li $t1, 25 # load 25 into $t1
		blt $t0, $t1, wronf_input # if less. than 25
syscall

lb $t1, 2($a0)
addi $t1, $t1, -32
sb $t1, 2($a0)
syscall

li $v0, 10
syscall