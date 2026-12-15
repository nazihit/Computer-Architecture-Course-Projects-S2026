	.file	"sort.c"
 # GNU C11 (MinGW.org GCC-6.3.0-1) version 6.3.0 (mingw32)
 #	compiled by GNU C version 6.3.0, GMP version 6.1.2, MPFR version 3.1.5, MPC version 1.0.3, isl version 0.15
 # GGC heuristics: --param ggc-min-expand=100 --param ggc-min-heapsize=131072
 # options passed:  -iprefix c:\mingw\bin\../lib/gcc/mingw32/6.3.0/ sort.c
 # -mtune=generic -march=i586 -auxbase-strip sort2.s -fverbose-asm
 # options enabled:  -faggressive-loop-optimizations
 # -fasynchronous-unwind-tables -fauto-inc-dec -fchkp-check-incomplete-type
 # -fchkp-check-read -fchkp-check-write -fchkp-instrument-calls
 # -fchkp-narrow-bounds -fchkp-optimize -fchkp-store-bounds
 # -fchkp-use-static-bounds -fchkp-use-static-const-bounds
 # -fchkp-use-wrappers -fcommon -fdelete-null-pointer-checks
 # -fdwarf2-cfi-asm -fearly-inlining -feliminate-unused-debug-types
 # -ffunction-cse -fgcse-lm -fgnu-runtime -fgnu-unique -fident
 # -finline-atomics -fira-hoist-pressure -fira-share-save-slots
 # -fira-share-spill-slots -fivopts -fkeep-inline-dllexport
 # -fkeep-static-consts -fleading-underscore -flifetime-dse
 # -flto-odr-type-merging -fmath-errno -fmerge-debug-strings -fpeephole
 # -fplt -fprefetch-loop-arrays -freg-struct-return
 # -fsched-critical-path-heuristic -fsched-dep-count-heuristic
 # -fsched-group-heuristic -fsched-interblock -fsched-last-insn-heuristic
 # -fsched-rank-heuristic -fsched-spec -fsched-spec-insn-heuristic
 # -fsched-stalled-insns-dep -fschedule-fusion -fsemantic-interposition
 # -fset-stack-executable -fshow-column -fsigned-zeros
 # -fsplit-ivs-in-unroller -fssa-backprop -fstdarg-opt
 # -fstrict-volatile-bitfields -fsync-libcalls -ftrapping-math
 # -ftree-cselim -ftree-forwprop -ftree-loop-if-convert -ftree-loop-im
 # -ftree-loop-ivcanon -ftree-loop-optimize -ftree-parallelize-loops=
 # -ftree-phiprop -ftree-reassoc -ftree-scev-cprop -funit-at-a-time
 # -funwind-tables -fverbose-asm -fzero-initialized-in-bss -m32 -m80387
 # -m96bit-long-double -maccumulate-outgoing-args -malign-double
 # -malign-stringops -mavx256-split-unaligned-load
 # -mavx256-split-unaligned-store -mfancy-math-387 -mfp-ret-in-387
 # -mieee-fp -mlong-double-80 -mms-bitfields -mno-red-zone -mno-sse4
 # -mpush-args -msahf -mstack-arg-probe -mstv -mvzeroupper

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
	pushl	%ebp	 #
	.cfi_def_cfa_offset 8
	.cfi_offset 5, -8
	movl	%esp, %ebp	 #,
	.cfi_def_cfa_register 5
	andl	$-16, %esp	 #,
	subl	$80, %esp	 #,
	call	___main	 #
	movl	$50, 24(%esp)	 #, arr
	movl	$-5, 28(%esp)	 #, arr
	movl	$18, 32(%esp)	 #, arr
	movl	$0, 36(%esp)	 #, arr
	movl	$-12, 40(%esp)	 #, arr
	movl	$85, 44(%esp)	 #, arr
	movl	$-1, 48(%esp)	 #, arr
	movl	$33, 52(%esp)	 #, arr
	movl	$7, 56(%esp)	 #, arr
	movl	$-20, 60(%esp)	 #, arr
	movl	$10, 68(%esp)	 #, n
	movl	$0, 76(%esp)	 #, i
	jmp	L2	 #
L6:
	movl	$0, 72(%esp)	 #, j
	jmp	L3	 #
L5:
	movl	72(%esp), %eax	 # j, tmp99
	movl	24(%esp,%eax,4), %edx	 # arr, _25
	movl	72(%esp), %eax	 # j, tmp100
	addl	$1, %eax	 #, _26
	movl	24(%esp,%eax,4), %eax	 # arr, _27
	cmpl	%eax, %edx	 # _27, _25
	jle	L4	 #,
	movl	72(%esp), %eax	 # j, tmp101
	movl	24(%esp,%eax,4), %eax	 # arr, tmp102
	movl	%eax, 64(%esp)	 # tmp102, temp
	movl	72(%esp), %eax	 # j, tmp103
	addl	$1, %eax	 #, _29
	movl	24(%esp,%eax,4), %edx	 # arr, _30
	movl	72(%esp), %eax	 # j, tmp104
	movl	%edx, 24(%esp,%eax,4)	 # _30, arr
	movl	72(%esp), %eax	 # j, tmp105
	leal	1(%eax), %edx	 #, _32
	movl	64(%esp), %eax	 # temp, tmp106
	movl	%eax, 24(%esp,%edx,4)	 # tmp106, arr
L4:
	addl	$1, 72(%esp)	 #, j
L3:
	movl	68(%esp), %eax	 # n, tmp107
	subl	76(%esp), %eax	 # i, _23
	subl	$1, %eax	 #, _24
	cmpl	72(%esp), %eax	 # j, _24
	jg	L5	 #,
	addl	$1, 76(%esp)	 #, i
L2:
	movl	68(%esp), %eax	 # n, tmp108
	subl	$1, %eax	 #, _21
	cmpl	76(%esp), %eax	 # i, _21
	jg	L6	 #,
	movl	$0, 76(%esp)	 #, i
	jmp	L7	 #
L8:
	movl	76(%esp), %eax	 # i, tmp109
	movl	24(%esp,%eax,4), %eax	 # arr, _37
	movl	%eax, 4(%esp)	 # _37,
	movl	$LC0, (%esp)	 #,
	call	_printf	 #
	addl	$1, 76(%esp)	 #, i
L7:
	movl	76(%esp), %eax	 # i, tmp110
	cmpl	68(%esp), %eax	 # n, tmp110
	jl	L8	 #,
	movl	$10, (%esp)	 #,
	call	_putchar	 #
	movl	$0, %eax	 #, _41
	leave
	.cfi_restore 5
	.cfi_def_cfa 4, 4
	ret
	.cfi_endproc
LFE10:
	.ident	"GCC: (MinGW.org GCC-6.3.0-1) 6.3.0"
	.def	_printf;	.scl	2;	.type	32;	.endef
	.def	_putchar;	.scl	2;	.type	32;	.endef
