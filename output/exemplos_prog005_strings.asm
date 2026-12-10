.data
.align 3
_RT_POW10: .double 1.0, 10.0, 100.0, 1000.0, 10000.0, 100000.0, 1000000.0, 10000000.0, 100000000.0, 1000000000.0, 10000000000.0, 100000000000.0, 1000000000000.0, 10000000000000.0, 100000000000000.0, 1000000000000000.0, 10000000000000000.0, 100000000000000000.0, 1000000000000000000.0, 10000000000000000000.0, 100000000000000000000.0, 1000000000000000000000.0, 10000000000000000000000.0
_RT_ZERO: .double 0.0
_RT_ONE: .double 1.0
_RT_TEN: .double 10.0
_RT_HALF: .double 0.5
_RT_MAGIC: .double 4503599627370496.0
_RT_TWO32: .double 4294967296.0
_RT_EPSA: .double 0.000000001
_RT_EPSR: .double 0.000000000000002
_RT_EPSC: .double 0.000000000001
_RT_THOUSAND: .double 1000.0
_RT_DAY: .double 86400.0
.align 2
_RT_EXC: .word 0
_RT_DIVZ: .word 0
_RT_UPTR: .word 0
_RT_PSTK_GUARD: .word -1, 0
_RT_PSTK: .space 8192
_RT_PSP: .word _RT_PSTK
_RT_OVFMSG: .asciiz "libcob: error: stack overflow, possible PERFORM depth exceeded\n"
_RT_INBUF: .space 1028
_RT_SIBUF: .space 1024
_RT_SIPOS: .word 0, 0, 0
_RT_EDBUF: .space 64
_RT_NUMBUF: .space 64
_RT_IP: .space 64
_RT_DT: .space 40
_RT_DECPT: .byte '.'
_NL: .asciiz "\n"
_RT_ERRMSG1: .asciiz "libcob: error: file status "
_RT_ERRMSG2: .asciiz " for file "
.align 2
_RT_TZOFF: .word -10800
_RT_FIXDT: .word 0, 0, 0, 0, 0, 0, 0, 0, 0
_RT_ARGS: .space 128
_RT_TMPI: .word 0
_RT_USRC: .word 0
_RT_ULEN: .word 0
.align 3
K0: .double 0
.align 2
_FB0: .space 1024
_FB1: .space 1024
_FB2: .space 1024
_FB3: .space 1024
_FB4: .space 1024
_FB5: .space 1024
_FB6: .space 1024
_FB7: .space 1024
.align 2
R0:    # RETURN-CODE
    .byte 48:9
R1:    # SAUX
    .byte 32:15
R2:    # CONT
    .ascii "00"
R3:    # YESNO
    .ascii "0"
R4:    # IDX
    .ascii "0"
LT0:
    .ascii "HELLO WORLD 123!!"
    .byte 0
LT1:
    .ascii " "
    .byte 0
LT2:
    .byte 61:4
    .ascii " EXEMPLO 1 "
    .byte 61:4
    .byte 0
LT3:
    .ascii "SAUX='"
    .byte 0
LT4:
    .ascii "'"
    .byte 0
LT5:
    .ascii "CONT="
    .byte 0
LT6:
    .ascii " - FOR CHARACTERS"
    .byte 0
LT7:
    .ascii "L"
    .byte 0
LT8:
    .ascii " - FOR ALL 'L'"
    .byte 0
LT9:
    .ascii " - BEFORE INITIAL ' '"
    .byte 0
LT10:
    .ascii " - AFTER INITIAL ' '"
    .byte 0
LT11:
    .ascii "H"
    .byte 0
LT12:
    .ascii "YESNO="
    .byte 0
LT13:
    .ascii " - FOR LEADING 'H' 0=N / 1=Y"
    .byte 0
LT14:
    .ascii "E"
    .byte 0
LT15:
    .ascii "A"
    .byte 0
LT16:
    .ascii "' - REPLACING FIRST 'E' BY 'A'"
    .byte 0
LT17:
    .ascii "LLO"
    .byte 0
LT18:
    .ascii "PPY"
    .byte 0
LT19:
    .ascii "' - REPLACING ALL 'LLO' BY 'PPY'"
    .byte 0
