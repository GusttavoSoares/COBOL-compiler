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
_RT_DECPT: .byte ','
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
K0: .double 2
K1: .double 1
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
_UD0: .word 1, 0, 1, 0
_UD1: .word 1, 0, 1, 0
R0:    # RETURN-CODE
    .byte 48:9
R1:    # WRK-CPF-ENTRADA
    .byte 32:14
R2:    # WRK-CPF-PARTE1
    .ascii "000"
R3:    # WRK-CPF-PARTE2
    .ascii "000"
R4:    # WRK-CPF-PARTE3
    .ascii "000"
R5:    # WRK-CPF-DV
    .ascii "00"
R6:    # WRK-PONTOS
    .ascii "0"
R7:    # WRK-TRACOS
    .ascii "0"
R8:    # WRK-VALIDA
    .ascii " "
R9:    # WRK-AUX
    .byte 32:7
LT0:
    .ascii "DIGITE O NUMERO DO CPF NO FORMATO 000.000.000-00"
    .byte 0
LT1:
    .ascii "."
    .byte 0
LT2:
    .ascii "-"
    .byte 0
LT3:
    .ascii "FORMATO INVALIDO: PONTOS E TRACOS FORA DO PADRAO"
    .byte 0
LT4:
    .ascii "FORMATO INVALIDO: PONTOS FORA DO PADRAO"
    .byte 0
LT5:
    .ascii "CPF COM FORMATO VALIDO"
    .byte 0
LT6:
    .ascii "FORMATO INVALIDO:CONTEM CARACTERES NAO NUMERICOS"
    .byte 0
LT7:
    .ascii "FIM DE PROGRAMA"
    .byte 0
_IM0:
    .ascii "0"
_IK0:
    .byte 1

.text
.globl main
main:
P0:    # 0000-PROCESSAR
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 1
    la $t1, _L1
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P1
_L1:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 2
    la $t1, _L2
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P2
_L2:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 3
    la $t1, _L3
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P3
_L3:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 4
    la $t1, _L4
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P4
_L4:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 5
    la $t1, _L5
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P5
_L5:
P6:    # 0000-END
_PE6:
    li $a0, 6
    jal _pend
_PE0:
    li $a0, 0
    jal _pend
P1:    # 0001-INSERIR-CPF
    la $a0, LT0
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    jal _accept
    addiu $sp, $sp, -8
    sw $v0, 4($sp)
    sw $v1, 0($sp)
    la $a0, R1+0
    li $a1, 14
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
P7:    # 0001-END
_PE7:
    li $a0, 7
    jal _pend
_PE1:
    li $a0, 1
    jal _pend
P2:    # 0002-VERIFICAR-PONTO
    la $a0, R1+0
    li $a1, 14
    sw $a0, _RT_IP
    sw $a1, _RT_IP+4
    li $t0, 1
    sw $t0, _RT_IP+8
    la $a0, LT1
    li $a1, 1
    sw $a0, _RT_IP+12
    sw $a1, _RT_IP+16
    sw $zero, _RT_IP+24
    sw $zero, _RT_IP+32
    jal _insp_tally
    sw $v0, _RT_TMPI
    la $a0, R6+0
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
    la $a0, R6+0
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
    li $a1, 14
    sw $a0, _RT_IP
    sw $a1, _RT_IP+4
    li $t0, 1
    sw $t0, _RT_IP+8
    la $a0, LT2
    li $a1, 1
    sw $a0, _RT_IP+12
    sw $a1, _RT_IP+16
    sw $zero, _RT_IP+24
    sw $zero, _RT_IP+32
    jal _insp_tally
    sw $v0, _RT_TMPI
    la $a0, R7+0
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
    la $a0, R7+0
    li $a1, 1
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 1
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R6+0
    li $a1, 1
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K0
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    li $t0, 1
    beqz $v0, _L6
    li $t0, 0
