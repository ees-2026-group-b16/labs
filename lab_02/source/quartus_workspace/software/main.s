	.file	"main.c"
	.section	.text
.Ltext0:
	.cfi_sections	.debug_frame
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC0:
	.string	"%x - %c [PARITY: %x == %x]\n"
	.section	.text.startup,"ax",@progbits
	.align	2
	.global	main
	.type	main, @function
main:
.LFB0:
	.file 1 "main.c"
	.loc 1 180 0
	.cfi_startproc
.LVL0:
	addi	sp, sp, -24
	.cfi_def_cfa_offset 24
	stw	r18, 12(sp)
	stw	r16, 4(sp)
	.cfi_offset 18, -12
	.cfi_offset 16, -20
	.loc 1 186 0
	movhi	r18, 2048
	.loc 1 185 0
	movhi	r16, 2048
	.loc 1 180 0
	stw	r19, 16(sp)
	stw	r17, 8(sp)
	stw	ra, 20(sp)
	.cfi_offset 19, -8
	.cfi_offset 17, -16
	.cfi_offset 31, -4
	.loc 1 185 0
	addi	r16, r16, 4272
	.loc 1 186 0
	addi	r18, r18, 4368
	.loc 1 183 0
	mov	r7, zero
	mov	r3, zero
	mov	r6, zero
	.loc 1 185 0
	movi	r17, 1
	.loc 1 202 0
	movi	r19, 9
.LVL1:
.L2:
	.loc 1 185 0
	stwio	r17, 0(r16)
	.loc 1 186 0
	ldwio	r2, 0(r18)
	andi	r2, r2, 1
.LVL2:
	.loc 1 187 0
	stwio	zero, 0(r16)
.LVL3:
	.loc 1 189 0
	beq	r2, zero, .L3
	.loc 1 189 0 is_stmt 0 discriminator 1
	beq	r3, zero, .L2
.L4:
	.loc 1 209 0 is_stmt 1
	addi	r4, r3, -1
	sll	r4, r2, r4
	.loc 1 202 0
	blt	r19, r3, .L9
	.loc 1 210 0
	xor	r7, r7, r2
.LVL4:
	.loc 1 209 0
	or	r6, r6, r4
.LVL5:
	.loc 1 211 0
	addi	r3, r3, 1
.LVL6:
	br	.L2
.LVL7:
.L3:
	.loc 1 190 0
	bne	r3, zero, .L4
	.loc 1 192 0
#APP
#  192 "main.c" 1
	nop
#  0 "" 2
	.loc 1 193 0
#  193 "main.c" 1
	nop
#  0 "" 2
	.loc 1 194 0
#  194 "main.c" 1
	nop
#  0 "" 2
	.loc 1 195 0
#  195 "main.c" 1
	nop
#  0 "" 2
	.loc 1 196 0
#  196 "main.c" 1
	nop
#  0 "" 2
	.loc 1 197 0
#  197 "main.c" 1
	nop
#  0 "" 2
	.loc 1 198 0
#  198 "main.c" 1
	nop
#  0 "" 2
	.loc 1 199 0
#  199 "main.c" 1
	nop
#  0 "" 2
	.loc 1 200 0
#  200 "main.c" 1
	nop
#  0 "" 2
	.loc 1 191 0
#NO_APP
	movi	r3, 1
	br	.L2
.L9:
.LVL8:
	.loc 1 204 0
	movhi	r4, %hiadj(.LC0)
	mov	r5, r6
	addi	r4, r4, %lo(.LC0)
	stw	r2, 0(sp)
	call	printf
.LVL9:
	.loc 1 206 0
	mov	r7, zero
	.loc 1 203 0
	mov	r3, zero
	.loc 1 205 0
	mov	r6, zero
	br	.L2
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.section	.text
.Letext0:
	.file 2 "c:\\users\\yse\\desktop\\lab_02_bsp\\hal\\inc\\alt_types.h"
	.file 3 "c:\\intelfpga_lite\\18.1\\nios2eds\\bin\\gnu\\h-x86_64-mingw32\\nios2-elf\\include\\stdio.h"
	.section	.debug_info,"",@progbits
