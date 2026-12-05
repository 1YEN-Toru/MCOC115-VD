// ================================
//	Neodymium
//		all instructions self test
//		(c) 2026	1YEN Toru
//
//
//		2026/12/05	ver.1.00
//
// ================================
asm		"mcoc_irom.mem"
#asm		"asm_ndym.v"
mode	Neodymium
incl	"mcoc115.incl"
# ================================
# constants
equ		poly_cpu_id,2					// CPU# to be test
equ		stx_ram_adr,iomedat0			// st[lwb] test needs RAM (0=not test)
#equ	stx_ram_adr,sramtop+4			// memory access to 24 bit address area
# ================================


// ================================
// initial check
// ================================
// check CPU#
and		CPU_STS,sama_sts_id_15
dupl
njmp	self_do_test
sub		poly_cpu_id
dupl
njmp	self_do_test
// not a target CPU#, halt
pop
pause
halt
self_do_test:
pop

// check STK_PTR
psei	STK_PTR
cjmp	tstfail

#%// to check for saturation decrease of Sp
#%stw	simc_smsn,simctrl				// ignore stack under / over run
#%pop
#%pop
#%pop
#%pop
#%psei	STK_PTR
#%cjmp	tstfail

// ================================
// check STK_SIZ
cmp		STK_SIZ,8
and		sama_cmp_cf
cjmp	tstfail

// ================================
// set guard data
push	0x7654_3210


// ================================
// IM (immediate) type instructions
// ================================
// sldi
// push 0x0987_6543
psei	0
sldi	0x4c							// **
sldi	0x1d							// **
sldi	0x4a							// **
sldi	0x43							// **
dupl
njmp	tstfail
sub		[sldi_dat]
cjmp	tstfail

// data pool
jmp		sldi_pool
align	2
sldi_dat:
datl	0x0987_6543
sldi_pool:


// ================================
// P0 (0 pop) type instructions
// ================================
// psei
psei	0								// **
psei	3								// **
njmp	tstfail
cjmp	tstfail
psei	CORE_ID							// **
sub		0x0600
cjmp	tstfail

// ================================
// nop
nop										// **

##// ================================
##// pause
##// need IRQ control to verify pause instruction
##pause									// **

##// ================================
##// copr
##// need coprocessor to verify copr instruction
##copr	10,3,mulu						// **


// ================================
// P1 (1 pop) type instructions
// ================================
// not
not		0x0000_0000						// **
sub		0xffff_ffff
cjmp	tstfail
not		0xaaaa_aaaa						// **
sub		0x5555_5555
cjmp	tstfail

// ================================
// exchw
exchw	0x6789_abcd						// **
sub		0x8967_cdab
cjmp	tstfail

// ================================
// lsl
lsl		0x1357_9bdf						// **
sub		0x26af_37be
cjmp	tstfail

// ================================
// lsr
lsr		0x8765_4321						// **
sub		0x43b2_a190
cjmp	tstfail

// ================================
// asr
asr		0xfedc_ba98						// **
sub		0xff6e_5d4c
cjmp	tstfail

// ================================
// neg
neg		0x8000_0000						// **
sub		0x8000_0000
cjmp	tstfail
neg		123								// **
sub		-123
cjmp	tstfail
neg		-987							// **
sub		987
cjmp	tstfail

// ================================
// exchl
exchl	0x1357_9bdf
sub		0x9bdf_1357
cjmp	tstfail

// ================================
// ldl
ldl		ldl_dat							// **
sub		0x33cc_aa55
cjmp	tstfail

// data pool
jmp		ldl_pool
align	4
ldl_dat:
datl	0x33cc_aa55
ldl_pool:

// ================================
// ldw
ldw		ldw_dat							// **
sub		0xaa55
cjmp	tstfail

// data pool
jmp		ldw_pool
align	2
ldw_dat:
datw	0xaa55
ldw_pool:

// ================================
// ldb
ldb		ldb_dat							// **
add		ldb_dat,1
ldb										// **
sub		0x99
cjmp	tstfail
sub		0x66
cjmp	tstfail

// data pool
jmp		ldb_pool
align	2
ldb_dat:
datw	0x6699
ldb_pool:

// ================================
// jal
jal		0xbbbb,PRG_CNT,jal_adr_1		// **
jmp		tstfail
jal_adr_1:
sub		4
sub
cjmp	tstfail
sub		0xbbbb
cjmp	tstfail