_L6:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R7+0
    li $a1, 1
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K1
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    li $t0, 1
    beqz $v0, _L7
    li $t0, 0
_L7:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t1, 0($sp)
    addiu $sp, $sp, 4
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    and $t0, $t0, $t1
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L8
    j _L9
_L8:
    la $a0, LT3
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 5
    la $t1, _L10
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P5
_L10:
_L9:
P8:    # 0002-END
_PE8:
    li $a0, 8
    jal _pend
_PE2:
    li $a0, 2
    jal _pend
P3:    # 0003-QUEBRAR-CPF
    la $a0, R7+0
    li $a1, 1
    la $a2, _IM0
    la $a3, _IK0
    jal _imgcopy
    la $a0, R1+0
    li $a1, 14
    sw $a0, _RT_USRC
    sw $a1, _RT_ULEN
    sw $zero, _RT_UPTR
    la $t0, LT1
    sw $t0, _UD0+4
    lw $a0, _RT_USRC
    lw $a1, _RT_ULEN
    la $a2, _UD0
    jal _unstr_next
    bltz $v1, _L11
    addiu $sp, $sp, -8
    sw $v0, 4($sp)
    sw $v1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    li $a2, 0
    li $a3, 1
    jal _aparses
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R2+0
    li $a1, 3
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 3
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    lw $a0, _RT_USRC
    lw $a1, _RT_ULEN
    la $a2, _UD0
    jal _unstr_next
    bltz $v1, _L11
    addiu $sp, $sp, -8
    sw $v0, 4($sp)
    sw $v1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    li $a2, 0
    li $a3, 1
    jal _aparses
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R3+0
    li $a1, 3
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 3
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    lw $a0, _RT_USRC
    lw $a1, _RT_ULEN
    la $a2, _UD0
    jal _unstr_next
    bltz $v1, _L11
    addiu $sp, $sp, -8
    sw $v0, 4($sp)
    sw $v1, 0($sp)
    la $a0, R9+0
    li $a1, 7
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
_L11:
    la $a0, R9+0
    li $a1, 7
    sw $a0, _RT_USRC
    sw $a1, _RT_ULEN
    sw $zero, _RT_UPTR
    la $t0, LT2
    sw $t0, _UD1+4
    lw $a0, _RT_USRC
    lw $a1, _RT_ULEN
    la $a2, _UD1
    jal _unstr_next
    bltz $v1, _L12
    addiu $sp, $sp, -8
    sw $v0, 4($sp)
    sw $v1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    li $a2, 0
    li $a3, 1
    jal _aparses
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R4+0
    li $a1, 3
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 3
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    lw $a0, _RT_USRC
    lw $a1, _RT_ULEN
    la $a2, _UD1
    jal _unstr_next
    bltz $v1, _L12
    addiu $sp, $sp, -8
    sw $v0, 4($sp)
    sw $v1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    li $a2, 0
    li $a3, 1
    jal _aparses
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R5+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
_L12:
    la $a0, R9+0
    li $a1, 7
    sw $a0, _RT_IP
    sw $a1, _RT_IP+4
    li $t0, 1
    sw $t0, _RT_IP+8
    la $a0, LT2
    li $a1, 1
    sw $a0, _RT_IP+12
    sw $a1, _RT_IP+16
    sw $zero, _RT_IP+24
    sw $zero, _RT_IP+32
    jal _insp_tally
    sw $v0, _RT_TMPI
    la $a0, R7+0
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
    la $a0, R7+0
    li $a1, 1
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 1
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R7+0
    li $a1, 1
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K1
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    li $t0, 1
    beqz $v0, _L13
    li $t0, 0
_L13:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L14
    j _L15
_L14:
    la $a0, LT3
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 5
    la $t1, _L16
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P5
_L16:
_L15:
    la $a2, LT1
    li $a3, 1
    la $a0, R1+3
    li $a1, 1
    jal _acmp
    li $t0, 1
    beqz $v0, _L17
    li $t0, 0
