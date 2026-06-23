####################MIPS实验作业######################################
#姓名：刘潜浩
#最后修改时间：2026/5/23
######################################################################
.macro rout
	addiu $sp,$sp,-4
	sw $ra,0($sp)
	jal regout
	lw $ra,0($sp)
	addiu $sp,$sp,4
.end_macro
.data
mcode2:	.space 400
mcode16:	.space 800
huancun:	.space 1024
zlhc:	.space 4
m1:	.asciiz "Input MIPS machine code:"
m2:	.asciiz " instructions  loaded"
m3:	.asciiz "???"
dizhi:	.word 0x00400000
hex_tab:	.ascii "0123456789abcdef"
r0:	.asciiz "sll"
r1:	.asciiz "???"
r2:	.asciiz "srl"
r3:	.asciiz "sra"
r4:	.asciiz "sllv"
r5:	.asciiz "???"
r6:	.asciiz "srlv"
r7:	.asciiz "srav"
r8:	.asciiz "jr"
r9:	.asciiz "jalr"
r10:	.asciiz "???"
r11:	.asciiz "???"
r12:	.asciiz "syscall"
r13:	.asciiz "???"
r14:	.asciiz "???"
r15:	.asciiz "???"
r16:	.asciiz "mfhi"
r17:	.asciiz "mthi"
r18:	.asciiz "mflo"
r19:	.asciiz "mtlo"
r20:	.asciiz "???"
r21:	.asciiz "???"
r22:	.asciiz "???"
r23:	.asciiz "???"
r24:	.asciiz "mult"
r25:	.asciiz "multu"
r26:	.asciiz "div"
r27:	.asciiz "divu"
r28:	.asciiz "???"
r29:	.asciiz "???"
r30:	.asciiz "???"
r31:	.asciiz "???"
r32:	.asciiz "add"
r33:	.asciiz "addu"
r34:	.asciiz "sub"
r35:	.asciiz "subu"
r36:	.asciiz "and"
r37:	.asciiz "or"
r38:	.asciiz "xor"
r39:	.asciiz "nor"
r40:	.asciiz "???"
r41:	.asciiz "???"
r42:	.asciiz "slt"
r43:	.asciiz "sltu"
r:	.align 2
	.word r0,r1,r2,r3,r4,r5,r6,r7,r8,r9
	.word r10,r11,r12,r13,r14,r15,r16,r17,r18,r19
	.word r20,r21,r22,r23,r24,r25,r26,r27,r28,r29
	.word r30,r31,r32,r33,r34,r35,r36,r37,r38,r39
	.word r40,r41,r42,r43
ij0:	.asciiz "???"
ij1:	.asciiz "bgez"
ij2:	.asciiz "j"
ij3:	.asciiz "jal"
ij4:	.asciiz "beq"
ij5:	.asciiz "bne"
ij6:	.asciiz "blez"
ij7:	.asciiz "bgtz"
ij8:	.asciiz "addi"
ij9:	.asciiz "addiu"
ij10:	.asciiz "slti"
ij11:	.asciiz "sltiu"
ij12:	.asciiz "andi"
ij13:	.asciiz "ori"
ij14:	.asciiz "xori"
ij15:	.asciiz "lui"
ij16:	.asciiz "???"
ij17:	.asciiz "???"
ij18:	.asciiz "???"
ij19:	.asciiz "???"
ij20:	.asciiz "???"
ij21:	.asciiz "???"
ij22:	.asciiz "???"
ij23:	.asciiz "???"
ij24:	.asciiz "???"
ij25:	.asciiz "???"
ij26:	.asciiz "???"
ij27:	.asciiz "???"
ij28:	.asciiz "???"
ij29:	.asciiz "???"
ij30:	.asciiz "???"
ij31:	.asciiz "???"
ij32:	.asciiz "lb"
ij33:	.asciiz "lh"
ij34:	.asciiz "lwl"
ij35:	.asciiz "lw"
ij36:	.asciiz "lbu"
ij37:	.asciiz "lhu"
ij38:	.asciiz "lwr"
ij39:	.asciiz "???"
ij40:	.asciiz "sb"
ij41:	.asciiz "sh"
ij42:	.asciiz "swl"
ij43:	.asciiz "sw"
ij44:	.asciiz "???"
ij45:	.asciiz "???"
ij46:	.asciiz "swr"
ij:	.align 2
	.word ij0,ij1,ij2,ij3,ij4,ij5,ij6,ij7,ij8,ij9
	.word ij10,ij11,ij12,ij13,ij14,ij15,ij16,ij17,ij18,ij19
	.word ij20,ij21,ij22,ij23,ij24,ij25,ij26,ij27,ij28,ij29
	.word ij30,ij31,ij32,ij33,ij34,ij35,ij36,ij37,ij38,ij39
	.word ij40,ij41,ij42,ij43,ij44,ij45,ij46
