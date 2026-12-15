	.file	"sort.c"
	.def	___main;	.scl	2;	.type	32;	.endef
	.section .rdata,"dr"
LC0:
	.ascii "%d \0"
	.text
	.globl	_main
	.def	_main;	.scl	2;	.type	32;	.endef
_main:
LFB10:
	.cfi_startproc
	pushl	%ebp
	.cfi_def_cfa_offset 8
	.cfi_offset 5, -8
	movl	%esp, %ebp
	.cfi_def_cfa_register 5
	andl	$-16, %esp
	subl	$80, %esp
	call	___main
	movl	$50, 24(%esp)
	movl	$-5, 28(%esp)
	movl	$18, 32(%esp)
	movl	$0, 36(%esp)
	movl	$-12, 40(%esp)
	movl	$85, 44(%esp)
	movl	$-1, 48(%esp)
	movl	$33, 52(%esp)
	movl	$7, 56(%esp)
	movl	$-20, 60(%esp)
	movl	$10, 68(%esp)
	movl	$0, 76(%esp)
	jmp	L2
L6:
	movl	$0, 72(%esp)
	jmp	L3
L5:
	movl	72(%esp), %eax
	movl	24(%esp,%eax,4), %edx
	movl	72(%esp), %eax
	addl	$1, %eax
	movl	24(%esp,%eax,4), %eax
	cmpl	%eax, %edx
	jle	L4
	movl	72(%esp), %eax
	movl	24(%esp,%eax,4), %eax
	movl	%eax, 64(%esp)
	movl	72(%esp), %eax
	addl	$1, %eax
	movl	24(%esp,%eax,4), %edx
	movl	72(%esp), %eax
	movl	%edx, 24(%esp,%eax,4)
	movl	72(%esp), %eax
	leal	1(%eax), %edx
	movl	64(%esp), %eax
	movl	%eax, 24(%esp,%edx,4)
L4:
	addl	$1, 72(%esp)
L3:
	movl	68(%esp), %eax
	subl	76(%esp), %eax
	subl	$1, %eax
	cmpl	72(%esp), %eax
	jg	L5
	addl	$1, 76(%esp)
L2:
	movl	68(%esp), %eax
	subl	$1, %eax
	cmpl	76(%esp), %eax
	jg	L6
	movl	$0, 76(%esp)
	jmp	L7
L8:
	movl	76(%esp), %eax
	movl	24(%esp,%eax,4), %eax
	movl	%eax, 4(%esp)
	movl	$LC0, (%esp)
	call	_printf
	addl	$1, 76(%esp)
L7:
	movl	76(%esp), %eax
	cmpl	68(%esp), %eax
	jl	L8
	movl	$10, (%esp)
	call	_putchar
	movl	$0, %eax
	leave
	.cfi_restore 5
	.cfi_def_cfa 4, 4
	ret
	.cfi_endproc
LFE10:
	.ident	"GCC: (MinGW.org GCC-6.3.0-1) 6.3.0"
	.def	_printf;	.scl	2;	.type	32;	.endef
	.def	_putchar;	.scl	2;	.type	32;	.endef