_L17:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L18
    la $a2, LT1
    li $a3, 1
    la $a0, R1+7
    li $a1, 1
    jal _acmp
    li $t0, 1
    beqz $v0, _L20
    li $t0, 0
_L20:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L21
    j _L22
_L21:
    la $a0, LT4
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 5
    la $t1, _L23
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P5
_L23:
_L22:
    j _L19
_L18:
    la $a0, LT4
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 5
    la $t1, _L24
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P5
_L24:
_L19:
P9:    # 0003-END
_PE9:
    li $a0, 9
    jal _pend
_PE3:
    li $a0, 3
    jal _pend
P4:    # 0004-VALIDAR-NUMERAL
    la $a0, R2+0
    li $a1, 3
    li $a2, 0
    jal _isnum
    addiu $sp, $sp, -4
    sw $v0, 0($sp)
    la $a0, R3+0
    li $a1, 3
    li $a2, 0
    jal _isnum
    addiu $sp, $sp, -4
    sw $v0, 0($sp)
    lw $t1, 0($sp)
    addiu $sp, $sp, 4
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    and $t0, $t0, $t1
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R4+0
    li $a1, 3
    li $a2, 0
    jal _isnum
    addiu $sp, $sp, -4
    sw $v0, 0($sp)
    lw $t1, 0($sp)
    addiu $sp, $sp, 4
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    and $t0, $t0, $t1
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R5+0
    li $a1, 2
    li $a2, 0
    jal _isnum
    addiu $sp, $sp, -4
    sw $v0, 0($sp)
    lw $t1, 0($sp)
    addiu $sp, $sp, 4
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    and $t0, $t0, $t1
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L25
    la $a0, LT5
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    j _L26
_L25:
    la $a0, LT6
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
_L26:
P10:    # 0021-END
_PE10:
    li $a0, 10
    jal _pend
_PE4:
    li $a0, 4
    jal _pend
P5:    # 9999-FINALIZAR
    la $a0, LT7
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    li $v0, 10
    syscall
P11:    # 9999-END
_PE11:
    li $a0, 11
    jal _pend
_PE5:
    li $a0, 5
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
_aparse:
# $a3 = 1: strict (MOVE/ACCEPT alphanumeric -> numeric): spaces anywhere,
# one leading sign, digits, separators, one decimal point, else value 0.
# $a3 = 0: lenient de-editing (digits, '-' anywhere, first decimal point).
    l.d $f0, _RT_ZERO
    l.d $f2, _RT_TEN
    li $v0, 0
    li $t2, 0
    li $t3, 0
    li $t5, 0
    lbu $t4, _RT_DECPT
    li $t6, 44
    bne $t4, 44, _aparse_loop
    li $t6, 46
_aparse_loop:
    beqz $a1, _aparse_end
    lbu $t1, 0($a0)
    addiu $a0, $a0, 1
    addiu $a1, $a1, -1
    beqz $a3, _aparse_len
    beq $t1, 32, _aparse_loop
    beq $t1, 43, _aparse_sign
    beq $t1, 45, _aparse_sign
    li $t5, 2
    beq $t1, $t6, _aparse_loop
    beq $t1, $t4, _aparse_dp
    blt $t1, 48, _aparse_bad
    bgt $t1, 57, _aparse_bad
    j _aparse_digit
_aparse_sign:
    bnez $t5, _aparse_bad
    li $t5, 1
    bne $t1, 45, _aparse_loop
    li $t2, 1
    j _aparse_loop
_aparse_dp:
    bnez $t3, _aparse_bad
    li $t3, 1
    j _aparse_loop
_aparse_bad:
    l.d $f0, _RT_ZERO
    li $v0, 0
    jr $ra
_aparse_len:
    bne $t1, $t4, _aparse_notdp
    bnez $t3, _aparse_end
    li $t3, 1
    j _aparse_loop
_aparse_notdp:
    bne $t1, 45, _aparse_notneg
    li $t2, 1
    j _aparse_loop