.Ldebug_info0:
	.4byte	0x108
	.2byte	0x4
	.4byte	.Ldebug_abbrev0
	.byte	0x4
	.uleb128 0x1
	.4byte	.LASF15
	.byte	0xc
	.4byte	.LASF16
	.4byte	.LASF17
	.4byte	.Ldebug_ranges0+0
	.4byte	0
	.4byte	.Ldebug_line0
	.uleb128 0x2
	.byte	0x1
	.byte	0x6
	.4byte	.LASF0
	.uleb128 0x2
	.byte	0x1
	.byte	0x8
	.4byte	.LASF1
	.uleb128 0x2
	.byte	0x2
	.byte	0x5
	.4byte	.LASF2
	.uleb128 0x2
	.byte	0x2
	.byte	0x7
	.4byte	.LASF3
	.uleb128 0x2
	.byte	0x4
	.byte	0x5
	.4byte	.LASF4
	.uleb128 0x2
	.byte	0x4
	.byte	0x7
	.4byte	.LASF5
	.uleb128 0x2
	.byte	0x8
	.byte	0x5
	.4byte	.LASF6
	.uleb128 0x2
	.byte	0x8
	.byte	0x7
	.4byte	.LASF7
	.uleb128 0x3
	.byte	0x4
	.byte	0x5
	.string	"int"
	.uleb128 0x2
	.byte	0x4
	.byte	0x7
	.4byte	.LASF8
	.uleb128 0x2
	.byte	0x8
	.byte	0x4
	.4byte	.LASF9
	.uleb128 0x2
	.byte	0x4
	.byte	0x7
	.4byte	.LASF10
	.uleb128 0x2
	.byte	0x1
	.byte	0x6
	.4byte	.LASF11
	.uleb128 0x4
	.4byte	.LASF18
	.byte	0x2
	.byte	0x29
	.4byte	0x2c
	.uleb128 0x5
	.4byte	.LASF19
	.byte	0x1
	.byte	0xb3
	.4byte	0x5d
	.4byte	.LFB0
	.4byte	.LFE0-.LFB0
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x100
	.uleb128 0x6
	.4byte	.LASF12
	.byte	0x1
	.byte	0xb5
	.4byte	0x5d
	.byte	0xa
	.uleb128 0x7
	.string	"val"
	.byte	0x1
	.byte	0xb7
	.4byte	0x5d
	.4byte	.LLST0
	.uleb128 0x8
	.4byte	.LASF13
	.byte	0x1
	.byte	0xb7
	.4byte	0x5d
	.4byte	.LLST1
	.uleb128 0x7
	.string	"cnt"
	.byte	0x1
	.byte	0xb7
	.4byte	0x5d
	.4byte	.LLST2
	.uleb128 0x8
	.4byte	.LASF14
	.byte	0x1
	.byte	0xb7
	.4byte	0x5d
	.4byte	.LLST3
	.uleb128 0x9
	.4byte	.LVL9
	.4byte	0x100
	.uleb128 0xa
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x5
	.byte	0x3
	.4byte	.LC0
	.byte	0
	.byte	0
	.uleb128 0xb
	.4byte	.LASF20
	.4byte	.LASF20
	.byte	0x3
	.byte	0xd7
	.byte	0
	.section	.debug_abbrev,"",@progbits
.Ldebug_abbrev0:
	.uleb128 0x1
	.uleb128 0x11
	.byte	0x1
	.uleb128 0x25
	.uleb128 0xe
	.uleb128 0x13
	.uleb128 0xb
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x1b
	.uleb128 0xe
	.uleb128 0x55
	.uleb128 0x17
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x10
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0x2
	.uleb128 0x24
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3e
	.uleb128 0xb
	.uleb128 0x3
	.uleb128 0xe
	.byte	0
	.byte	0
	.uleb128 0x3
	.uleb128 0x24
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3e
	.uleb128 0xb
	.uleb128 0x3
	.uleb128 0x8
	.byte	0
	.byte	0
	.uleb128 0x4
	.uleb128 0x16
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x5
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x87
	.uleb128 0x19
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x6
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x2117
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x6
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x1c
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x7
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0x8
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0x9
	.uleb128 0x4109
	.byte	0x1
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x31
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xa
	.uleb128 0x410a
	.byte	0
	.uleb128 0x2
	.uleb128 0x18
	.uleb128 0x2111
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0xb
	.uleb128 0x2e
	.byte	0
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3c
	.uleb128 0x19
	.uleb128 0x6e
	.uleb128 0xe
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.byte	0
	.byte	0
	.byte	0
	.section	.debug_loc,"",@progbits