LT20:
    .ascii " HOLA-DAY"
    .byte 0
LT21:
    .ascii "HOLA"
    .byte 0
LT22:
    .ascii "GOOD"
    .byte 0
LT23:
    .ascii "-"
    .byte 0
LT24:
    .ascii "' - HOLA-DAY TO GOOD-DAY'"
    .byte 0
LT25:
    .ascii "HELLO WORLD"
    .byte 0
LT26:
    .ascii "ABCDEFGHIJKLMNOPQRSTUVWXZ"
    .byte 0
LT27:
    .ascii "abcdefghijklmnopqrstuvwxz"
    .byte 0
LT28:
    .ascii "' - CONVERTING'"
    .byte 0
LT29:
    .ascii "F"
    .byte 0
LT30:
    .ascii "' - REPLACING "
    .byte 0

.text
.globl main
main:
P0:    # MAIN-PROCEDURE
    la $a0, R1+0
    li $a1, 15
    la $a2, LT0
    li $a3, 17
    jal _amove
    la $a0, LT1
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, LT2
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, LT3
    li $v0, 4
    syscall
    la $a0, R1+0
    li $a1, 15
    jal _aprint
    la $a0, LT4
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    l.d $f0, K0
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R2+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R1+0
    li $a1, 15
    sw $a0, _RT_IP
    sw $a1, _RT_IP+4
    li $t0, 0
    sw $t0, _RT_IP+8
    sw $zero, _RT_IP+24
    sw $zero, _RT_IP+32
    jal _insp_tally
    sw $v0, _RT_TMPI
    la $a0, R2+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    lw $t0, _RT_TMPI
    mtc1 $t0, $f0
    cvt.d.w $f0, $f0
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    add.d $f0, $f12, $f14
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R2+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, LT5
    li $v0, 4
    syscall
    la $a0, R2+0
    li $a1, 2
    li $a2, 0
    li $a3, 0
    jal _ndisp
    la $a0, LT6
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    l.d $f0, K0
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R2+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R1+0
    li $a1, 15
    sw $a0, _RT_IP
    sw $a1, _RT_IP+4
    li $t0, 1
    sw $t0, _RT_IP+8
    la $a0, LT7
    li $a1, 1
    sw $a0, _RT_IP+12
    sw $a1, _RT_IP+16
    sw $zero, _RT_IP+24
    sw $zero, _RT_IP+32
    jal _insp_tally
    sw $v0, _RT_TMPI
    la $a0, R2+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    lw $t0, _RT_TMPI
    mtc1 $t0, $f0
    cvt.d.w $f0, $f0
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    add.d $f0, $f12, $f14
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R2+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, LT5
    li $v0, 4
    syscall
    la $a0, R2+0
    li $a1, 2
    li $a2, 0
    li $a3, 0
    jal _ndisp
    la $a0, LT8
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    l.d $f0, K0
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R2+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R1+0
    li $a1, 15
    sw $a0, _RT_IP
    sw $a1, _RT_IP+4
    li $t0, 0
    sw $t0, _RT_IP+8
    la $a0, LT1
    li $a1, 1
    sw $a0, _RT_IP+20
    sw $a1, _RT_IP+24
    sw $zero, _RT_IP+32
    jal _insp_tally
    sw $v0, _RT_TMPI
    la $a0, R2+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    lw $t0, _RT_TMPI
    mtc1 $t0, $f0
    cvt.d.w $f0, $f0
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    add.d $f0, $f12, $f14
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R2+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, LT5
    li $v0, 4
    syscall
    la $a0, R2+0
    li $a1, 2
    li $a2, 0
    li $a3, 0
    jal _ndisp
    la $a0, LT9
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    l.d $f0, K0
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R2+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R1+0
    li $a1, 15
    sw $a0, _RT_IP
    sw $a1, _RT_IP+4
    li $t0, 0
    sw $t0, _RT_IP+8
    sw $zero, _RT_IP+24
    la $a0, LT1
    li $a1, 1
    sw $a0, _RT_IP+28
    sw $a1, _RT_IP+32
    jal _insp_tally
    sw $v0, _RT_TMPI
    la $a0, R2+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    lw $t0, _RT_TMPI
    mtc1 $t0, $f0
    cvt.d.w $f0, $f0
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    add.d $f0, $f12, $f14
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R2+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, LT5
    li $v0, 4
    syscall
    la $a0, R2+0
    li $a1, 2
    li $a2, 0
    li $a3, 0
    jal _ndisp
    la $a0, LT10
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    l.d $f0, K0
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R3+0
    li $a1, 1
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 1
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R1+0
    li $a1, 15
    sw $a0, _RT_IP
    sw $a1, _RT_IP+4
    li $t0, 2
    sw $t0, _RT_IP+8
    la $a0, LT11
    li $a1, 1
    sw $a0, _RT_IP+12
    sw $a1, _RT_IP+16
    sw $zero, _RT_IP+24
    sw $zero, _RT_IP+32
    jal _insp_tally
    sw $v0, _RT_TMPI
    la $a0, R3+0
    li $a1, 1
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    lw $t0, _RT_TMPI
    mtc1 $t0, $f0
    cvt.d.w $f0, $f0
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    add.d $f0, $f12, $f14
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R3+0
    li $a1, 1
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 1
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, LT12
    li $v0, 4
    syscall
    la $a0, R3+0
    li $a1, 1
    li $a2, 0
    li $a3, 0
    jal _ndisp
    la $a0, LT13
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, R1+0
    li $a1, 15
    sw $a0, _RT_IP
    sw $a1, _RT_IP+4
    li $t0, 3
    sw $t0, _RT_IP+8
    la $a0, LT14
    li $a1, 1
    sw $a0, _RT_IP+12
    sw $a1, _RT_IP+16
    la $a0, LT15
    li $a1, 1
    sw $a0, _RT_IP+36
    sw $a1, _RT_IP+40
    sw $zero, _RT_IP+24
    sw $zero, _RT_IP+32
    jal _insp_replace
    la $a0, LT3
    li $v0, 4
    syscall
    la $a0, R1+0
    li $a1, 15
    jal _aprint
    la $a0, LT16
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, R1+0
    li $a1, 15
    sw $a0, _RT_IP
    sw $a1, _RT_IP+4
    li $t0, 1
    sw $t0, _RT_IP+8
    la $a0, LT17
    li $a1, 3
    sw $a0, _RT_IP+12
    sw $a1, _RT_IP+16
    la $a0, LT18
    li $a1, 3
    sw $a0, _RT_IP+36
    sw $a1, _RT_IP+40
    sw $zero, _RT_IP+24
    sw $zero, _RT_IP+32
    jal _insp_replace
    la $a0, LT3
    li $v0, 4
    syscall
    la $a0, R1+0
    li $a1, 15
    jal _aprint
    la $a0, LT19
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, R1+0
    li $a1, 15
    la $a2, LT20
    li $a3, 9
    jal _amove
    la $a0, R1+0
    li $a1, 15
    sw $a0, _RT_IP
    sw $a1, _RT_IP+4
    li $t0, 1
    sw $t0, _RT_IP+8
    la $a0, LT21
    li $a1, 4
    sw $a0, _RT_IP+12
    sw $a1, _RT_IP+16
    la $a0, LT22
    li $a1, 4
    sw $a0, _RT_IP+36
    sw $a1, _RT_IP+40
    la $a0, LT23
    li $a1, 1
    sw $a0, _RT_IP+20
    sw $a1, _RT_IP+24
    la $a0, LT1
    li $a1, 1
    sw $a0, _RT_IP+28
    sw $a1, _RT_IP+32
    jal _insp_replace
    la $a0, LT3
    li $v0, 4
    syscall
    la $a0, R1+0
    li $a1, 15
    jal _aprint
    la $a0, LT24
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, R1+0
    li $a1, 15
    la $a2, LT25
    li $a3, 11
    jal _amove
    la $a0, R1+0
    li $a1, 15
    sw $a0, _RT_IP
    sw $a1, _RT_IP+4
    la $a0, LT26
    li $a1, 25
    sw $a0, _RT_IP+12
    sw $a1, _RT_IP+16
    la $a0, LT27
    li $a1, 25
    sw $a0, _RT_IP+36
    sw $a1, _RT_IP+40
    sw $zero, _RT_IP+24
    sw $zero, _RT_IP+32
    jal _insp_convert
    la $a0, LT3
    li $v0, 4
    syscall
    la $a0, R1+0
    li $a1, 15
    jal _aprint
    la $a0, LT28
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, R1+0
    li $a1, 15
    sw $a0, _RT_IP
    sw $a1, _RT_IP+4
    li $t0, 0
    sw $t0, _RT_IP+8
    la $a0, LT29
    li $a1, 1
    sw $a0, _RT_IP+36
    sw $a1, _RT_IP+40
    sw $zero, _RT_IP+24
    sw $zero, _RT_IP+32
    jal _insp_replace
    la $a0, LT3
    li $v0, 4
    syscall
    la $a0, R1+0
    li $a1, 15
    jal _aprint
    la $a0, LT30
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    li $v0, 10
    syscall