reg0:	.asciiz "$zero"
reg1:	.asciiz "$at"
reg2:	.asciiz "$v0"
reg3:	.asciiz "$v1"
reg4:	.asciiz "$a0"
reg5:	.asciiz "$a1"
reg6:	.asciiz "$a2"
reg7:	.asciiz "$a3"
reg8:	.asciiz "$t0"
reg9:	.asciiz "$t1"
reg10:	.asciiz "$t2"
reg11:	.asciiz "$t3"
reg12:	.asciiz "$t4"
reg13:	.asciiz "$t5"
reg14:	.asciiz "$t6"
reg15:	.asciiz "$t7"
reg16:	.asciiz "$s0"
reg17:	.asciiz "$s1"
reg18:	.asciiz "$s2"
reg19:	.asciiz "$s3"
reg20:	.asciiz "$s4"
reg21:	.asciiz "$s5"
reg22:	.asciiz "$s6"
reg23:	.asciiz "$s7"
reg24:	.asciiz "$t8"
reg25:	.asciiz "$t9"
reg26:	.asciiz "$k0"
reg27:	.asciiz "$k1"
reg28:	.asciiz "$gp"
reg29:	.asciiz "$sp"
reg30:	.asciiz "$fp"
reg31:	.asciiz "$ra"
reg:	.align 2
	.word reg0,reg1,reg2,reg3,reg4,reg5,reg6,reg7,reg8,reg9
	.word reg10,reg11,reg12,reg13,reg14,reg15,reg16,reg17,reg18,reg19
	.word reg20,reg21,reg22,reg23,reg24,reg25,reg26,reg27,reg28,reg29
	.word reg30,reg31
mbgez:	.asciiz "bgez"
mbgezal:	.asciiz "bgezal"
mbltz:	.asciiz "bltz"
mbltzal:	.asciiz "bltzal"
.text
main:
	li $v0,4
	la $a0,m1
	syscall	#打印输入提示符
	jal input
	move $s7,$s3	#保存指令数量
	jal change
	li $v0,11
	li $a0,10
	syscall	#回车
	lw $s6,dizhi	#PC
	la $s5,mcode2
	li $s4,0	#计数，判断指令是否输出完
again1:	li $v0,11
	li $a0,91
	syscall	#[
	move $v1,$s6
	jal wu0x	#地址
	li $v0,11
	li $a0,93	
	syscall	#]
	li $v0,11
	li $a0,32
	syscall	#空格
	lw $v1,0($s5)
	jal wu0x	#机器码
	li $v0,11
	li $a0,32
	syscall	#空格
	jal codesort	#mips代码
	addi $s6,$s6,4#PC+4
	addi $s5,$s5,4#下一条指令
	addi $s4,$s4,1
	beq $s4,$s7,end#指令输出完就结束
	li $v0,11
	li $a0,10
	syscall	#回车
	b again1
end:
	li $v0,10
	syscall





###########################################################################
#函数名：input
#最后修改时间：2026/5/18
#功能：读取机器码，将其存储到mcode16中，每个机器码以字符形式存储，占2个字
############################################################################
input:
	li $v0,8
	la $a0,huancun
	li $a1,1024
	syscall	#所有输入全部进入缓存
	la $t0,huancun
	la $t1,mcode16
	la $s0,zlhc	#每4字符即一个word一缓存
	li $s1,32	#空格ascii
	li $s2,0	#字符计数
	li $s3,0	#字计数，是指令数量的2倍
read1:	lb $t2,0($t0)
	addi $t0,$t0,1
	beq $t2,10,out1	#为空格直接去读下一个
	bne $t2,$s1,fenlei	#不是则进入分类
	b read1
