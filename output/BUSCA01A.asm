.data
_NL: .asciiz "\n"
_SPACE: .asciiz " "
.align 2
_RETURN_CODE: .word 0
_READ_STATUS: .word 0
_IO_BUF: .space 256
_FPATH_ARQUIVO_ENTRADA: .asciiz "CADASTRO2.dat"
.align 2
_FD_ARQUIVO_ENTRADA: .word -1
.align 2
REGISTRO_ENTRADA: .space 128
NOME: .space 31
.align 2
IDADE: .word 0
.align 2
CPF: .word 0
WRK_FIM_ARQUIVO: .asciiz "N"
.align 2
WRK_CPF_PROCURADO: .word 0
.align 2
WRK_CPF_LISTADO: .word 0
WRK_CPF_ENCONTRADO: .asciiz "N"
.align 2
WRK_IND1: .word 0
_STR_0: .asciiz "DIGITE O CPF A SER PROCURADO: "
_STR_1: .asciiz "S"
_STR_2: .asciiz "S"
_STR_3: .asciiz "S"
_STR_4: .asciiz "CPF NÃO ENCONTRADO!"
_STR_5: .asciiz "CPF ENCONTRADO!"
_STR_6: .asciiz "S"
_STR_7: .asciiz "FIM DE PROGRAMA"
_STR_8: .asciiz "QUANTIDADE DE REGISTROS LIDOS: "

.text
.globl main
main:

L_0000_PROCESSAR:
    la $a0, _FPATH_ARQUIVO_ENTRADA
    li $a1, 0
    li $a2, 0
    li $v0, 13
    syscall
    sw $v0, _FD_ARQUIVO_ENTRADA
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0001_LER_ARQUIVO
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, _STR_0
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    li $v0, 5
    syscall
    sw $v0, WRK_CPF_PROCURADO
_LOOP_0:
    la $a0, WRK_CPF_ENCONTRADO
    la $a1, _STR_1
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcmp
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    seq $t0, $v0, $zero
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, WRK_FIM_ARQUIVO
    la $a1, _STR_2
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
    or $t0, $t0, $t1
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    bnez $t0, _END_LOOP_0
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0002_BUSCAR_CPF
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j _LOOP_0
_END_LOOP_0:
    lw $a0, _FD_ARQUIVO_ENTRADA
    li $v0, 16
    syscall
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_9999_FINALIZAR
    lw $ra, 0($sp)
    addiu $sp, $sp, 4

L_0000_END:
    jr $ra

L_0001_LER_ARQUIVO:
    lw $a0, _FD_ARQUIVO_ENTRADA
    la $a1, REGISTRO_ENTRADA
    li $a2, 128
    li $v0, 14
    syscall
    sw $v0, _READ_STATUS
    lw $t0, _READ_STATUS
    bgtz $t0, _ATEND_SKIP_1
    la $a0, WRK_FIM_ARQUIVO
    la $a1, _STR_3
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    la $a0, _STR_4
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
_ATEND_SKIP_1:
    lw $t0, _READ_STATUS
    blez $t0, _NOT_ATEND_SKIP_2
    lw $t0, CPF
    sw $t0, WRK_CPF_LISTADO
    li $t0, 0
    li $t2, 1
    add $t0, $t0, $t2
    lw $t1, WRK_IND1
    add $t1, $t1, $t0
    sw $t1, WRK_IND1
_NOT_ATEND_SKIP_2:

L_0001_END:
    jr $ra

L_0002_BUSCAR_CPF:
    lw $t0, WRK_CPF_PROCURADO
    lw $t1, WRK_CPF_LISTADO
    seq $t0, $t0, $t1
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _ELSE_3
    la $a0, _STR_5
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, WRK_CPF_ENCONTRADO
    la $a1, _STR_6
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _strcpy
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    j _ENDIF_3
_ELSE_3:
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal L_0001_LER_ARQUIVO
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
_ENDIF_3:

L_0002_END:
    jr $ra

L_9999_FINALIZAR:
    la $a0, _STR_7
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    la $a0, _STR_8
    li $v0, 4
    syscall
    lw $a0, WRK_IND1
    li $v0, 1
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