_PE0:
    li $a0, 0
    jal _pend
    li $v0, 10
    syscall

# ===== runtime =====
_dtrunc:
    abs.d $f0, $f12
    l.d $f2, _RT_MAGIC
    c.lt.d $f0, $f2
    bc1f _dtrunc_sign
    add.d $f4, $f0, $f2
    sub.d $f4, $f4, $f2
    c.le.d $f4, $f0
    bc1t _dtrunc_ok
    l.d $f6, _RT_ONE
    sub.d $f4, $f4, $f6
_dtrunc_ok:
    mov.d $f0, $f4
_dtrunc_sign:
    l.d $f2, _RT_ZERO
    c.lt.d $f12, $f2
    bc1f _dtrunc_ret
    neg.d $f0, $f0
_dtrunc_ret:
    jr $ra
_pow10:
    bgez $a0, _pow10_pos
    li $a0, 0
_pow10_pos:
    ble $a0, 22, _pow10_ok
    li $a0, 22
_pow10_ok:
    la $t9, _RT_POW10
    sll $t8, $a0, 3
    addu $t9, $t9, $t8
    l.d $f0, 0($t9)
    jr $ra
_nscale:
    addiu $sp, $sp, -24
    sw $ra, 0($sp)
    sw $a2, 4($sp)
    swc1 $f12, 8($sp)
    swc1 $f13, 12($sp)
    andi $t0, $a3, 255
    addiu $t0, $t0, -1
    srl $t1, $a3, 8
    sw $t1, 16($sp)
    bltz $t0, _nscale_real
    sub $t2, $t1, $t0
    bltz $t2, _nscale_down
    move $a0, $t2
    jal _pow10
    lwc1 $f12, 8($sp)
    lwc1 $f13, 12($sp)
    mul.d $f0, $f12, $f0
    j _nscale_ret