fenlei:
	blt $t2,48,out1
	ble $t2,57,inhc1	#数字
	blt $t2,65,out1
	ble $t2,70,inhc1	#大写字母
	blt $t2,97,out1
	ble $t2,102,inhc1	#小写字母
	b out1
inhc1:	sb $t2,0($s0)		#进入缓存
	addi $s2,$s2,1	#字符计数+1
	beq $s2,4,in1		#满一个字了就去存
	addi $s0,$s0,1	#没满就存下一个字符
	b read1
in1:	li $s2,0		#字符计数归零
	la $s0,zlhc		#指针重新指向缓存的开头
	lw $a0,0($s0)		#取
	sw $a0,0($t1)		#存
	addi $s3,$s3,1	#字计数+1
	addi $t1,$t1,4	#指针向后移
	b read1
out1:	sra $s3,$s3,1		#除2得到指令条数
	li $v0,1
	move $a0,$s3
	syscall		
	li $v0,4
	la $a0,m2
	syscall		#打印指令条数
	jr $ra
#####################################################################################
#函数名：change
#最后修改时间：2026/5/19
#功能：将存储的16进制字符机器码变为二进制数值机器码存入mcode2
#########################################################################################
change:
	la $t0,mcode2
	la $t1,mcode16
	li $t2,0	#字节计数
	li $t3,0	#字计数
	li $t4,0	#临时数据存储
read2:	lb $t5,0($t1)
	addi $t1,$t1,1
	ble $t5,57,shuzi	#数字
	ble $t5,70,dazimu	#大写字母
	ble $t5,102,xiaozimu	#小写字母
	b out2
shuzi:	addi $t5,$t5,-48	#转为数值
	add $t4,$t4,$t5	#累加
	addi $t2,$t2,1	#字符计数+1
	beq $t2,8,do1		#满八个字符跳走
	sll $t4,$t4,4		#左移四位，腾空间
	b read2
dazimu:	addi $t5,$t5,-55	#转为数值
	add $t4,$t4,$t5
	addi $t2,$t2,1
	beq $t2,8,do1
	sll $t4,$t4,4
	b read2
xiaozimu:	addi $t5,$t5,-87	#转为数值
	add $t4,$t4,$t5
	addi $t2,$t2,1
	beq $t2,8,do1
	sll $t4,$t4,4
	b read2
do1:	li $t2,0		#重置字节计数
	sw $t4,0($t0)		#存机器码
	addi $t3,$t3,1	#指令条数+1
	beq $t3,$s7,out2	#转换为退出
	addi $t0,$t0,4	#没有则下一个
	li $t4,0
	b read2
out2:	jr $ra
	


#########################################################################
#函数名：wu0x
#最后修改时间：2026/5/21
#功能：将v1寄存器中的地址以无0x的格式输出
#################################################################################
wu0x:
	move $t0,$v1
	la $t1,hex_tab
	li $t4,0
read3:	andi $t2,$t0,0xf0000000
	srl $t2,$t2,28
	add $t3,$t1,$t2
	li $v0,11
	lb $a0,0($t3)
	syscall
	addi $t4,$t4,1
	sll $t0,$t0,4
	beq $t4,8,out3
	b read3
out3:	jr $ra

#####################################################################
#函数名：codesort
#最后修改时间：2026/5/25
#功能：由s5中的机器码判断出指令并打印
#######################################################################
codesort:	
	lw $t2,0($s5)
	andi $t0,$t2,0xfc000000	#取操作码
	srl $t0,$t0,26
	bgt $t0,46,yuejie
	beq $t0,0,rcode
ijcode:	beq $t0,1,ijsort1
	sll $t0,$t0,2
	li $v0,4
	lw $a0,ij($t0)
	syscall
	li $v0,11
	li $a0,32
	syscall	#空格
	srl $t0,$t0,2
	ble $t0,3,ijsort2
	ble $t0,5,ijsort3
	ble $t0,7,ijsort4
	ble $t0,14,ijsort5
	ble $t0,15,ijsort6
	b ijsort7
ijsort1:	andi $v1,$t2,0x001f0000
	srl $v1,$v1,16
	beq $v1,0,L1
	beq $v1,1,L2
	beq $v1,16,L3
	b L4