// ================================
// jmp
jmp		0x1111,jmp_adr_1				// **
jmp_adr_2:
jmp		0x3333,jmp_adr_3				// **
jmp_adr_1:
jmp		0x2222,jmp_adr_2				// **
jmp_adr_3:
sub		0x3333
cjmp	tstfail
sub		0x2222
cjmp	tstfail
sub		0x1111
cjmp	tstfail

// ================================
// ijal
cjmp	INT_VEC,tstfail
ijal	tstfail							// **
sub		INT_VEC,tstfail
cjmp	tstfail
ijal	0								// **
cjmp	INT_VEC,tstfail

// ================================
// ijmp
ijmp	0xabcd,ijmp_rtn_addr			// **
jmp		tstfail
ijmp_rtn_addr:
sub		0xabcd
cjmp	tstfail

// ================================
// dupl
dupl	0x2468_1357,0xace0_9bdf			// **
sub		0xace0_9bdf
cjmp	tstfail
sub		0xace0_9bdf
cjmp	tstfail
sub		0x2468_1357
cjmp	tstfail

// ================================
// pop
pop		0x1357_2468,0x9bdf_ace0			// **
sub		0x1357_2468
cjmp	tstfail


// ================================
// P2 (2 pop) type instructions
// ================================
// and
and		0xf00f_fff0,0x690f_3a5c			// **
sub		0x600f_3a50
cjmp	tstfail

// ================================
// or
or		0xa5f0_c396,0x000f_f00f			// **
sub		0xa5ff_f39f
cjmp	tstfail

// ================================
// eor
eor		0xc60f_5a39,0x5c90_a36f			// **
sub		0x9a9f_f956
cjmp	tstfail

// ================================
// add
add		0x4567_89ab,0x0123_4567			// **
sub		0x468a_cf12
cjmp	tstfail

// ================================
// sub
sub		0xeca8_fdb9,0x7531_8642			// **
cmp		0x7777_7777
and		sama_cmp_zf
njmp	tstfail

// ================================
// cmp
cmp		0x0246_8ace,0x3579_bdf1			// **
and		sama_cmp_nf
njmp	tstfail
cmp		0x0000_0000,0x0987_6543			// **
and		sama_cmp_cf
njmp	tstfail
cmp		0x8000_0000,0x0000_0001			// **
and		sama_cmp_vf
njmp	tstfail
cmp		0xaaaa_aaaa,0xaaaa_aaaa			// **
and		sama_cmp_zf
njmp	tstfail
cmp		0x8765_4321,0x1234_5678			// **
and		sama_cmp_sf
njmp	tstfail

// ================================
// stl
push	stx_ram_adr
njmp	stl_skip
stl		0x33cc_690f,stx_ram_adr			// **
sub		[stx_ram_adr],0x33cc_690f
cjmp	tstfail
stl		0xaa55_87e1,stx_ram_adr			// **
sub		[stx_ram_adr],0xaa55_87e1
cjmp	tstfail
stl_skip:

// ================================
// stw
push	stx_ram_adr
njmp	stw_skip
stw		0x33cc,stx_ram_adr				// **
ldw		stx_ram_adr
sub		0x33cc
cjmp	tstfail
stw		0xaa55,stx_ram_adr				// **
ldw		stx_ram_adr
sub		0xaa55
cjmp	tstfail
stw_skip:

// ================================
// stb
push	stx_ram_adr
njmp	stb_skip
stb		0xaa,stx_ram_adr				// **
stb		0x55,stx_ram_adr+1				// **
ldw		stx_ram_adr
sub		0xaa55
cjmp	tstfail
stb_skip:

// ================================
// cjmp
cjmp	0,tstfail						// **
cjmp	1,cjmp_pass						// **
jmp		tstfail
cjmp_pass:

// ================================
// njmp
njmp	1,tstfail						// **
njmp	0,njmp_pass						// **
jmp		tstfail
njmp_pass:

// ================================
// swap
swap	0xabcd_2468,0x1234_9876			// **
sub		0xabcd_2468
cjmp	tstfail
sub		0x1234_9876
cjmp	tstfail


// ================================
// end of test
// ================================
// check guard data
sub		0x7654_3210
cjmp	tstfail

// ================================
// check STK_PTR
psei	STK_PTR
cjmp	tstfail
jmp		tstpass


// ================================
tstneut:
push	simneut							// neutral: LED=green
jmp		tstfnsh
tstpass:
push	simpass							// pass: LED=blue
jmp		tstfnsh
tstfail:
push	simfail							// fail: LED=red
tstfnsh:
stw		simfnsh
pause
halt
nop
// ================================