_nscale_down:
    sub $a0, $zero, $t2
    jal _pow10
    lwc1 $f12, 8($sp)
    lwc1 $f13, 12($sp)
    div.d $f12, $f12, $f0
    j _nscale_round
_nscale_real:
    move $a0, $t1
    jal _pow10
    lwc1 $f12, 8($sp)
    lwc1 $f13, 12($sp)
    mul.d $f12, $f12, $f0
    abs.d $f2, $f12
    l.d $f4, _RT_EPSR
    mul.d $f2, $f2, $f4
    l.d $f4, _RT_EPSA
    add.d $f2, $f2, $f4
    l.d $f4, _RT_ZERO
    c.lt.d $f12, $f4
    bc1f _nscale_nudge
    neg.d $f2, $f2
_nscale_nudge:
    add.d $f12, $f12, $f2
_nscale_round:
    lw $a2, 4($sp)
    andi $t0, $a2, 4
    beqz $t0, _nscale_trunc
    l.d $f2, _RT_HALF
    l.d $f4, _RT_ZERO
    c.lt.d $f12, $f4
    bc1f _nscale_addhalf
    neg.d $f2, $f2
_nscale_addhalf:
    add.d $f12, $f12, $f2
_nscale_trunc:
    jal _dtrunc
_nscale_ret:
    lw $ra, 0($sp)
    addiu $sp, $sp, 24
    jr $ra