L1:	li $v0,4
	la $a0,mbltz
	syscall
	li $v0,11
	li $a0,32
	syscall	#空格
	andi $v1,$t2,0x03e00000
	srl $v1,$v1,21
	rout	#rs
	li $v0,11
	li $a0,44
	syscall	#,
	andi  $v1, $t2, 0x0000ffff
	sll   $v1, $v1, 16
	sra   $v1, $v1, 16
	sll   $v1, $v1, 2
	addi  $t4, $s6, 4
	addu  $v1, $v1, $t4
	li    $v0, 34
	move  $a0, $v1
	syscall	#由偏移量算出地址
	b out4
L2:	li $v0,4
	la $a0,mbgez
	syscall
	li $v0,11
	li $a0,32
	syscall	#空格
	andi $v1,$t2,0x03e00000
	srl $v1,$v1,21
	rout	#rs
	li $v0,11
	li $a0,44
	syscall	#,
	andi  $v1, $t2, 0x0000ffff
	sll   $v1, $v1, 16
	sra   $v1, $v1, 16
	sll   $v1, $v1, 2
	addi  $t4, $s6, 4
	addu  $v1, $v1, $t4
	li    $v0, 34
	move  $a0, $v1
	syscall	#由偏移量算出地址
	b out4
L3:	li $v0,4
	la $a0,mbltzal
	syscall
	li $v0,11
	li $a0,32
	syscall	#空格
	andi $v1,$t2,0x03e00000
	srl $v1,$v1,21
	rout	#rs
	li $v0,11
	li $a0,44
	syscall	#,
	andi  $v1, $t2, 0x0000ffff
	sll   $v1, $v1, 16
	sra   $v1, $v1, 16
	sll   $v1, $v1, 2
	addi  $t4, $s6, 4
	addu  $v1, $v1, $t4
	li    $v0, 34
	move  $a0, $v1
	syscall	#由偏移量算出地址
	b out4
L4:	li $v0,4
	la $a0,mbgezal
	syscall
	li $v0,11
	li $a0,32
	syscall	#空格
	andi $v1,$t2,0x03e00000
	srl $v1,$v1,21
	rout	#rs
	li $v0,11
	li $a0,44
	syscall	#,
	andi  $v1, $t2, 0x0000ffff
	sll   $v1, $v1, 16
	sra   $v1, $v1, 16
	sll   $v1, $v1, 2
	addi  $t4, $s6, 4
	addu  $v1, $v1, $t4
	li    $v0, 34
	move  $a0, $v1
	syscall	#由偏移量算出地址
	b out4
ijsort2:	andi  $v1, $t2, 0x03ffffff
	sll   $v1, $v1, 2
	addi  $t4, $s6, 4
	andi  $t4, $t4, 0xf0000000
	or    $v1, $v1, $t4
	li    $v0, 34
	move  $a0, $v1
	syscall	#J指令拼出地址
	b out4
ijsort3:	andi $v1,$t2,0x03e00000
	srl $v1,$v1,21
	rout	#rs
	li $v0,11
	li $a0,44
	syscall	#,
	andi $v1,$t2,0x001f0000
	srl $v1,$v1,16
	rout	#rt
	li $v0,11
	li $a0,44
	syscall	#,
	andi  $v1, $t2, 0x0000ffff
	sll   $v1, $v1, 16
	sra   $v1, $v1, 16
	sll   $v1, $v1, 2
	addi  $t4, $s6, 4
	addu  $v1, $v1, $t4
	li    $v0, 34
	move  $a0, $v1
	syscall	#由偏移量算出地址
	b out4
ijsort4:	andi $v1,$t2,0x03e00000
	srl $v1,$v1,21
	rout	#rs
	li $v0,11
	li $a0,44
	syscall	#,
	andi  $v1, $t2, 0x0000ffff
	sll   $v1, $v1, 16
	sra   $v1, $v1, 16
	sll   $v1, $v1, 2
	addi  $t4, $s6, 4
	addu  $v1, $v1, $t4
	li    $v0, 34
	move  $a0, $v1
	syscall	#由偏移量算出地址
	b out4