_aparse_notneg:
    blt $t1, 48, _aparse_loop
    bgt $t1, 57, _aparse_loop
_aparse_digit:
    addiu $t1, $t1, -48
    mul.d $f0, $f0, $f2
    mtc1 $t1, $f4
    cvt.d.w $f4, $f4
    add.d $f0, $f0, $f4
    beqz $t3, _aparse_loop
    addiu $v0, $v0, 1
    j _aparse_loop
_aparse_end:
    beqz $t2, _aparse_ret
    neg.d $f0, $f0
_aparse_ret:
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
_acmp:
    li $t0, 0
    move $t5, $a1
    bge $a1, $a3, _acmp_loop
    move $t5, $a3
_acmp_loop:
    bge $t0, $t5, _acmp_eq
    li $t1, 32
    bge $t0, $a1, _acmp_b
    addu $t3, $a0, $t0
    lbu $t1, 0($t3)
_acmp_b:
    li $t2, 32
    bge $t0, $a3, _acmp_cmp
    addu $t3, $a2, $t0
    lbu $t2, 0($t3)
_acmp_cmp:
    addiu $t0, $t0, 1
    beq $t1, $t2, _acmp_loop
    li $v0, -1
    bltu $t1, $t2, _acmp_ret
    li $v0, 1
    jr $ra
_acmp_eq:
    li $v0, 0
_acmp_ret:
    jr $ra
_dcmp:
    beqz $a0, _dcmp_exact
    sub.d $f0, $f12, $f14
    abs.d $f0, $f0
    abs.d $f2, $f12
    abs.d $f4, $f14
    c.lt.d $f2, $f4
    bc1f _dcmp_big
    mov.d $f2, $f4
_dcmp_big:
    l.d $f4, _RT_EPSC
    mul.d $f2, $f2, $f4
    add.d $f2, $f2, $f4
    c.le.d $f0, $f2
    bc1t _dcmp_eq
_dcmp_exact:
    c.eq.d $f12, $f14
    bc1t _dcmp_eq
    li $v0, -1
    c.lt.d $f12, $f14
    bc1t _dcmp_ret
    li $v0, 1
    jr $ra
_dcmp_eq:
    li $v0, 0
_dcmp_ret:
    jr $ra
_isnum:
    li $v0, 0
    blez $a1, _isnum_ret
_isnum_loop:
    lbu $t1, 0($a0)
    addiu $a0, $a0, 1
    addiu $a1, $a1, -1
    bnez $a1, _isnum_dig
    beqz $a2, _isnum_dig
    blt $t1, 112, _isnum_dig
    ble $t1, 121, _isnum_ok
_isnum_dig:
    blt $t1, 48, _isnum_ret
    bgt $t1, 57, _isnum_ret
_isnum_ok:
    bnez $a1, _isnum_loop
    li $v0, 1
_isnum_ret:
    jr $ra
_accept:
# reads one line of stdin through fd 0 (syscall 14): at end of input MARS
# returns 0 there instead of failing like syscall 8. Returns $v0 = line,
# $v1 = length (CR/LF removed). _RT_SIPOS: pos, len, eof.
    addiu $sp, $sp, -4
    sw $s0, 0($sp)
    li $s0, 0
_acc_next:
    lw $t0, _RT_SIPOS
    lw $t1, _RT_SIPOS+4
    blt $t0, $t1, _acc_have
    lw $t2, _RT_SIPOS+8
    bnez $t2, _acc_done
    li $a0, 0
    la $a1, _RT_SIBUF
    li $a2, 1024
    li $v0, 14
    syscall
    sw $zero, _RT_SIPOS
    blez $v0, _acc_eof
    sw $v0, _RT_SIPOS+4
    j _acc_next
_acc_eof:
    sw $zero, _RT_SIPOS+4
    li $t2, 1
    sw $t2, _RT_SIPOS+8
    j _acc_done