_nstore:
    addiu $sp, $sp, -40
    sw $ra, 0($sp)
    sw $a0, 4($sp)
    sw $a1, 8($sp)
    sw $a2, 12($sp)
    li $t0, 0
    l.d $f2, _RT_ZERO
    c.lt.d $f12, $f2
    bc1f _nst_pos
    li $t0, 1
_nst_pos:
    sw $t0, 16($sp)
    abs.d $f8, $f12
    move $a0, $a1
    jal _pow10
    li $t0, 0
    c.lt.d $f8, $f0
    bc1t _nst_fits
    li $t0, 1
    lw $a2, 12($sp)
    andi $t1, $a2, 2
    bnez $t1, _nst_ret_ovf
    mov.d $f10, $f0
    div.d $f12, $f8, $f10
    jal _dtrunc
    mul.d $f0, $f0, $f10
    sub.d $f8, $f8, $f0
    li $t0, 1
_nst_fits:
    sw $t0, 20($sp)
    li $t6, 0
    lw $t3, 4($sp)
    lw $t4, 8($sp)
    addu $t3, $t3, $t4
    l.d $f10, _RT_TEN
_nst_loop:
    beqz $t4, _nst_sign
    addiu $t3, $t3, -1
    addiu $t4, $t4, -1
    div.d $f12, $f8, $f10
    jal _dtrunc
    mul.d $f2, $f0, $f10
    sub.d $f2, $f8, $f2
    cvt.w.d $f2, $f2
    mfc1 $t5, $f2
    or $t6, $t6, $t5
    addiu $t5, $t5, 48
    sb $t5, 0($t3)
    mov.d $f8, $f0
    j _nst_loop
_nst_sign:
    lw $t0, 16($sp)
    lw $a2, 12($sp)
    andi $t1, $a2, 1
    and $t0, $t0, $t1
    beqz $t0, _nst_done
    beqz $t6, _nst_done
    lw $t3, 4($sp)
    lw $t4, 8($sp)
    addu $t3, $t3, $t4
    lbu $t5, -1($t3)
    addiu $t5, $t5, 64
    sb $t5, -1($t3)
_nst_done:
    lw $v0, 20($sp)
    j _nst_ret
_nst_ret_ovf:
    li $v0, 1
_nst_ret:
    lw $ra, 0($sp)
    addiu $sp, $sp, 40
    jr $ra
_nmove:
    addiu $sp, $sp, -16
    sw $ra, 0($sp)
    sw $a0, 4($sp)
    sw $a1, 8($sp)
    sw $a2, 12($sp)
    lw $t0, _RT_DIVZ
    beqz $t0, _nmove_go
    li $v0, 1
    j _nmove_ret
_nmove_go:
    jal _nscale
    mov.d $f12, $f0
    lw $a0, 4($sp)
    lw $a1, 8($sp)
    lw $a2, 12($sp)
    jal _nstore
_nmove_ret:
    lw $ra, 0($sp)
    addiu $sp, $sp, 16
    jr $ra
_nload:
    l.d $f0, _RT_ZERO
    l.d $f2, _RT_TEN
    li $t2, 0
    move $t0, $a1
_nload_loop:
    beqz $t0, _nload_end
    lbu $t1, 0($a0)
    addiu $a0, $a0, 1
    addiu $t0, $t0, -1
    bnez $t0, _nload_dig
    blt $t1, 112, _nload_dig
    bgt $t1, 121, _nload_dig
    addiu $t1, $t1, -64
    li $t2, 1
_nload_dig:
    blt $t1, 48, _nload_nib
    bgt $t1, 57, _nload_nib
    addiu $t1, $t1, -48
    j _nload_acc
_nload_nib:
    andi $t1, $t1, 15
    ble $t1, 9, _nload_acc
    li $t1, 0
_nload_acc:
    mul.d $f0, $f0, $f2
    mtc1 $t1, $f4
    cvt.d.w $f4, $f4
    add.d $f0, $f0, $f4
    j _nload_loop
_nload_end:
    beqz $t2, _nload_ret
    neg.d $f0, $f0
_nload_ret:
    jr $ra
_ndisp:
    move $t0, $a0
    move $t1, $a1
    beqz $a2, _ndisp_digits
    addu $t2, $t0, $t1
    lbu $t3, -1($t2)
    li $a0, 43
    blt $t3, 112, _ndisp_sign
    bgt $t3, 121, _ndisp_sign
    li $a0, 45