.Ldebug_loc0:
.LLST0:
	.4byte	.LVL2
	.4byte	.LVL9-1
	.2byte	0x1
	.byte	0x52
	.4byte	0
	.4byte	0
.LLST1:
	.4byte	.LVL0
	.4byte	.LVL1
	.2byte	0x2
	.byte	0x30
	.byte	0x9f
	.4byte	.LVL1
	.4byte	.LVL9-1
	.2byte	0x1
	.byte	0x56
	.4byte	.LVL9
	.4byte	.LFE0
	.2byte	0x2
	.byte	0x30
	.byte	0x9f
	.4byte	0
	.4byte	0
.LLST2:
	.4byte	.LVL0
	.4byte	.LVL1
	.2byte	0x2
	.byte	0x30
	.byte	0x9f
	.4byte	.LVL1
	.4byte	.LVL3
	.2byte	0x1
	.byte	0x53
	.4byte	.LVL3
	.4byte	.LVL6
	.2byte	0x2
	.byte	0x31
	.byte	0x9f
	.4byte	.LVL6
	.4byte	.LVL7
	.2byte	0x1
	.byte	0x53
	.4byte	.LVL7
	.4byte	.LVL8
	.2byte	0x2
	.byte	0x31
	.byte	0x9f
	.4byte	.LVL8
	.4byte	.LFE0
	.2byte	0x2
	.byte	0x30
	.byte	0x9f
	.4byte	0
	.4byte	0
.LLST3:
	.4byte	.LVL0
	.4byte	.LVL1
	.2byte	0x2
	.byte	0x30
	.byte	0x9f
	.4byte	.LVL1
	.4byte	.LVL4
	.2byte	0x1
	.byte	0x57
	.4byte	.LVL5
	.4byte	.LVL9-1
	.2byte	0x1
	.byte	0x57
	.4byte	.LVL9
	.4byte	.LFE0
	.2byte	0x2
	.byte	0x30
	.byte	0x9f
	.4byte	0
	.4byte	0
	.section	.debug_aranges,"",@progbits
	.4byte	0x1c
	.2byte	0x2
	.4byte	.Ldebug_info0
	.byte	0x4
	.byte	0
	.2byte	0
	.2byte	0
	.4byte	.LFB0
	.4byte	.LFE0-.LFB0
	.4byte	0
	.4byte	0
	.section	.debug_ranges,"",@progbits
.Ldebug_ranges0:
	.4byte	.LFB0
	.4byte	.LFE0
	.4byte	0
	.4byte	0
	.section	.debug_line,"",@progbits
.Ldebug_line0:
	.section	.debug_str,"MS",@progbits,1
.LASF6:
	.string	"long long int"
.LASF8:
	.string	"unsigned int"
.LASF16:
	.string	"main.c"
.LASF19:
	.string	"main"
.LASF18:
	.string	"alt_u8"
.LASF5:
	.string	"long unsigned int"
.LASF7:
	.string	"long long unsigned int"
.LASF1:
	.string	"unsigned char"
.LASF11:
	.string	"char"
.LASF12:
	.string	"total_bits"
.LASF13:
	.string	"result"
.LASF4:
	.string	"long int"
.LASF15:
	.string	"GNU C11 5.3.0 -mno-hw-div -mno-hw-mul -mno-hw-mulx -mgpopt=global -g -O3"
.LASF10:
	.string	"sizetype"
.LASF3:
	.string	"short unsigned int"
.LASF20:
	.string	"printf"
.LASF14:
	.string	"parity"
.LASF9:
	.string	"long double"
.LASF17:
	.string	"C:\\\\Users\\\\yse\\\\Desktop\\\\lab_02"
.LASF2:
	.string	"short int"
.LASF0:
	.string	"signed char"
	.ident	"GCC: (Altera 18.1 Build 625) 5.3.0"
