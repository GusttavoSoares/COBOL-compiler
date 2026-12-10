.data
_NL: .asciiz "\n"
_SPACE: .asciiz " "
.align 2
_RETURN_CODE: .word 0
_READ_STATUS: .word 0
_IO_BUF: .space 256
.align 2
WRK_VALOR01: .word 0
.align 2
WRK_VALOR02: .word 0
.align 2
WRK_VALOR03: .word 0
.align 2
WRK_DIVISOR: .word 0
.align 2
WRK_VALOR_MEDIO: .word 0
WRK_VALIDA01: .asciiz "N"
WRK_VALIDA02: .asciiz "N"
WRK_VALIDA03: .asciiz "N"
_STR_0: .asciiz "DIGITE O PRIMEIRO VALOR (0 A 99)"
_STR_1: .asciiz "S"
_STR_2: .asciiz "VALOR01 INVALIDO"
_STR_3: .asciiz "DIGITE O SEGUNDO VALOR (0 A 99)"
_STR_4: .asciiz "S"
_STR_5: .asciiz "VALOR02 INVALIDO"
_STR_6: .asciiz "DIGITE O TERCEIRO VALOR (0 A 99)"
_STR_7: .asciiz "S"
_STR_8: .asciiz "VALOR03 INVALIDO"
_STR_9: .asciiz "S"
_STR_10: .asciiz "S"
_STR_11: .asciiz "S"
_STR_12: .asciiz "POR QUANTO OS VALORES SERAO DIVIDOS: "
_STR_13: .asciiz "**------------------------------------------**"
_STR_14: .asciiz "VALOR 01: "
_STR_15: .asciiz "VALOR 02: "
_STR_16: .asciiz "VALOR 03: "
_STR_17: .asciiz "-------------"
_STR_18: .asciiz "TOTAL   : "
_STR_19: .asciiz "-------------"
_STR_20: .asciiz "VALOR MEDIO: "
_STR_21: .asciiz "NAO FOI POSSIVEL EFETUAR O CALCULO."
_STR_22: .asciiz "VERIFIQUE OS VALORES."
_STR_23: .asciiz "N"
_STR_24: .asciiz "N"
_STR_25: .asciiz "N"
_STR_26: .asciiz "FIM DE PROGRAMA"

.text
.globl main
main:

L_0000_PROCESSAR:
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0001_INSERIR_VALOR
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0021_INSERIR_VALOR
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0031_INSERIR_VALOR
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0002_CALCULAR_MEDIA
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_9999_FINALIZAR
    lw $ra, 0($sp)
    addiu $sp, $sp, 4

L_0000_END:
    jr $ra

L_0001_INSERIR_VALOR:
    la $a0, _STR_0
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    li $v0, 5
    syscall
    sw $v0, WRK_VALOR01
    lw $t0, WRK_VALOR01
    li $t1, 0
    sgt $t0, $t0, $t1
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _ELSE_0
    la $a0, WRK_VALIDA01
    la $a1, _STR_1
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j _ENDIF_0
_ELSE_0:
    la $a0, _STR_2
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0001_INSERIR_VALOR
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
_ENDIF_0:

L_0001_END:
    jr $ra

L_0021_INSERIR_VALOR:
    la $a0, _STR_3
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    li $v0, 5
    syscall
    sw $v0, WRK_VALOR02
    lw $t0, WRK_VALOR02
    li $t1, 0
    sgt $t0, $t0, $t1
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _ELSE_1
    la $a0, WRK_VALIDA02
    la $a1, _STR_4
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j _ENDIF_1
_ELSE_1:
    la $a0, _STR_5
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0021_INSERIR_VALOR
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
_ENDIF_1:

L_0021_END:
    jr $ra

L_0031_INSERIR_VALOR:
    la $a0, _STR_6
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    li $v0, 5
    syscall
    sw $v0, WRK_VALOR03
    lw $t0, WRK_VALOR03
    li $t1, 0
    sgt $t0, $t0, $t1
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _ELSE_2
    la $a0, WRK_VALIDA03
    la $a1, _STR_7
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j _ENDIF_2
_ELSE_2:
    la $a0, _STR_8
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0031_INSERIR_VALOR
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
_ENDIF_2:

L_0031_END:
    jr $ra