ijsort5:	andi $v1,$t2,0x001f0000
	srl $v1,$v1,16
	rout	#rt
	li $v0,11
	li $a0,44
	syscall	#,
	andi $v1,$t2,0x03e00000
	srl $v1,$v1,21
	rout	#rs
	li $v0,11
	li $a0,44
	syscall	#,
	li $v0,1
	andi $a0,$t2,0x0000ffff
	syscall	#imm
	b out4
ijsort6:	andi $v1,$t2,0x001f0000
	srl $v1,$v1,16
	rout	#rt
	li $v0,11
	li $a0,44
	syscall	#,
	li $v0,1
	andi $a0,$t2,0x0000ffff
	syscall	#imm
	b out4
ijsort7:	andi $v1,$t2,0x001f0000
	srl $v1,$v1,16
	rout	#rt
	li $v0,11
	li $a0,44
	syscall	#,
	li $v0,1
	andi $a0,$t2,0x0000ffff
	syscall	#imm
	li $v0,11
	li $a0,40
	syscall	#(
	andi $v1,$t2,0x03e00000
	srl $v1,$v1,21
	rout	#rs
	li $v0,11
	li $a0,41
	syscall	#)
	b out4
rcode:	andi $t1,$t2,0x0000003f	#取功能号
	bgt $t1,43,yuejie
	sll $t1,$t1,2
	li $v0,4
	lw $a0,r($t1)
	syscall
	li $v0,11
	li $a0,32
	syscall	#空格
	srl $t1,$t1,2
	ble $t1,3,rsort1
	ble $t1,7,rsort2
	ble $t1,8,rsort3
	ble $t1,9,rsort4
	ble $t1,12,rsort5
	ble $t1,16,rsort6
	ble $t1,17,rsort3
	ble $t1,18,rsort6
	ble $t1,19,rsort3
	ble $t1,27,rsort7
	b rsort8
rsort1:	andi $v1,$t2,0x0000f800
	srl $v1,$v1,11
	rout	#rd
	li $v0,11
	li $a0,44
	syscall	#,
	andi $v1,$t2,0x001f0000
	srl $v1,$v1,16
	rout	#rt
	li $v0,11
	li $a0,44
	syscall	#,
	andi $a0,$t2,0x000007c0
	srl $a0,$a0,6
	li $v0,1
	syscall	#sa
	b out4
rsort2:	andi $v1,$t2,0x0000f800
	srl $v1,$v1,11
	rout	#rd
	li $v0,11
	li $a0,44
	syscall	#,
	andi $v1,$t2,0x001f0000
	srl $v1,$v1,16
	rout	#rt
	li $v0,11
	li $a0,44
	syscall	#,
	andi $v1,$t2,0x03e00000
	srl $v1,$v1,21
	rout	#rs
	b out4
rsort3:	andi $v1,$t2,0x03e00000
	srl $v1,$v1,21
	rout	#rs
	b out4
rsort4:	andi $v1,$t2,0x0000f800
	srl $v1,$v1,11
	rout	#rd
	li $v0,11
	li $a0,44
	syscall	#,
	andi $v1,$t2,0x03e00000
	srl $v1,$v1,21
	rout	#rs
	b out4
rsort5:	b out4
rsort6:	andi $v1,$t2,0x0000f800
	srl $v1,$v1,11
	rout	#rd
	b out4
rsort7:	andi $v1,$t2,0x03e00000
	srl $v1,$v1,21
	rout	#rs
	li $v0,11
	li $a0,44
	syscall	#,
	andi $v1,$t2,0x001f0000
	srl $v1,$v1,16
	rout	#rt
	b out4
rsort8:	andi $v1,$t2,0x0000f800
	srl $v1,$v1,11
	rout	#rd
	li $v0,11
	li $a0,44
	syscall	#,
	andi $v1,$t2,0x03e00000
	srl $v1,$v1,21
	rout	#rs
	li $v0,11
	li $a0,44
	syscall	#,
	andi $v1,$t2,0x001f0000
	srl $v1,$v1,16
	rout	#rt
	b out4
yuejie:	li $v0,4
	la $a0,m3
	syscall
	b out4	#处理超界
fuyj:
out4:	jr $ra
	

###################################################################
#函数名：regout
#最后修改时间：2026/5/24
#功能：根据v1里的寄存器编号输出寄存器名称
####################################################################
regout:
	sll $v1,$v1,2
	li $v0,4
	lw $a0,reg($v1)
	syscall
	jr $ra