_acc_have:
    lbu $t2, _RT_SIBUF($t0)
    addiu $t0, $t0, 1
    sw $t0, _RT_SIPOS
    beq $t2, 10, _acc_done
    beq $t2, 13, _acc_next
    bge $s0, 1024, _acc_next
    sb $t2, _RT_INBUF($s0)
    addiu $s0, $s0, 1
    j _acc_next
_acc_done:
    sb $zero, _RT_INBUF($s0)
    la $v0, _RT_INBUF
    move $v1, $s0
    lw $s0, 0($sp)
    addiu $sp, $sp, 4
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
_unstr_next:
    lw $t0, _RT_UPTR
    li $v1, -1
    bge $t0, $a1, _un_ret
    addu $v0, $a0, $t0
    move $t1, $t0
_un_scan:
    bge $t1, $a1, _un_nodelim
    lw $t2, 0($a2)
    addiu $t3, $a2, 4
_un_dl:
    blez $t2, _un_adv
    lw $t4, 0($t3)
    lw $t5, 4($t3)
    addu $t6, $t1, $t5
    bgt $t6, $a1, _un_dnext
    li $t6, 0
_un_dcmp:
    bge $t6, $t5, _un_found
    addu $t7, $a0, $t1
    addu $t7, $t7, $t6
    lbu $t7, 0($t7)
    addu $t8, $t4, $t6
    lbu $t8, 0($t8)
    bne $t7, $t8, _un_dnext
    addiu $t6, $t6, 1
    j _un_dcmp
_un_dnext:
    addiu $t2, $t2, -1
    addiu $t3, $t3, 12
    j _un_dl
_un_adv:
    addiu $t1, $t1, 1
    j _un_scan
_un_found:
    sub $v1, $t1, $t0
    addu $t1, $t1, $t5
    lw $t9, 8($t3)
    beqz $t9, _un_set
_un_rep:
    addu $t6, $t1, $t5
    bgt $t6, $a1, _un_set
    li $t6, 0
_un_rcmp:
    bge $t6, $t5, _un_rmatch
    addu $t7, $a0, $t1
    addu $t7, $t7, $t6
    lbu $t7, 0($t7)
    addu $t8, $t4, $t6
    lbu $t8, 0($t8)
    bne $t7, $t8, _un_set
    addiu $t6, $t6, 1
    j _un_rcmp
_un_rmatch:
    addu $t1, $t1, $t5
    j _un_rep
_un_set:
    sw $t1, _RT_UPTR
    jr $ra
_un_nodelim:
    sub $v1, $a1, $t0
    sw $a1, _RT_UPTR
_un_ret:
    jr $ra
_imgcopy:
    blez $a1, _imgcopy_end
    lbu $t0, 0($a3)
    beqz $t0, _imgcopy_skip
    lbu $t1, 0($a2)
    sb $t1, 0($a0)
_imgcopy_skip:
    addiu $a0, $a0, 1
    addiu $a1, $a1, -1
    addiu $a2, $a2, 1
    addiu $a3, $a3, 1
    j _imgcopy
_imgcopy_end:
    jr $ra
_pstkovf:
    la $a0, _RT_OVFMSG
    li $v0, 4
    syscall
    li $a0, 1
    li $v0, 17
    syscall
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
_aparses:
    addiu $sp, $sp, -8
    sw $ra, 0($sp)
    sw $a2, 4($sp)
    jal _aparse
    lw $a2, 4($sp)
    sub $t0, $a2, $v0
    mov.d $f12, $f0
    bltz $t0, _aps_down
    move $a0, $t0
    jal _pow10
    mul.d $f0, $f12, $f0
    j _aps_ret
_aps_down:
    sub $a0, $zero, $t0
    jal _pow10
    div.d $f12, $f12, $f0
    jal _dtrunc
_aps_ret:
    lw $ra, 0($sp)
    addiu $sp, $sp, 8
    jr $ra
