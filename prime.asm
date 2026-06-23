#####################主程序##############################
#程序名称：素数
#程序员：刘潜浩
#最后更改时间：2026/4/29
#功能描述：
#输出大于等于N的第一个素数
###########################################################
#寄存器使用：                                                                                         
#s0=N
#s1=X
#t0=1
#########################################################
.data
prime_tab:	.space 14000
j1:	.asciiz "prime created.The last 10 prime is:\n"
j2:	.asciiz "Please input N:"
j3:	.asciiz "The next prime is "
.text
main:	
	jal	CreatePrime		#创建表格
	li	$v0,4
	la	$a0,j2
	syscall			#打印输入提示
	li	$v0,5		
	syscall			
	move	$s0,$v0		#输入N
	li	$t0,1
	ble	$s0,$t0,end		#小于等于1直接结束
	move	$a0,$s0
	jal	NextPrime
	move	$s1,$v0		#得到X
	li	$v0,4
	la	$a0,j3
	syscall			#打印输出提示字符串
	li	$v0,1
	move	$a0,$s1		
	syscall			#打印X
end:	li	$v0,10
	syscall			#结束
###############函数1####################################
#函数名：CreatePrime
#最后修改时间：2026/4/29
#######################################################
#功能描述：
#创建3到65536的素数表
########################################################
#寄存器使用
#t1=i
#t2=j
#t3=k
#t4=65536
#t5=k*k
#t6=i%k
#s2=&prime_tab
####################################################################
#C代码：
#	int i,j,k;
#	for(i=5,j=1;i<65536;i+=2)
#	{
#		for(k=3;k*k<=i;k+=2)
#		if(i%k==0) break;
#		if(k*k>i) prime[j++]=i;
#	}
#	cout<<j<<"prime created.The last 10 prime is:\n";
#	for(i=j-10;i<j;i++) cout<<prime[i]<<' ';
#	cout<<'\n';
#	return 0;
#####################################################################
CreatePrime:	
	li	$t1,3
	la	$s2,prime_tab
	sh	$t1,0($s2)		#prime_tab[0]=3
	li	$t2,1		#j=1
	li	$t4,65536	
again1:	addi	$t1,$t1,2
	bge	$t1,$t4,next		#如果i>=65536,跳出外循环
	li	$t3,3		#k=3
again2:	mul	$t5,$t3,$t3
	rem	$t6,$t1,$t3
	beqz	$t6,out		#如果i%k等于0,跳出内循环
	addi	$t3,$t3,2		#k+=2
	ble	$t5,$t1,again2	#如果k*k<=i,继续内循环
out:	ble	$t5,$t1,again1	#如果k*k<=i,进入下一轮外循环
	addi	$s2,$s2,2
	sh	$t1,0($s2)		#prime_tab[j]=i
	addi	$t2,$t2,1		#j++
	b	again1
next:	li	$v0,1
	move	$a0,$t2
	syscall			#输出j
	li	$v0,4
	la	$a0,j1
	syscall			#输出提示字符串
	addi	$t1,$s2,-20
again4:	addi	$t1,$t1,2
	bgt	$t1,$s2,next3
	li	$v0,1
	lhu	$a0,0($t1)
	syscall
	li	$v0,11
	li	$a0,32
	syscall
	b	again4
next3:	li	$v0,11
	li	$a0,13
	syscall			#输出后十个素数
	jr	$ra
########################函数2########################################
#函数名：NextPrime
#最后修改时间：2026/4/29
#####################################################################
#功能描述：
#找到大于等于N的下一个素数
#####################################################################
#寄存器使用：
#t1=&prime_tab
#t2=6541
#t3=i
#t4=prime[i]
#t5=j%2
#a0=N
#v0=X
#######################################################################
#C代码：
#int NextPrime(N) 
#{
#	unsigned int X=N;	
#	for(int i=0;;i++,X++)
#{
#		if(j%2==0) continue;
#		int j=0
#		else for(;j<6541;j++)
#			if(X%prime[j]=0)break;
#		if(j>=6541) break;
#}
#	return X;
#}
#######################################################################
NextPrime:
	la	$t1,prime_tab
	li	$t2,6541
	li	$t3,-1
again3:	addi	$t3,$t3,1
	remu	
	b
	b	next2		#大于N直接返回X
next2:	jr	$ra
	
