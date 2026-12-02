	.file	"budget_planner.c"
	.intel_syntax noprefix
	.text
	.globl	calcTotal
	.def	calcTotal;	.scl	2;	.type	32;	.endef
calcTotal:
	push	rbp
	mov	rbp, rsp
	sub	rsp, 16
	mov	QWORD PTR 16[rbp], rcx
	mov	DWORD PTR -4[rbp], 0
	mov	DWORD PTR -8[rbp], 0
	jmp	.L2
.L3:
	mov	eax, DWORD PTR -8[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	mov	rax, QWORD PTR 16[rbp]
	add	rax, rdx
	mov	eax, DWORD PTR [rax]
	add	DWORD PTR -4[rbp], eax
	add	DWORD PTR -8[rbp], 1
.L2:
	cmp	DWORD PTR -8[rbp], 2
	jle	.L3
	mov	eax, DWORD PTR -4[rbp]
	leave
	ret
	.section .rdata,"dr"
	.align 8
.LC0:
	.ascii "\12Income: %d | Expenses: %d | Balance: %d\12\0"
	.align 8
.LC1:
	.ascii "WARNING: Expenses exceed income by %d!\12\0"
.LC2:
	.ascii "Status: Within income.\0"
	.align 8
.LC3:
	.ascii "Savings Goal (%d): Met for future family expenses!\12\0"
	.align 8
.LC4:
	.ascii "Savings Goal (%d): Short by %d.\12\0"
	.align 8
.LC5:
	.ascii "Category %d: OVER budget (%d / %d)\12\0"
.LC6:
	.ascii "Category %d: OK (%d / %d)\12\0"
	.text
	.globl	showSummary
	.def	showSummary;	.scl	2;	.type	32;	.endef
showSummary:
	push	rbp
	mov	rbp, rsp
	sub	rsp, 48
	mov	DWORD PTR 16[rbp], ecx
	mov	DWORD PTR 24[rbp], edx
	mov	QWORD PTR 32[rbp], r8
	mov	QWORD PTR 40[rbp], r9
	mov	rax, QWORD PTR 32[rbp]
	mov	rcx, rax
	call	calcTotal
	mov	DWORD PTR -8[rbp], eax
	mov	eax, DWORD PTR 16[rbp]
	sub	eax, DWORD PTR -8[rbp]
	mov	DWORD PTR -12[rbp], eax
	mov	r8d, DWORD PTR -12[rbp]
	mov	edx, DWORD PTR -8[rbp]
	mov	eax, DWORD PTR 16[rbp]
	lea	rcx, .LC0[rip]
	mov	r9d, r8d
	mov	r8d, edx
	mov	edx, eax
	call	__mingw_printf
	mov	eax, DWORD PTR -8[rbp]
	cmp	eax, DWORD PTR 16[rbp]
	jle	.L6
	mov	eax, DWORD PTR -8[rbp]
	sub	eax, DWORD PTR 16[rbp]
	lea	rcx, .LC1[rip]
	mov	edx, eax
	call	__mingw_printf
	jmp	.L7
.L6:
	lea	rax, .LC2[rip]
	mov	rcx, rax
	call	puts
.L7:
	mov	eax, DWORD PTR -12[rbp]
	cmp	eax, DWORD PTR 24[rbp]
	jl	.L8
	mov	eax, DWORD PTR 24[rbp]
	lea	rcx, .LC3[rip]
	mov	edx, eax
	call	__mingw_printf
	jmp	.L9
.L8:
	mov	eax, DWORD PTR 24[rbp]
	sub	eax, DWORD PTR -12[rbp]
	mov	edx, eax
	mov	eax, DWORD PTR 24[rbp]
	lea	rcx, .LC4[rip]
	mov	r8d, edx
	mov	edx, eax
	call	__mingw_printf
.L9:
	mov	DWORD PTR -4[rbp], 0
	jmp	.L10
.L13:
	mov	eax, DWORD PTR -4[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	mov	rax, QWORD PTR 32[rbp]
	add	rax, rdx
	mov	edx, DWORD PTR [rax]
	mov	eax, DWORD PTR -4[rbp]
	cdqe
	lea	rcx, 0[0+rax*4]
	mov	rax, QWORD PTR 40[rbp]
	add	rax, rcx
	mov	eax, DWORD PTR [rax]
	cmp	edx, eax
	jle	.L11
	mov	eax, DWORD PTR -4[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	mov	rax, QWORD PTR 40[rbp]
	add	rax, rdx
	mov	r8d, DWORD PTR [rax]
	mov	eax, DWORD PTR -4[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	mov	rax, QWORD PTR 32[rbp]
	add	rax, rdx
	mov	ecx, DWORD PTR [rax]
	mov	eax, DWORD PTR -4[rbp]
	lea	edx, 1[rax]
	lea	rax, .LC5[rip]
	mov	r9d, r8d
	mov	r8d, ecx
	mov	rcx, rax
	call	__mingw_printf
	jmp	.L12
.L11:
	mov	eax, DWORD PTR -4[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	mov	rax, QWORD PTR 40[rbp]
	add	rax, rdx
	mov	r8d, DWORD PTR [rax]
	mov	eax, DWORD PTR -4[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	mov	rax, QWORD PTR 32[rbp]
	add	rax, rdx
	mov	ecx, DWORD PTR [rax]
	mov	eax, DWORD PTR -4[rbp]
	lea	edx, 1[rax]
	lea	rax, .LC6[rip]
	mov	r9d, r8d
	mov	r8d, ecx
	mov	rcx, rax
	call	__mingw_printf
.L12:
	add	DWORD PTR -4[rbp], 1
.L10:
	cmp	DWORD PTR -4[rbp], 2
	jle	.L13
	nop
	nop
	leave
	ret
	.section .rdata,"dr"
.LC7:
	.ascii "Monthly income: \0"
.LC8:
	.ascii "%d\0"
	.align 8
.LC9:
	.ascii "Savings goal (future expenses): \0"
	.align 8
.LC10:
	.ascii "Set limits (1=Rent, 2=Groceries, 3=Entertainment):\0"
.LC11:
	.ascii "  Category %d limit: \0"
	.align 8
.LC12:
	.ascii "\12"
	.ascii "1. Add Expense  2. Summary  3. Exit\12Choice: \0"
.LC13:
	.ascii "Category (1-3) and amount: \0"
.LC14:
	.ascii "%d %d\0"
.LC15:
	.ascii "Invalid input.\0"
.LC16:
	.ascii "Goodbye!\0"
.LC17:
	.ascii "Invalid choice.\0"
	.text
	.globl	main
	.def	main;	.scl	2;	.type	32;	.endef
main:
	push	rbp
	mov	rbp, rsp
	sub	rsp, 80
	call	__main
	mov	DWORD PTR -8[rbp], 0
	mov	DWORD PTR -12[rbp], 0
	mov	DWORD PTR -16[rbp], 0
	mov	DWORD PTR -28[rbp], 0
	mov	DWORD PTR -24[rbp], 0
	mov	DWORD PTR -20[rbp], 0
	mov	DWORD PTR -40[rbp], 0
	mov	DWORD PTR -36[rbp], 0
	mov	DWORD PTR -32[rbp], 0
	lea	rax, .LC7[rip]
	mov	rcx, rax
	call	__mingw_printf
	lea	rax, -8[rbp]
	lea	rcx, .LC8[rip]
	mov	rdx, rax
	call	__mingw_scanf
	lea	rax, .LC9[rip]
	mov	rcx, rax
	call	__mingw_printf
	lea	rax, -12[rbp]
	lea	rcx, .LC8[rip]
	mov	rdx, rax
	call	__mingw_scanf
	lea	rax, .LC10[rip]
	mov	rcx, rax
	call	puts
	mov	DWORD PTR -4[rbp], 0
	jmp	.L15
.L16:
	mov	eax, DWORD PTR -4[rbp]
	lea	edx, 1[rax]
	lea	rax, .LC11[rip]
	mov	rcx, rax
	call	__mingw_printf
	lea	rax, -28[rbp]
	mov	edx, DWORD PTR -4[rbp]
	movsx	rdx, edx
	sal	rdx, 2
	add	rdx, rax
	lea	rax, .LC8[rip]
	mov	rcx, rax
	call	__mingw_scanf
	add	DWORD PTR -4[rbp], 1
.L15:
	cmp	DWORD PTR -4[rbp], 2
	jle	.L16
.L24:
	lea	rax, .LC12[rip]
	mov	rcx, rax
	call	__mingw_printf
	lea	rax, -16[rbp]
	lea	rcx, .LC8[rip]
	mov	rdx, rax
	call	__mingw_scanf
	mov	eax, DWORD PTR -16[rbp]
	cmp	eax, 3
	je	.L17
	cmp	eax, 3
	jg	.L18
	cmp	eax, 1
	je	.L19
	cmp	eax, 2
	je	.L20
	jmp	.L18
.L19:
	mov	DWORD PTR -44[rbp], 0
	mov	DWORD PTR -48[rbp], 0
	lea	rax, .LC13[rip]
	mov	rcx, rax
	call	__mingw_printf
	lea	rdx, -48[rbp]
	lea	rax, -44[rbp]
	lea	rcx, .LC14[rip]
	mov	r8, rdx
	mov	rdx, rax
	call	__mingw_scanf
	mov	eax, DWORD PTR -44[rbp]
	test	eax, eax
	jle	.L21
	mov	eax, DWORD PTR -44[rbp]
	cmp	eax, 3
	jg	.L21
	mov	eax, DWORD PTR -48[rbp]
	test	eax, eax
	jle	.L21
	mov	eax, DWORD PTR -44[rbp]
	sub	eax, 1
	cdqe
	mov	edx, DWORD PTR -40[rbp+rax*4]
	mov	eax, DWORD PTR -48[rbp]
	mov	ecx, DWORD PTR -44[rbp]
	sub	ecx, 1
	add	edx, eax
	movsx	rax, ecx
	mov	DWORD PTR -40[rbp+rax*4], edx
	jmp	.L23
.L21:
	lea	rax, .LC15[rip]
	mov	rcx, rax
	call	puts
	jmp	.L23
.L20:
	mov	edx, DWORD PTR -12[rbp]
	mov	eax, DWORD PTR -8[rbp]
	lea	r8, -28[rbp]
	lea	rcx, -40[rbp]
	mov	r9, r8
	mov	r8, rcx
	mov	ecx, eax
	call	showSummary
	jmp	.L23
.L17:
	lea	rax, .LC16[rip]
	mov	rcx, rax
	call	puts
	jmp	.L23
.L18:
	lea	rax, .LC17[rip]
	mov	rcx, rax
	call	puts
.L23:
	mov	eax, DWORD PTR -16[rbp]
	cmp	eax, 3
	jne	.L24
	mov	eax, 0
	leave
	ret
	.def	__main;	.scl	2;	.type	32;	.endef
	.ident	"GCC: (Rev13, Built by MSYS2 project) 15.2.0"
	.def	puts;	.scl	2;	.type	32;	.endef