_ndisp_sign:
    li $v0, 11
    syscall
_ndisp_digits:
    sub $t4, $t1, $a3
    li $t5, 0
_ndisp_loop:
    beq $t5, $t1, _ndisp_end
    bne $t5, $t4, _ndisp_char
    lbu $a0, _RT_DECPT
    li $v0, 11
    syscall
_ndisp_char:
    addu $t2, $t0, $t5
    lbu $a0, 0($t2)
    blt $a0, 112, _ndisp_put
    bgt $a0, 121, _ndisp_put
    addiu $a0, $a0, -64
_ndisp_put:
    li $v0, 11
    syscall
    addiu $t5, $t5, 1
    j _ndisp_loop
_ndisp_end:
    jr $ra
_aprint:
    move $t0, $a0
    move $t1, $a1
_aprint_loop:
    blez $t1, _aprint_end
    lbu $a0, 0($t0)
    li $v0, 11
    syscall
    addiu $t0, $t0, 1
    addiu $t1, $t1, -1
    j _aprint_loop
_aprint_end:
    jr $ra
_amove:
    li $t0, 0
    bgeu $a2, $a0, _amove_fwd
    addu $t1, $a2, $a3
    bleu $t1, $a0, _amove_fwd
    move $t0, $a3
    ble $t0, $a1, _amove_bk
    move $t0, $a1
_amove_bk:
    move $t3, $t0
_amove_bk_loop:
    blez $t3, _amove_pad_init
    addiu $t3, $t3, -1
    addu $t1, $a2, $t3
    lbu $t2, 0($t1)
    addu $t1, $a0, $t3
    sb $t2, 0($t1)
    j _amove_bk_loop
_amove_fwd:
    bge $t0, $a1, _amove_end
    bge $t0, $a3, _amove_pad
    addu $t1, $a2, $t0
    lbu $t2, 0($t1)
    addu $t1, $a0, $t0
    sb $t2, 0($t1)
    addiu $t0, $t0, 1
    j _amove_fwd
_amove_pad_init:
    move $t0, $a3
_amove_pad:
    bge $t0, $a1, _amove_end
    li $t2, 32
    addu $t1, $a0, $t0
    sb $t2, 0($t1)
    addiu $t0, $t0, 1
    j _amove_pad
_amove_end:
    jr $ra
_insp_region:
    la $t9, _RT_IP
    lw $t0, 0($t9)
    lw $t1, 4($t9)
    li $v0, 0
    move $v1, $t1
    lw $t2, 32($t9)
    beqz $t2, _ir_before
    lw $t3, 28($t9)
    li $t4, 0
_ir_after_scan:
    addu $t5, $t4, $t2
    bgt $t5, $t1, _ir_none
    li $t6, 0
_ir_after_cmp:
    bge $t6, $t2, _ir_after_found
    addu $t7, $t0, $t4
    addu $t7, $t7, $t6
    lbu $t7, 0($t7)
    addu $t8, $t3, $t6
    lbu $t8, 0($t8)
    bne $t7, $t8, _ir_after_next
    addiu $t6, $t6, 1
    j _ir_after_cmp
_ir_after_next:
    addiu $t4, $t4, 1
    j _ir_after_scan
_ir_after_found:
    addu $v0, $t4, $t2
_ir_before:
    lw $t2, 24($t9)
    beqz $t2, _ir_ret
    lw $t3, 20($t9)
    move $t4, $v0
_ir_bef_scan:
    addu $t5, $t4, $t2
    bgt $t5, $t1, _ir_ret
    li $t6, 0
_ir_bef_cmp:
    bge $t6, $t2, _ir_bef_found
    addu $t7, $t0, $t4
    addu $t7, $t7, $t6
    lbu $t7, 0($t7)
    addu $t8, $t3, $t6
    lbu $t8, 0($t8)
    bne $t7, $t8, _ir_bef_next
    addiu $t6, $t6, 1
    j _ir_bef_cmp
_ir_bef_next:
    addiu $t4, $t4, 1
    j _ir_bef_scan
_ir_bef_found:
    move $v1, $t4
    jr $ra
