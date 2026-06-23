	.data
A:	.word 2,0
	.text
main:	la	$a0,A
	lw	$t0,($a0)
	mult	$t0,$t0
	mflo	$t1
	sw	$t1,4($a0)
	