L_0002_CALCULAR_MEDIA:
    la $a0, WRK_VALIDA01
    la $a1, _STR_9
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcmp
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    seq $t0, $v0, $zero
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, WRK_VALIDA02
    la $a1, _STR_10
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcmp
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    seq $t0, $v0, $zero
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t1, 0($sp)
    addiu $sp, $sp, 4
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    and $t0, $t0, $t1
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, WRK_VALIDA03
    la $a1, _STR_11
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcmp
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    seq $t0, $v0, $zero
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
    beqz $t0, _ELSE_3
    la $a0, _STR_12
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    li $v0, 5
    syscall
    sw $v0, WRK_DIVISOR
    lw $t0, WRK_VALOR01
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, WRK_VALOR02
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t1, 0($sp)
    addiu $sp, $sp, 4
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    add $t0, $t0, $t1
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, WRK_VALOR03
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t1, 0($sp)
    addiu $sp, $sp, 4
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    add $t0, $t0, $t1
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    sw $t0, WRK_VALOR_MEDIO
    la $a0, _STR_13
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, _STR_14
    li $v0, 4
    syscall
    lw $a0, WRK_VALOR01
    li $v0, 1
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, _STR_15
    li $v0, 4
    syscall
    lw $a0, WRK_VALOR02
    li $v0, 1
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, _STR_16
    li $v0, 4
    syscall
    lw $a0, WRK_VALOR03
    li $v0, 1
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, _STR_17
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, _STR_18
    li $v0, 4
    syscall
    lw $a0, WRK_VALOR_MEDIO
    li $v0, 1
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    lw $t0, WRK_VALOR_MEDIO
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, WRK_DIVISOR
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t1, 0($sp)
    addiu $sp, $sp, 4
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    div $t0, $t1
    mflo $t0
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    sw $t0, WRK_VALOR_MEDIO
    la $a0, _STR_19
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, _STR_20
    li $v0, 4
    syscall
    lw $a0, WRK_VALOR_MEDIO
    li $v0, 1
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    j _ENDIF_3
_ELSE_3:
    la $a0, _STR_21
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, _STR_22
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, WRK_VALIDA01
    la $a1, _STR_23
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcmp
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    seq $t0, $v0, $zero
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _ELSE_4
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0001_INSERIR_VALOR
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j _ENDIF_4
_ELSE_4:
    la $a0, WRK_VALIDA02
    la $a1, _STR_24
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcmp
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    seq $t0, $v0, $zero
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _ELSE_5
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0021_INSERIR_VALOR
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j _ENDIF_5
_ELSE_5:
    la $a0, WRK_VALIDA03
    la $a1, _STR_25
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcmp
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    seq $t0, $v0, $zero
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _ELSE_6
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0031_INSERIR_VALOR
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
_ELSE_6:
_ENDIF_6:
_ENDIF_5:
_ENDIF_4:
_ENDIF_3:

L_0002_END:
    jr $ra

L_9999_FINALIZAR:
    la $a0, _STR_26
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    li $v0, 10
    syscall

L_9999_END:
    jr $ra

_strcpy:
    lb $t9, 0($a1)
    sb $t9, 0($a0)
    beqz $t9, _strcpy_done
    addiu $a0, $a0, 1
    addiu $a1, $a1, 1
    j _strcpy
_strcpy_done:
    jr $ra

_strcmp:
    lb $t8, 0($a0)
    lb $t9, 0($a1)
    bne $t8, $t9, _strcmp_diff
    beqz $t8, _strcmp_eq
    addiu $a0, $a0, 1
    addiu $a1, $a1, 1
    j _strcmp
_strcmp_diff:
    subu $v0, $t8, $t9
    jr $ra
_strcmp_eq:
    li $v0, 0
    jr $ra

_strip_nl:
    lb $t9, 0($a0)
    beqz $t9, _strip_done
    li $t8, 10
    beq $t9, $t8, _strip_zero
    li $t8, 13
    beq $t9, $t8, _strip_zero
    addiu $a0, $a0, 1
    j _strip_nl
_strip_zero:
    sb $zero, 0($a0)
_strip_done:
    jr $ra

_pow:
    li $v0, 1
_pow_loop:
    blez $a1, _pow_done
    mul $v0, $v0, $a0
    addiu $a1, $a1, -1
    j _pow_loop
_pow_done:
    jr $ra