_ir_none:
    move $v0, $t1
_ir_ret:
    jr $ra
_insp_tally:
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _insp_region
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $t9, _RT_IP
    lw $t8, 8($t9)
    bnez $t8, _it_pat
    sub $v0, $v1, $v0
    bgez $v0, _it_ret
    li $v0, 0
_it_ret:
    jr $ra
_it_pat:
    lw $t0, 0($t9)
    lw $t2, 16($t9)
    lw $t3, 12($t9)
    move $t4, $v0
    li $v0, 0
    blez $t2, _it_ret
_it_scan:
    addu $t5, $t4, $t2
    bgt $t5, $v1, _it_ret
    li $t6, 0
_it_cmp:
    bge $t6, $t2, _it_match
    addu $t7, $t0, $t4
    addu $t7, $t7, $t6
    lbu $t7, 0($t7)
    addu $a0, $t3, $t6
    lbu $a0, 0($a0)
    bne $t7, $a0, _it_nomatch
    addiu $t6, $t6, 1
    j _it_cmp
_it_match:
    addiu $v0, $v0, 1
    addu $t4, $t4, $t2
    j _it_scan
_it_nomatch:
    beq $t8, 2, _it_ret
    addiu $t4, $t4, 1
    j _it_scan
_insp_replace:
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _insp_region
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $t9, _RT_IP
    lw $t0, 0($t9)
    lw $t8, 8($t9)
    lw $t1, 36($t9)
    bnez $t8, _ir2_pat
    lbu $t2, 0($t1)
_ir2_chars:
    bge $v0, $v1, _ir2_ret
    addu $t3, $t0, $v0
    sb $t2, 0($t3)
    addiu $v0, $v0, 1
    j _ir2_chars
_ir2_pat:
    lw $t2, 16($t9)
    lw $t3, 12($t9)
    move $t4, $v0
    blez $t2, _ir2_ret
_ir2_scan:
    addu $t5, $t4, $t2
    bgt $t5, $v1, _ir2_ret
    li $t6, 0
_ir2_cmp:
    bge $t6, $t2, _ir2_match
    addu $t7, $t0, $t4
    addu $t7, $t7, $t6
    lbu $t7, 0($t7)
    addu $a0, $t3, $t6
    lbu $a0, 0($a0)
    bne $t7, $a0, _ir2_nomatch
    addiu $t6, $t6, 1
    j _ir2_cmp
_ir2_match:
    li $t6, 0
_ir2_copy:
    bge $t6, $t2, _ir2_copied
    addu $a0, $t1, $t6
    lbu $a0, 0($a0)
    addu $t7, $t0, $t4
    addu $t7, $t7, $t6
    sb $a0, 0($t7)
    addiu $t6, $t6, 1
    j _ir2_copy
_ir2_copied:
    beq $t8, 3, _ir2_ret
    addu $t4, $t4, $t2
    j _ir2_scan
_ir2_nomatch:
    beq $t8, 2, _ir2_ret
    addiu $t4, $t4, 1
    j _ir2_scan
_ir2_ret:
    jr $ra
_insp_convert:
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _insp_region
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $t9, _RT_IP
    lw $t0, 0($t9)
    lw $t1, 36($t9)
    lw $t2, 16($t9)
    lw $t3, 12($t9)
_ic_loop:
    bge $v0, $v1, _ic_ret
    addu $t4, $t0, $v0
    lbu $t5, 0($t4)
    li $t6, 0
_ic_find:
    bge $t6, $t2, _ic_next
    addu $t7, $t3, $t6
    lbu $t7, 0($t7)
    beq $t7, $t5, _ic_found
    addiu $t6, $t6, 1
    j _ic_find
_ic_found:
    addu $t7, $t1, $t6
    lbu $t7, 0($t7)
    sb $t7, 0($t4)
_ic_next:
    addiu $v0, $v0, 1
    j _ic_loop
_ic_ret:
    jr $ra
_pend:
    lw $t0, _RT_PSP
    lw $t1, -8($t0)
    bne $t1, $a0, _pend_ret
    addiu $t0, $t0, -8
    sw $t0, _RT_PSP
    lw $t1, 4($t0)
    jr $t1
_pend_ret:
    jr $ra
