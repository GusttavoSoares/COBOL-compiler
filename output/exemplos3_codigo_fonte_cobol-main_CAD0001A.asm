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
K1: .double 1
K2: .double 2
K3: .double 3
K4: .double 4
K5: .double 5
K6: .double 6
K7: .double 7
K8: .double 8
K9: .double 9
K10: .double 10
K11: .double 11
K12: .double 12
K13: .double 50
K14: .double 30
K15: .double 18
K16: .double 31
K17: .double 28
K18: .double 20
K19: .double 13
K20: .double 19
.align 2
W0: .word 0
W1: .word 0
W2: .word 0
W3: .word 0
W4: .word 0
W5: .word 0
W6: .word P42
W7: .word 0
W8: .word P35
W9: .word P36
W10: .word 0
W11: .word 0
W12: .word 0
W13: .word 0
W14: .word 0
W15: .word 0
W16: .word 0
W17: .word 0
W18: .word 0
W19: .word 0
W20: .word 0
W21: .word 0
W22: .word 0
W23: .word 0
W24: .word 0
W25: .word 0
W26: .word 0
W27: .word 0
W28: .word 0
W29: .word 0
W30: .word 0
W31: .word 0
W32: .word 0
W33: .word 0
W34: .word 0
W35: .word 0
W36: .word 0
W37: .word 0
W38: .word 0
W39: .word 0
W40: .word 0
W41: .word 0
W42: .word 0
W43: .word P80
W44: .word 0
W45: .word 0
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
R1:    # WRK-MASC-DATA
    .ascii "00/00/"
    .byte 48:4
R7:    # WRK-RETURN-CODE
    .byte 48:4
R8:    # COD001A-REGISTRO
    .byte 48:10
    .byte 32:40
    .byte 48:11
    .byte 32:20
R23:    # COPY002A-HEADER
    .ascii "COPY002A02125"
R26:    # COPY002A-REGISTRO
    .byte 48:4
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:8
R42:    # WRK-DIAS-ANO-YYYYDDD
    .byte 48:7
.align 2
LP45: .word 0    # LINKAGE COD001A-REGISTRO
R61:    # WRK-MAX-TAB-INT
    .ascii "50"
R62:    # WRK-IND1
    .ascii "00"
R63:    # WRK-IND2
    .ascii "00"
R64:    # WRK-CONTEM-REG
    .ascii "N"
R65:    # WRK-FIM-CAD
    .ascii "N"
R66:    # WRK-CHAR-ATUAL
    .ascii " "
R67:    # WRK-NOME-VALIDO
    .ascii "N"
R68:    # WRK-IDADE-VALIDA
    .ascii "N"
R69:    # WRK-DATA-NASC-VALIDA
    .ascii "N"
R70:    # WRK-CONTADOR
    .ascii "000"
R71:    # WRK-TAMANHO
    .ascii "00"
R72:    # WRK-DATA-NASC-AUX
    .ascii "00 00 "
    .byte 48:4
R78:    # WRK-AUXILIAR
    .ascii "00"
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:8
.align 2
LP90: .word 0    # LINKAGE COPY002A-HEADER
.align 2
LP93: .word 0    # LINKAGE COPY002A-REGISTRO
R109:    # WRK-COPY002A-REGISTRO
    .ascii "00"
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:8
R123:    # FIM-ARQUIVO
    .ascii "N"
R124:    # WRK-IND1
    .ascii "00"
.align 2
LP125: .word 0    # LINKAGE COPY002A-HEADER
.align 2
LP128: .word 0    # LINKAGE COPY002A-REGISTRO
R144:    # WRK-COPY002A-REGISTRO
    .ascii "00"
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:8
R158:    # WRK-IND1
    .ascii "00"
R159:    # WRK-IND2
    .ascii "00"
.align 2
LP160: .word 0    # LINKAGE COPY002A-HEADER
.align 2
LP163: .word 0    # LINKAGE COPY002A-REGISTRO
R179:    # WRK-REL0001A-REGISTRO
    .byte 32:100
R181:    # WRK-IND-LINHA
    .ascii "00"
R182:    # WRK-IND-PAGINACAO
    .ascii "01"
R183:    # WRK-IND1
    .ascii "01"
R184:    # WRK-DATA-COMUM
    .byte 48:8
R185:    # WRK-MASC-DATA
    .ascii "00/00/"
    .byte 48:4
R191:    # WRK-MASC-TIME
    .ascii "00:00"
R195:    # WRK-REL0001A-LINHA
    .ascii "**"
    .byte 45:76
    .ascii "**"
R197:    # WRK-REL0001A-LINHA-BRANCO
    .byte 32:80
R198:    # WRK-REL0001A-CAB1
    .ascii "** REL0001A"
    .byte 32:20
    .ascii "COBOL DICAS"
    .byte 32:36
    .ascii "**"
R202:    # WRK-REL0001A-CAB2
    .ascii "** PAG: 00"
    .byte 32:16
    .ascii "RELATORIO CADASTRO USUARIO"
    .byte 32:26
    .ascii "**"
R208:    # WRK-REL0001A-DET1
    .ascii "NOME:"
    .byte 32:32
    .ascii "- CODIGO: 00"
R213:    # WRK-REL0001A-DET2
    .ascii "IDADE:  00 - DATA NASC.:"
    .byte 32:12
    .ascii "- TELEFONE: "
    .byte 48:9
R220:    # WRK-REL0001A-DET3
    .ascii "CARGO:"
    .byte 32:22
    .ascii "- E-MAIL:"
    .byte 32:31
R225:    # WRK-REL0001A-DET4
    .ascii "ENDERECO:"
    .byte 32:51
R228:    # WRK-REL0001A-DET5
    .ascii "CIDADE:"
    .byte 32:38
    .ascii "- ESTADO:"
    .byte 32:4
    .ascii "- CEP: "
    .byte 48:8
R235:    # COD001A-REGISTRO
    .byte 48:10
    .byte 32:40
    .byte 48:11
    .byte 32:20
.align 2
LP250: .word 0    # LINKAGE COPY002A-HEADER
.align 2
LP253: .word 0    # LINKAGE COPY002A-REGISTRO
R269:    # WRK-QTD-REG
    .ascii "00"
R270:    # WRK-IND1
    .ascii "01"
R271:    # WRK-IND2
    .ascii "01"
R272:    # WRK-TEMP
    .byte 32:220
R273:    # WRK-FLAG-CLASS
    .ascii " "
R274:    # WRK-TABELA
    .ascii "00"
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:10
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:8
.align 2
LP289: .word 0    # LINKAGE COPY002A-HEADER
.align 2
LP292: .word 0    # LINKAGE COPY002A-REGISTRO
.align 2
LP308: .word 0    # LINKAGE COD001A-REGISTRO
FN0: .asciiz "ARQUIVO-ENTRADA"
FP0: .asciiz "SEQENT01.dat"
.align 2
FB0: .space 512
F0: .word -1, 0, 0, 0, 0, FB0, FP0, R109, 211
FN1: .asciiz "ARQUIVO-OUT"
FP1: .asciiz "SEQSAI02.dat"
.align 2
FB1: .space 512
F1: .word -1, 0, 0, 0, 0, FB1, FP1, R144, 211
FN2: .asciiz "REL0001A-OUT"
FP2: .asciiz "REL0001A.txt"
.align 2
FB2: .space 512
F2: .word -1, 0, 0, 0, 0, FB2, FP2, R179, 100
LT0:
    .ascii "ERRO NA CHAMADA PROGDATA. RETURN-CODE: "
    .byte 0
LT1:
    .ascii "ERRO NA CHAMADA CAD0002A. RETURN-CODE: "
    .byte 0
LT2:
    .ascii "ERRO NA CHAMADA LER0001A. RETURN-CODE: "
    .byte 0
LT3:
    .ascii "ERRO NA CHAMADA GRAV001A. RETURN-CODE: "
    .byte 0
LT4:
    .ascii "ERRO NA CHAMADA REL0001A. RETURN-CODE: "
    .byte 0
LT5:
    .ascii "NAO H"
    .byte -61
    .byte -127
    .ascii " DADOS INFORMADOS NA TELA"
    .byte 0
LT6:
    .ascii "ERRO NA CHAMADA SORT001A. RETURN-CODE: "
    .byte 0
LT7:
    .ascii "DATA"
    .byte 46:9
    .ascii ": "
    .byte 0
LT8:
    .ascii "JANEIRO"
    .byte 0
LT9:
    .ascii "FEVEREIRO"
    .byte 0
LT10:
    .ascii "MARCO"
    .byte 0
LT11:
    .ascii "ABRIL"
    .byte 0
LT12:
    .ascii "MAIO"
    .byte 0
LT13:
    .ascii "JUNHO"
    .byte 0
LT14:
    .ascii "JULHO"
    .byte 0
LT15:
    .ascii "AGOSTO"
    .byte 0
LT16:
    .ascii "SETEMBRO"
    .byte 0
LT17:
    .ascii "OUTUBRO"
    .byte 0
LT18:
    .ascii "NOVEMBRO"
    .byte 0
LT19:
    .ascii "DEZEMBRO"
    .byte 0
LT20:
    .ascii "INVALIDO"
    .byte 0
LT21:
    .ascii "SEGUNDA-FEIRA"
    .byte 0
LT22:
    .ascii "TERCA-FEIRA"
    .byte 0
LT23:
    .ascii "QUARTA-FEIRA"
    .byte 0
LT24:
    .ascii "QUINTA-FEIRA"
    .byte 0
LT25:
    .ascii "SEXTA-FEIRA"
    .byte 0
LT26:
    .ascii "SABADO"
    .byte 0
LT27:
    .ascii "DOMINGO"
    .byte 0
LT28:
    .ascii "S"
    .byte 0
LT29:
    .ascii "QUANTIDADE DE LIDOS REGISTROS MAIOR QUE 50"
    .byte 0
LT30:
    .ascii "N"
    .byte 0
LT31:
    .byte 61:45
    .byte 0
LT32:
    .byte 32:9
    .ascii "CADASTRO DE USU"
    .byte -61
    .byte -127
    .ascii "RIO"
    .byte 32:17
    .byte 0
LT33:
    .ascii "Digite 'FIM' no campo Nome para sair."
    .byte 0
LT34:
    .ascii "Deseja inserir mais registros?"
    .byte 0
LT35:
    .ascii "Digite o Nome ou digite 'FIM' para sair"
    .byte 0
LT36:
    .ascii "Nome"
    .byte 46:11
    .ascii ": "
    .byte 0
LT37:
    .ascii " "
    .byte 0
LT38:
    .ascii "FIM"
    .byte 0
LT39:
    .ascii "Idade"
    .byte 46:10
    .ascii ": "
    .byte 0
LT40:
    .ascii "Data nasc"
    .byte 46:6
    .ascii ": "
    .byte 0
LT41:
    .ascii "Cargo"
    .byte 46:10
    .ascii ": "
    .byte 0
LT42:
    .ascii "E-mail"
    .byte 46:9
    .ascii ": "
    .byte 0
LT43:
    .ascii "Telefone"
    .byte 46:7
    .ascii ": "
    .byte 0
LT44:
    .ascii "Rua"
    .byte 46:12
    .ascii ": "
    .byte 0
LT45:
    .ascii "Cidade"
    .byte 46:9
    .ascii ": "
    .byte 0
LT46:
    .ascii "Estado"
    .byte 46:9
    .ascii ": "
    .byte 0
LT47:
    .ascii "CEP"
    .byte 46:12
    .ascii ": "
    .byte 0
LT48:
    .ascii "NOME INVALIDO"
    .byte 0
LT49:
    .ascii "FAVOR INFORMAR IDADE CORRETA"
    .byte 0
LT50:
    .ascii "CADASTRO NAO PERMITIDO PARA MENORES DE 18"
    .byte 0
LT51:
    .ascii "DIA NAO INFORMADO"
    .byte 0
LT52:
    .ascii "DIA INVALIDO"
    .byte 0
LT53:
    .ascii "MES NAO INFORMADO"
    .byte 0
LT54:
    .ascii "MES INVALIDO"
    .byte 0
LT55:
    .ascii "ANO INVALIDO"
    .byte 0
LT56:
    .ascii "TAMANHO DO CAMPO CARGO EXCEDENTE"
    .byte 0
LT57:
    .ascii "@"
    .byte 0
LT58:
    .ascii "EMAIL INVALIDO"
    .byte 0
LT59:
    .ascii " @"
    .byte 0
LT60:
    .ascii "@ "
    .byte 0
LT61:
    .ascii "DADOS CADASTRADOS COM SUCESSO!"
    .byte 0
LT62:
    .ascii "ID: "
    .byte 0
LT63:
    .ascii " - NOME: "
    .byte 0
LT64:
    .ascii "ARQUIVO GRAVADO COM SUCESSO!"
    .byte 0
LT65:
    .ascii "RELATORIO GERADO COM SUCESSO!"
    .byte 0
LT66:
    .ascii "DESEJA CLASSICAR OS REGISTROS POR NOME?"
    .byte 0
LT67:
    .byte 32:7
    .ascii "DIGITE [S]SIM  OU  [N]NAO"
    .byte 32:7
    .byte 0
LT68:
    .ascii "FAVOR DIGITAR 'S' OU 'N'"
    .byte 0
LT69:
    .ascii "DADOS CLASSIFICADOS COM SUCESSO!"
    .byte 0
LT70:
    .ascii "BOM DIA! "
    .byte 0
LT71:
    .ascii "BOA TARDE! "
    .byte 0
LT72:
    .ascii "BOA NOITE! "
    .byte 0
LT73:
    .ascii "MADRUGADA! "
    .byte 0
_IM0:
    .ascii "00"
    .byte 32:30
    .byte 48:10
    .byte 32:70
    .byte 48:9
    .byte 32:82
    .byte 48:8
_IK0:
    .byte 1:211
_IM1:
    .byte 32:20
_IK1:
    .byte 1:20
_IM2:
    .ascii "00"
_IK2:
    .byte 1
    .byte 1
_IM3:
    .byte 32:50
_IK3:
    .byte 1:50
_IM4:
    .ascii "00"
_IK4:
    .byte 1
    .byte 1
_IM5:
    .ascii "00"
_IK5:
    .byte 1
    .byte 1
_IM6:
    .ascii "00"
_IK6:
    .byte 1
    .byte 1
_IM7:
    .ascii "00"
_IK7:
    .byte 1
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
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 6
    la $t1, _L6
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P6
_L6:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 7
    la $t1, _L7
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P7
_L7:
P8:    # 0000-END
_PE8:
    li $a0, 8
    jal _pend
_PE0:
    li $a0, 0
    jal _pend
P1:    # 0001-OBTER-DATA
    la $t0, R8+0
    sw $t0, _RT_ARGS+0
    li $a0, 1
    jal PG1    # CALL PROGDATA
    la $a0, R0+0
    li $a1, 9
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R7+0
    li $a1, 4
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 4
    li $a2, 1
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R7+0
    li $a1, 4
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
    bnez $v0, _L8
    li $t0, 0
_L8:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L9
    la $a0, LT0
    li $v0, 4
    syscall
    la $a0, R7+0
    li $a1, 4
    li $a2, 1
    li $a3, 0
    jal _ndisp
    li $a0, 10
    li $v0, 11
    syscall
    li $v0, 10
    syscall
_L9:
    la $a0, R8+0
    li $a1, 4
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R1+6
    li $a1, 4
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 4
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R8+4
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R1+3
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R8+6
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R1+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
P9:    # 0001-END
_PE9:
    li $a0, 9
    jal _pend
_PE1:
    li $a0, 1
    jal _pend
P3:    # 0002-CAD-USUAR
    la $t0, R26+0
    sw $t0, _RT_ARGS+0
    li $a0, 1
    jal PG2    # CALL CAD0002A
    la $a0, R0+0
    li $a1, 9
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R7+0
    li $a1, 4
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 4
    li $a2, 1
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R7+0
    li $a1, 4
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
    bnez $v0, _L11
    li $t0, 0
_L11:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L12
    la $a0, LT1
    li $v0, 4
    syscall
    la $a0, R7+0
    li $a1, 4
    li $a2, 1
    li $a3, 0
    jal _ndisp
    li $a0, 10
    li $v0, 11
    syscall
    li $v0, 10
    syscall
_L12:
P10:    # 0002-END
_PE10:
    li $a0, 10
    jal _pend
_PE3:
    li $a0, 3
    jal _pend
P2:    # 1002-LER-ARQSEQ
    la $t0, R26+0
    sw $t0, _RT_ARGS+0
    li $a0, 1
    jal PG3    # CALL LER0001A
    la $a0, R0+0
    li $a1, 9
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R7+0
    li $a1, 4
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 4
    li $a2, 1
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R7+0
    li $a1, 4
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
    bnez $v0, _L14
    li $t0, 0
_L14:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L15
    la $a0, LT2
    li $v0, 4
    syscall
    la $a0, R7+0
    li $a1, 4
    li $a2, 1
    li $a3, 0
    jal _ndisp
    li $a0, 10
    li $v0, 11
    syscall
    li $v0, 10
    syscall
_L15:
P11:    # 1002-END
_PE11:
    li $a0, 11
    jal _pend
_PE2:
    li $a0, 2
    jal _pend
P5:    # 0003-GRAVA-ARQSEQ
    la $t0, R26+0
    sw $t0, _RT_ARGS+0
    li $a0, 1
    jal PG4    # CALL GRAV001A
    la $a0, R0+0
    li $a1, 9
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R7+0
    li $a1, 4
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 4
    li $a2, 1
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R7+0
    li $a1, 4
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
    bnez $v0, _L17
    li $t0, 0
_L17:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L18
    la $a0, LT3
    li $v0, 4
    syscall
    la $a0, R7+0
    li $a1, 4
    li $a2, 1
    li $a3, 0
    jal _ndisp
    li $a0, 10
    li $v0, 11
    syscall
    li $v0, 10
    syscall
_L18:
P12:    # 0003-END
_PE12:
    li $a0, 12
    jal _pend
_PE5:
    li $a0, 5
    jal _pend
P6:    # 0004-REL-USUAR
    la $a0, R26+0
    li $a1, 2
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
    bnez $v0, _L20
    li $t0, 0
_L20:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L21
    la $t0, R26+0
    sw $t0, _RT_ARGS+0
    li $a0, 1
    jal PG5    # CALL REL0001A
    la $a0, R0+0
    li $a1, 9
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R7+0
    li $a1, 4
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 4
    li $a2, 1
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R7+0
    li $a1, 4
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
    bnez $v0, _L23
    li $t0, 0
_L23:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L24
    la $a0, LT4
    li $v0, 4
    syscall
    la $a0, R7+0
    li $a1, 4
    li $a2, 1
    li $a3, 0
    jal _ndisp
    li $a0, 10
    li $v0, 11
    syscall
    li $v0, 10
    syscall
_L24:
    j _L22
_L21:
    la $a0, LT5
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
_L22:
P13:    # 0004-END
_PE13:
    li $a0, 13
    jal _pend
_PE6:
    li $a0, 6
    jal _pend
P4:    # 0005-CLASSIFICAR-REG
    la $t0, R26+0
    sw $t0, _RT_ARGS+0
    li $a0, 1
    jal PG6    # CALL SORT001A
    la $a0, R0+0
    li $a1, 9
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R7+0
    li $a1, 4
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 4
    li $a2, 1
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R7+0
    li $a1, 4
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
    bnez $v0, _L26
    li $t0, 0
_L26:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L27
    la $a0, LT6
    li $v0, 4
    syscall
    la $a0, R7+0
    li $a1, 4
    li $a2, 1
    li $a3, 0
    jal _ndisp
    li $a0, 10
    li $v0, 11
    syscall
    li $v0, 10
    syscall
_L27:
P14:    # 0005-END
_PE14:
    li $a0, 14
    jal _pend
_PE4:
    li $a0, 4
    jal _pend
P7:    # 9999-FINALIZAR
    la $a0, LT7
    li $v0, 4
    syscall
    la $a0, R1+0
    li $a1, 10
    jal _aprint
    li $a0, 10
    li $v0, 11
    syscall
    li $v0, 10
    syscall
P15:    # 9999-END
_PE15:
    li $a0, 15
    jal _pend
_PE7:
    li $a0, 7
    jal _pend
    li $v0, 10
    syscall

# ===== subprogram PROGDATA =====
PG1:
    sw $ra, W0
    lw $t0, _RT_PSP
    sw $t0, W1
    lw $t0, _RT_ARGS+0
    sw $t0, LP45
P16:    # 0000-PROCESSAR
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 17
    la $t1, _L29
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P17
_L29:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 18
    la $t1, _L30
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P18
_L30:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 19
    la $t1, _L31
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P19
_L31:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 20
    la $t1, _L32
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P20
_L32:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 21
    la $t1, _L33
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P21
_L33:
P22:    # 0000-END
_PE22:
    li $a0, 22
    jal _pend
_PE16:
    li $a0, 16
    jal _pend
P17:    # 0001-OBTER-DATA
    li $a0, 2
    jal _dtfmt
    addiu $sp, $sp, -8
    sw $v0, 4($sp)
    sw $v1, 0($sp)
    lw $t0, LP45
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 8
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    li $a0, 6
    jal _dtfmt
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
    lw $t0, LP45
    addiu $t0, $t0, 8
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
P23:    # 0001-END
_PE23:
    li $a0, 23
    jal _pend
_PE17:
    li $a0, 17
    jal _pend
P18:    # 0002-OBTER-DESC-MES
    lw $t0, LP45
    addiu $t0, $t0, 4
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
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
    beqz $v0, _L35
    j _L36
_L35:
    lw $t0, LP45
    addiu $t0, $t0, 10
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT8
    li $a3, 7
    jal _amove
    j _L34
_L36:
    lw $t0, LP45
    addiu $t0, $t0, 4
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K2
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    beqz $v0, _L37
    j _L38
_L37:
    lw $t0, LP45
    addiu $t0, $t0, 10
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT9
    li $a3, 9
    jal _amove
    j _L34
_L38:
    lw $t0, LP45
    addiu $t0, $t0, 4
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K3
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    beqz $v0, _L39
    j _L40
_L39:
    lw $t0, LP45
    addiu $t0, $t0, 10
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT10
    li $a3, 5
    jal _amove
    j _L34
_L40:
    lw $t0, LP45
    addiu $t0, $t0, 4
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K4
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    beqz $v0, _L41
    j _L42
_L41:
    lw $t0, LP45
    addiu $t0, $t0, 10
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT11
    li $a3, 5
    jal _amove
    j _L34
_L42:
    lw $t0, LP45
    addiu $t0, $t0, 4
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K5
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    beqz $v0, _L43
    j _L44
_L43:
    lw $t0, LP45
    addiu $t0, $t0, 10
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT12
    li $a3, 4
    jal _amove
    j _L34
_L44:
    lw $t0, LP45
    addiu $t0, $t0, 4
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K6
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    beqz $v0, _L45
    j _L46
_L45:
    lw $t0, LP45
    addiu $t0, $t0, 10
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT13
    li $a3, 5
    jal _amove
    j _L34
_L46:
    lw $t0, LP45
    addiu $t0, $t0, 4
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K7
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    beqz $v0, _L47
    j _L48
_L47:
    lw $t0, LP45
    addiu $t0, $t0, 10
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT14
    li $a3, 5
    jal _amove
    j _L34
_L48:
    lw $t0, LP45
    addiu $t0, $t0, 4
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K8
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    beqz $v0, _L49
    j _L50
_L49:
    lw $t0, LP45
    addiu $t0, $t0, 10
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT15
    li $a3, 6
    jal _amove
    j _L34
_L50:
    lw $t0, LP45
    addiu $t0, $t0, 4
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K9
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    beqz $v0, _L51
    j _L52
_L51:
    lw $t0, LP45
    addiu $t0, $t0, 10
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT16
    li $a3, 8
    jal _amove
    j _L34
_L52:
    lw $t0, LP45
    addiu $t0, $t0, 4
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K10
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    beqz $v0, _L53
    j _L54
_L53:
    lw $t0, LP45
    addiu $t0, $t0, 10
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT17
    li $a3, 7
    jal _amove
    j _L34
_L54:
    lw $t0, LP45
    addiu $t0, $t0, 4
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K11
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    beqz $v0, _L55
    j _L56
_L55:
    lw $t0, LP45
    addiu $t0, $t0, 10
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT18
    li $a3, 8
    jal _amove
    j _L34
_L56:
    lw $t0, LP45
    addiu $t0, $t0, 4
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K12
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    beqz $v0, _L57
    j _L58
_L57:
    lw $t0, LP45
    addiu $t0, $t0, 10
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT19
    li $a3, 8
    jal _amove
    j _L34
_L58:
    j _L59
    j _L60
_L59:
    lw $t0, LP45
    addiu $t0, $t0, 10
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT20
    li $a3, 8
    jal _amove
    j _L34
_L60:
_L34:
P24:    # 0002-END
_PE24:
    li $a0, 24
    jal _pend
_PE18:
    li $a0, 18
    jal _pend
P19:    # 0003-OBTER-DESC-SEM
    lw $t0, LP45
    addiu $t0, $t0, 8
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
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
    beqz $v0, _L62
    j _L63
_L62:
    lw $t0, LP45
    addiu $t0, $t0, 30
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT21
    li $a3, 13
    jal _amove
    j _L61
_L63:
    lw $t0, LP45
    addiu $t0, $t0, 8
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K2
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    beqz $v0, _L64
    j _L65
_L64:
    lw $t0, LP45
    addiu $t0, $t0, 30
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT22
    li $a3, 11
    jal _amove
    j _L61
_L65:
    lw $t0, LP45
    addiu $t0, $t0, 8
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K3
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    beqz $v0, _L66
    j _L67
_L66:
    lw $t0, LP45
    addiu $t0, $t0, 30
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT23
    li $a3, 12
    jal _amove
    j _L61
_L67:
    lw $t0, LP45
    addiu $t0, $t0, 8
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K4
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    beqz $v0, _L68
    j _L69
_L68:
    lw $t0, LP45
    addiu $t0, $t0, 30
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT24
    li $a3, 12
    jal _amove
    j _L61
_L69:
    lw $t0, LP45
    addiu $t0, $t0, 8
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K5
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    beqz $v0, _L70
    j _L71
_L70:
    lw $t0, LP45
    addiu $t0, $t0, 30
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT25
    li $a3, 11
    jal _amove
    j _L61
_L71:
    lw $t0, LP45
    addiu $t0, $t0, 8
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K6
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    beqz $v0, _L72
    j _L73
_L72:
    lw $t0, LP45
    addiu $t0, $t0, 30
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT26
    li $a3, 6
    jal _amove
    j _L61
_L73:
    lw $t0, LP45
    addiu $t0, $t0, 8
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K7
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    beqz $v0, _L74
    j _L75
_L74:
    lw $t0, LP45
    addiu $t0, $t0, 30
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT27
    li $a3, 7
    jal _amove
    j _L61
_L75:
    j _L76
    j _L77
_L76:
    lw $t0, LP45
    addiu $t0, $t0, 30
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT20
    li $a3, 8
    jal _amove
    j _L61
_L77:
_L61:
P25:    # 0003-END
_PE25:
    li $a0, 25
    jal _pend
_PE19:
    li $a0, 19
    jal _pend
P20:    # 0004-OBTER-DIAS-ANO
    li $a0, 5
    jal _dtfmt
    addiu $sp, $sp, -8
    sw $v0, 4($sp)
    sw $v1, 0($sp)
    la $a0, R42+0
    li $a1, 7
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    la $a0, R42+4
    li $a1, 3
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    lw $t0, LP45
    addiu $t0, $t0, 50
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 3
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 3
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
P26:    # 0004-END
_PE26:
    li $a0, 26
    jal _pend
_PE20:
    li $a0, 20
    jal _pend
P21:    # 9999-FINALIZAR
    lw $t0, W1
    sw $t0, _RT_PSP
    lw $ra, W0
    jr $ra
P27:    # 9999-END
_PE27:
    li $a0, 27
    jal _pend
_PE21:
    li $a0, 21
    jal _pend
    lw $t0, W1
    sw $t0, _RT_PSP
    lw $ra, W0
    jr $ra

# ===== subprogram CAD0002A =====
PG2:
    sw $ra, W2
    lw $t0, _RT_PSP
    sw $t0, W3
    lw $t0, _RT_ARGS+0
    sw $t0, LP93
P28:    # 0000-PROCESSAR
    lw $t0, LP93
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K13
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    li $t0, 1
    bltz $v0, _L78
    li $t0, 0
_L78:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L79
    lw $t0, LP93
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R62+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
_L81:
    la $a2, LT28
    li $a3, 1
    la $a0, R65+0
    li $a1, 1
    jal _acmp
    li $t0, 1
    beqz $v0, _L83
    li $t0, 0
_L83:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    bnez $t0, _L82
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 29
    la $t1, _L84
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P29
_L84:
    j _L81
_L82:
    j _L80
_L79:
    la $a0, LT29
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
_L80:
    la $a0, R62+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    lw $t0, LP93
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 30
    la $t1, _L85
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P30
_L85:
P31:    # 0000-END
_PE31:
    li $a0, 31
    jal _pend
_PE28:
    li $a0, 28
    jal _pend
P29:    # 0001-OBTER-DADOS-TELA
    la $a0, R78+0
    li $a1, 211
    la $a2, _IM0
    la $a3, _IK0
    jal _imgcopy
    la $a0, R67+0
    li $a1, 1
    la $a2, LT30
    li $a3, 1
    jal _amove
    la $a2, LT30
    li $a3, 1
    la $a0, R64+0
    li $a1, 1
    jal _acmp
    li $t0, 1
    beqz $v0, _L86
    li $t0, 0
_L86:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L87
    li $a0, 32
    li $v0, 11
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, LT31
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, LT32
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, LT31
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    li $a0, 32
    li $v0, 11
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, LT33
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    j _L88
_L87:
    li $a0, 32
    li $v0, 11
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, LT34
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, LT35
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
_L88:
    la $a0, LT36
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
_L89:
    la $a2, LT28
    li $a3, 1
    la $a0, R67+0
    li $a1, 1
    jal _acmp
    li $t0, 1
    beqz $v0, _L91
    li $t0, 0
_L91:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    bnez $t0, _L90
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 32
    la $t1, _L92
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P32
_L92:
    j _L89
_L90:
    la $a0, R78+2
    li $a1, 30
    la $a2, LT37
    li $a3, 1
    jal _acmpp
    li $t0, 1
    bnez $v0, _L93
    li $t0, 0
_L93:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a2, LT38
    li $a3, 3
    la $a0, R78+2
    li $a1, 30
    jal _acmp
    li $t0, 1
    bnez $v0, _L94
    li $t0, 0
_L94:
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
    beqz $t0, _L95
    sw $zero, _RT_DIVZ
    sw $zero, W4
    la $a0, R62+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K1
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    add.d $f0, $f12, $f14
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R62+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, LT39
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
_L97:
    la $a2, LT28
    li $a3, 1
    la $a0, R68+0
    li $a1, 1
    jal _acmp
    li $t0, 1
    beqz $v0, _L99
    li $t0, 0
_L99:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    bnez $t0, _L98
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 33
    la $t1, _L100
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P33
_L100:
    j _L97
_L98:
    la $a0, LT40
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
_L101:
    la $a2, LT28
    li $a3, 1
    la $a0, R69+0
    li $a1, 1
    jal _acmp
    li $t0, 1
    beqz $v0, _L103
    li $t0, 0
_L103:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    bnez $t0, _L102
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 34
    la $t1, _L104
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P34
_L104:
    j _L101
_L102:
    la $a0, LT41
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 35
    la $t1, _L105
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P35
_L105:
    la $a0, LT42
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 36
    la $t1, _L106
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P36
_L106:
    la $a0, LT43
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    jal _accept
    li $t0, 9
    ble $v1, $t0, _L107
    move $v1, $t0
_L107:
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
    la $a0, R78+112
    li $a1, 9
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 9
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, LT44
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    jal _accept
    addiu $sp, $sp, -8
    sw $v0, 4($sp)
    sw $v1, 0($sp)
    la $a0, R78+121
    li $a1, 50
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    la $a0, LT45
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    jal _accept
    addiu $sp, $sp, -8
    sw $v0, 4($sp)
    sw $v1, 0($sp)
    la $a0, R78+171
    li $a1, 30
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    la $a0, LT46
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    jal _accept
    addiu $sp, $sp, -8
    sw $v0, 4($sp)
    sw $v1, 0($sp)
    la $a0, R78+201
    li $a1, 2
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    la $a0, LT47
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    jal _accept
    li $t0, 8
    ble $v1, $t0, _L108
    move $v1, $t0
_L108:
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
    la $a0, R78+203
    li $a1, 8
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 8
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R64+0
    li $a1, 1
    la $a2, LT28
    li $a3, 1
    jal _amove
    j _L96
_L95:
    la $a0, R65+0
    li $a1, 1
    la $a2, LT28
    li $a3, 1
    jal _amove
    la $a0, R64+0
    li $a1, 1
    la $a2, LT30
    li $a3, 1
    jal _amove
_L96:
    la $a2, LT28
    li $a3, 1
    la $a0, R64+0
    li $a1, 1
    jal _acmp
    li $t0, 1
    beqz $v0, _L109
    li $t0, 0
_L109:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L110
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 37
    la $t1, _L112
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P37
_L112:
_L110:
P38:    # 0001-END
_PE38:
    li $a0, 38
    jal _pend
_PE29:
    li $a0, 29
    jal _pend
P37:    # 0002-MOVER-DADOS
    la $a0, R62+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    lw $t0, LP93
    addiu $t0, $t0, 2
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R62+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    lw $t0, LP93
    addiu $t0, $t0, 4
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R62+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 30
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, R78+2
    li $a3, 30
    jal _amove
    la $a0, R78+32
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    lw $t0, LP93
    addiu $t0, $t0, 34
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R62+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R78+34
    li $a1, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    lw $t0, LP93
    addiu $t0, $t0, 36
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R62+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 8
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 8
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    lw $t0, LP93
    addiu $t0, $t0, 44
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R62+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, R78+42
    li $a3, 20
    jal _amove
    lw $t0, LP93
    addiu $t0, $t0, 64
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R62+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 50
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, R78+62
    li $a3, 50
    jal _amove
    la $a0, R78+112
    li $a1, 9
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    lw $t0, LP93
    addiu $t0, $t0, 114
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R62+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 9
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 9
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    lw $t0, LP93
    addiu $t0, $t0, 123
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R62+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 50
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, R78+121
    li $a3, 50
    jal _amove
    lw $t0, LP93
    addiu $t0, $t0, 173
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R62+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 30
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, R78+171
    li $a3, 30
    jal _amove
    lw $t0, LP93
    addiu $t0, $t0, 203
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R62+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, R78+201
    li $a3, 2
    jal _amove
    la $a0, R78+203
    li $a1, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    lw $t0, LP93
    addiu $t0, $t0, 205
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R62+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 8
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 8
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
P39:    # 0002-END
_PE39:
    li $a0, 39
    jal _pend
_PE37:
    li $a0, 37
    jal _pend
P32:    # 0011-VALIDAR-NOME
    la $a0, R70+0
    li $a1, 3
    li $a2, 48
    jal _afill
    jal _accept
    addiu $sp, $sp, -8
    sw $v0, 4($sp)
    sw $v1, 0($sp)
    la $a0, R78+2
    li $a1, 30
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    l.d $f0, K1
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R63+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
_L113:
    la $a0, R63+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K14
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    li $t0, 1
    bgtz $v0, _L115
    li $t0, 0
_L115:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    bnez $t0, _L114
    la $t0, R78+2
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R63+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $v0, 1
    addiu $sp, $sp, -4
    sw $v0, 0($sp)
    la $a0, R66+0
    li $a1, 1
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    la $a0, R66+0
    li $a1, 1
    li $a2, 0
    jal _isnum
    addiu $sp, $sp, -4
    sw $v0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L116
    sw $zero, _RT_DIVZ
    sw $zero, W5
    la $a0, R70+0
    li $a1, 3
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K1
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    add.d $f0, $f12, $f14
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R70+0
    li $a1, 3
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 3
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
_L116:
    la $a0, R63+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K1
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    add.d $f0, $f12, $f14
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R63+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    j _L113
_L114:
    la $a0, R70+0
    li $a1, 3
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
    beqz $v0, _L118
    li $t0, 0
_L118:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L119
    la $a0, R67+0
    li $a1, 1
    la $a2, LT28
    li $a3, 1
    jal _amove
    j _L120
_L119:
    la $a0, R67+0
    li $a1, 1
    la $a2, LT30
    li $a3, 1
    jal _amove
    la $a0, LT48
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
_L120:
P40:    # 0011-END
_PE40:
    li $a0, 40
    jal _pend
_PE32:
    li $a0, 32
    jal _pend
P33:    # 0012-VALIDAR-IDADE
    jal _accept
    li $t0, 2
    ble $v1, $t0, _L121
    move $v1, $t0
_L121:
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
    la $a0, R78+32
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R78+32
    li $a1, 2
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
    beqz $v0, _L123
    j _L124
_L123:
    la $a0, LT49
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, R68+0
    li $a1, 1
    la $a2, LT30
    li $a3, 1
    jal _amove
    j _L122
_L124:
    la $a0, R78+32
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K15
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    bltz $v0, _L125
    j _L126
_L125:
    la $a0, LT50
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, R68+0
    li $a1, 1
    la $a2, LT30
    li $a3, 1
    jal _amove
    j _L122
_L126:
    j _L127
    j _L128
_L127:
    la $a0, R68+0
    li $a1, 1
    la $a2, LT28
    li $a3, 1
    jal _amove
    j _L122
_L128:
_L122:
P41:    # 0012-END
_PE41:
    li $a0, 41
    jal _pend
_PE33:
    li $a0, 33
    jal _pend
P34:    # 0014-VALIDAR-DATA-NASC
    jal _accept
    addiu $sp, $sp, -8
    sw $v0, 4($sp)
    sw $v1, 0($sp)
    la $a0, R72+0
    li $a1, 10
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    la $a0, R72+0
    li $a1, 2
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
    beqz $v0, _L130
    j _L131
_L130:
    la $a0, LT51
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, R69+0
    li $a1, 1
    la $a2, LT30
    li $a3, 1
    jal _amove
    lw $t0, W6
    jr $t0
    j _L129
_L131:
    la $a0, R72+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K16
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    bgtz $v0, _L132
    j _L133
_L132:
    la $a0, LT52
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, R69+0
    li $a1, 1
    la $a2, LT30
    li $a3, 1
    jal _amove
    j P42
    j _L129
_L133:
    la $a0, R72+0
    li $a1, 2
    li $a2, 0
    jal _isnum
    beqz $v0, _L134
    j _L135
_L134:
    la $a0, LT52
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, R69+0
    li $a1, 1
    la $a2, LT30
    li $a3, 1
    jal _amove
    j P42
    j _L129
_L135:
    j _L136
    j _L137
_L136:
    la $a0, R69+0
    li $a1, 1
    la $a2, LT28
    li $a3, 1
    jal _amove
    j _L129
_L137:
_L129:
    la $a0, R72+3
    li $a1, 2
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
    beqz $v0, _L139
    j _L140
_L139:
    la $a0, LT53
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, R69+0
    li $a1, 1
    la $a2, LT30
    li $a3, 1
    jal _amove
    j P42
    j _L138
_L140:
    la $a0, R72+3
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K12
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    bgtz $v0, _L141
    j _L142
_L141:
    la $a0, LT54
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, R69+0
    li $a1, 1
    la $a2, LT30
    li $a3, 1
    jal _amove
    j P42
    j _L138
_L142:
    la $a0, R72+3
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K2
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    beqz $v0, _L143
    j _L144
_L143:
    la $a0, R72+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K17
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    li $t0, 1
    bgtz $v0, _L145
    li $t0, 0
_L145:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L146
    la $a0, LT52
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, R69+0
    li $a1, 1
    la $a2, LT30
    li $a3, 1
    jal _amove
    j P42
    j _L147
_L146:
    la $a0, R69+0
    li $a1, 1
    la $a2, LT28
    li $a3, 1
    jal _amove
_L147:
    j _L138
_L144:
    la $a0, R72+3
    li $a1, 2
    li $a2, 0
    jal _isnum
    beqz $v0, _L148
    j _L149
_L148:
    la $a0, LT54
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, R69+0
    li $a1, 1
    la $a2, LT30
    li $a3, 1
    jal _amove
    j P42
    j _L138
_L149:
    j _L150
    j _L151
_L150:
    la $a0, R69+0
    li $a1, 1
    la $a2, LT28
    li $a3, 1
    jal _amove
    j _L138
_L151:
_L138:
    la $a0, R72+6
    li $a1, 4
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
    beqz $v0, _L153
    j _L154
_L153:
    la $a0, LT55
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, R69+0
    li $a1, 1
    la $a2, LT30
    li $a3, 1
    jal _amove
    j P42
    j _L152
_L154:
    la $a0, R72+6
    li $a1, 4
    li $a2, 0
    jal _isnum
    beqz $v0, _L155
    j _L156
_L155:
    la $a0, LT55
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, R69+0
    li $a1, 1
    la $a2, LT30
    li $a3, 1
    jal _amove
    j P42
    j _L152
_L156:
    j _L157
    j _L158
_L157:
    la $a0, R69+0
    li $a1, 1
    la $a2, LT28
    li $a3, 1
    jal _amove
    j _L152
_L158:
_L152:
    la $a0, R78+34
    li $a1, 2
    la $a2, R72+0
    li $a3, 2
    jal _amoven
    la $a0, R78+36
    li $a1, 2
    la $a2, R72+3
    li $a3, 2
    jal _amoven
    la $a0, R78+38
    li $a1, 4
    la $a2, R72+6
    li $a3, 4
    jal _amoven
P42:    # 0014-END
_PE42:
    li $a0, 42
    jal _pend
_PE34:
    li $a0, 34
    jal _pend
P35:    # 0015-VALIDAR-CARGO
    la $a0, R78+42
    li $a1, 20
    la $a2, _IM1
    la $a3, _IK1
    jal _imgcopy
    la $a0, R71+0
    li $a1, 2
    la $a2, _IM2
    la $a3, _IK2
    jal _imgcopy
    jal _accept
    addiu $sp, $sp, -8
    sw $v0, 4($sp)
    sw $v1, 0($sp)
    la $a0, R78+42
    li $a1, 20
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    la $a2, R78+42
    li $a3, 20
    ble $a3, 1024, _L159
    li $a3, 1024
_L159:
    la $a0, _FB0
    move $a1, $a3
    addiu $sp, $sp, -4
    sw $a3, 0($sp)
    jal _amove
    la $a0, _FB0
    lw $a1, 0($sp)
    jal _fn_reverse
    la $t0, _FB0
    lw $t1, 0($sp)
    addiu $sp, $sp, 4
    addiu $sp, $sp, -8
    sw $t0, 4($sp)
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    sw $a0, _RT_IP
    sw $a1, _RT_IP+4
    li $t0, 2
    sw $t0, _RT_IP+8
    la $a0, LT37
    li $a1, 1
    sw $a0, _RT_IP+12
    sw $a1, _RT_IP+16
    sw $zero, _RT_IP+24
    sw $zero, _RT_IP+32
    jal _insp_tally
    sw $v0, _RT_TMPI
    la $a0, R71+0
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
    la $a0, R71+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    sw $zero, _RT_DIVZ
    sw $zero, W7
    la $a0, R71+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K18
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    sub.d $f0, $f12, $f14
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R71+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R71+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K18
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    li $t0, 1
    bgtz $v0, _L160
    li $t0, 0
_L160:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L161
    la $a0, LT56
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    lw $t0, W8
    jr $t0
_L161:
P43:    # 0015-END
_PE43:
    li $a0, 43
    jal _pend
_PE35:
    li $a0, 35
    jal _pend
P36:    # 0016-VALIDAR-EMAIL
    la $a0, R78+62
    li $a1, 50
    la $a2, _IM3
    la $a3, _IK3
    jal _imgcopy
    la $a0, R71+0
    li $a1, 2
    la $a2, _IM4
    la $a3, _IK4
    jal _imgcopy
    jal _accept
    addiu $sp, $sp, -8
    sw $v0, 4($sp)
    sw $v1, 0($sp)
    la $a0, R78+62
    li $a1, 50
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    la $a0, R78+62
    li $a1, 50
    la $a2, LT37
    li $a3, 1
    jal _acmpp
    li $t0, 1
    bnez $v0, _L163
    li $t0, 0
_L163:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L164
    la $a0, R78+62
    li $a1, 50
    sw $a0, _RT_IP
    sw $a1, _RT_IP+4
    li $t0, 1
    sw $t0, _RT_IP+8
    la $a0, LT57
    li $a1, 1
    sw $a0, _RT_IP+12
    sw $a1, _RT_IP+16
    sw $zero, _RT_IP+24
    sw $zero, _RT_IP+32
    jal _insp_tally
    sw $v0, _RT_TMPI
    la $a0, R71+0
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
    la $a0, R71+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R71+0
    li $a1, 2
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
    beqz $v0, _L166
    li $t0, 0
_L166:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L167
    la $a0, LT58
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    lw $t0, W9
    jr $t0
_L167:
    la $a0, R71+0
    li $a1, 2
    la $a2, _IM5
    la $a3, _IK5
    jal _imgcopy
    la $a0, R78+62
    li $a1, 50
    sw $a0, _RT_IP
    sw $a1, _RT_IP+4
    li $t0, 1
    sw $t0, _RT_IP+8
    la $a0, LT59
    li $a1, 2
    sw $a0, _RT_IP+12
    sw $a1, _RT_IP+16
    sw $zero, _RT_IP+24
    sw $zero, _RT_IP+32
    jal _insp_tally
    sw $v0, _RT_TMPI
    la $a0, R71+0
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
    la $a0, R71+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R71+0
    li $a1, 2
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
    bgtz $v0, _L169
    li $t0, 0
_L169:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L170
    la $a0, LT58
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    j P36
_L170:
    la $a0, R71+0
    li $a1, 2
    la $a2, _IM6
    la $a3, _IK6
    jal _imgcopy
    la $a0, R78+62
    li $a1, 50
    sw $a0, _RT_IP
    sw $a1, _RT_IP+4
    li $t0, 1
    sw $t0, _RT_IP+8
    la $a0, LT60
    li $a1, 2
    sw $a0, _RT_IP+12
    sw $a1, _RT_IP+16
    sw $zero, _RT_IP+24
    sw $zero, _RT_IP+32
    jal _insp_tally
    sw $v0, _RT_TMPI
    la $a0, R71+0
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
    la $a0, R71+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R71+0
    li $a1, 2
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
    bgtz $v0, _L172
    li $t0, 0
_L172:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L173
    la $a0, LT58
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    j P36
_L173:
    la $a0, R71+0
    li $a1, 2
    la $a2, _IM7
    la $a3, _IK7
    jal _imgcopy
    la $a0, R78+62
    li $a1, 50
    sw $a0, _RT_IP
    sw $a1, _RT_IP+4
    li $t0, 2
    sw $t0, _RT_IP+8
    la $a0, LT37
    li $a1, 1
    sw $a0, _RT_IP+12
    sw $a1, _RT_IP+16
    sw $zero, _RT_IP+24
    sw $zero, _RT_IP+32
    jal _insp_tally
    sw $v0, _RT_TMPI
    la $a0, R71+0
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
    la $a0, R71+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R71+0
    li $a1, 2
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
    bgtz $v0, _L175
    li $t0, 0
_L175:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L176
    la $a0, LT58
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    j P36
_L176:
_L164:
P44:    # 0016-END
_PE44:
    li $a0, 44
    jal _pend
_PE36:
    li $a0, 36
    jal _pend
P30:    # 9999-FINALIZAR
    lw $t0, LP93
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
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
    bnez $v0, _L178
    li $t0, 0
_L178:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L179
    la $a0, LT61
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
_L179:
    lw $t0, W3
    sw $t0, _RT_PSP
    lw $ra, W2
    jr $ra
P45:    # 9999-END
_PE45:
    li $a0, 45
    jal _pend
_PE30:
    li $a0, 30
    jal _pend
    lw $t0, W3
    sw $t0, _RT_PSP
    lw $ra, W2
    jr $ra

# ===== subprogram LER0001A =====
PG3:
    sw $ra, W10
    lw $t0, _RT_PSP
    sw $t0, W11
    lw $t0, _RT_ARGS+0
    sw $t0, LP128
P46:    # 0000-PROCESSAR
    la $a0, F0
    li $a1, 1
    jal _fopen
    sw $v0, W12
    lw $a0, W12
    li $a1, 0
    la $a2, FN0
    jal _fstat
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 47
    la $t1, _L181
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P47
_L181:
    lw $t0, LP128
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R124+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
_L182:
    la $a2, LT28
    li $a3, 1
    la $a0, R123+0
    li $a1, 1
    jal _acmp
    li $t0, 1
    beqz $v0, _L184
    li $t0, 0
_L184:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    bnez $t0, _L183
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 48
    la $t1, _L185
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P48
_L185:
    j _L182
_L183:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 49
    la $t1, _L186
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P49
_L186:
P50:    # 0000-END
_PE50:
    li $a0, 50
    jal _pend
_PE46:
    li $a0, 46
    jal _pend
P47:    # 0001-LER-ARQSEQ
    la $a0, F0
    jal _fread
    move $a0, $v0
    li $a1, 0
    la $a2, FN0
    jal _fstat
    addiu $sp, $sp, -4
    sw $v0, 0($sp)
    li $t0, 1
    beq $v0, 10, _L187
    li $t0, 0
    blt $v0, 20, _L188
    bge $v0, 30, _L188
    li $t0, 1
_L187:
_L188:
    sw $t0, W13
    lw $v0, 0($sp)
    addiu $sp, $sp, 4
    bnez $v0, _L189
    la $a0, R109+0
    li $a1, 211
    la $a2, R109+0
    li $a3, 211
    jal _amove
_L189:
    lw $t0, W13
    beqz $t0, _L190
    la $a0, R123+0
    li $a1, 1
    la $a2, LT28
    li $a3, 1
    jal _amove
_L190:
P51:    # 0001-END
_PE51:
    li $a0, 51
    jal _pend
_PE47:
    li $a0, 47
    jal _pend
P48:    # 0002-LER-REGISTRO
    sw $zero, _RT_DIVZ
    sw $zero, W14
    la $a0, R124+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K1
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    add.d $f0, $f12, $f14
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R124+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    lw $t0, LP128
    addiu $t0, $t0, 2
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R124+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 211
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, R109+0
    li $a3, 211
    jal _amove
    la $a2, LT30
    li $a3, 1
    la $a0, R123+0
    li $a1, 1
    jal _acmp
    li $t0, 1
    beqz $v0, _L191
    li $t0, 0
_L191:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L192
    la $a0, LT62
    li $v0, 4
    syscall
    lw $t0, LP128
    addiu $t0, $t0, 2
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R124+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    li $a2, 0
    li $a3, 0
    jal _ndisp
    la $a0, LT63
    li $v0, 4
    syscall
    lw $t0, LP128
    addiu $t0, $t0, 4
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R124+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 30
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _aprint
    li $a0, 10
    li $v0, 11
    syscall
_L192:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 47
    la $t1, _L194
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P47
_L194:
P52:    # 0002-END
_PE52:
    li $a0, 52
    jal _pend
_PE48:
    li $a0, 48
    jal _pend
P49:    # 9999-FINALIZAR
    la $a0, R124+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    lw $t0, LP128
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, F0
    jal _fclose
    sw $v0, W15
    lw $a0, W15
    li $a1, 0
    la $a2, FN0
    jal _fstat
    lw $t0, W11
    sw $t0, _RT_PSP
    lw $ra, W10
    jr $ra
P53:    # 9999-END
_PE53:
    li $a0, 53
    jal _pend
_PE49:
    li $a0, 49
    jal _pend
    lw $t0, W11
    sw $t0, _RT_PSP
    lw $ra, W10
    jr $ra

# ===== subprogram GRAV001A =====
PG4:
    sw $ra, W16
    lw $t0, _RT_PSP
    sw $t0, W17
    lw $t0, _RT_ARGS+0
    sw $t0, LP163
P54:    # 0000-PROCESSAR
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 55
    la $t1, _L195
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P55
_L195:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 56
    la $t1, _L196
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P56
_L196:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 57
    la $t1, _L197
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P57
_L197:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 58
    la $t1, _L198
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P58
_L198:
P59:    # 0000-END
_PE59:
    li $a0, 59
    jal _pend
_PE54:
    li $a0, 54
    jal _pend
P55:    # 0001-ABRE-ARQUIVO
    la $a0, F1
    li $a1, 2
    jal _fopen
    sw $v0, W18
    lw $a0, W18
    li $a1, 0
    la $a2, FN1
    jal _fstat
P60:    # 0001-END
_PE60:
    li $a0, 60
    jal _pend
_PE55:
    li $a0, 55
    jal _pend
P56:    # 0002-ESCREVE-REGISTROS
    l.d $f0, K1
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R158+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
_L199:
    la $a0, R158+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    lw $t0, LP163
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    li $t0, 1
    bgtz $v0, _L201
    li $t0, 0
_L201:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    bnez $t0, _L200
    lw $t0, LP163
    addiu $t0, $t0, 2
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R158+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 211
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    la $a0, R144+0
    li $a1, 211
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    la $a0, F1
    li $a1, 211
    jal _fwrite
    move $a0, $v0
    li $a1, 0
    la $a2, FN1
    jal _fstat
    li $t0, 1
    beq $v0, 10, _L202
    li $t0, 0
    blt $v0, 20, _L203
    bge $v0, 30, _L203
    li $t0, 1
_L202:
_L203:
    sw $t0, W19
    la $a0, R158+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K1
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    add.d $f0, $f12, $f14
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R158+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    j _L199
_L200:
P61:    # 0002-END
_PE61:
    li $a0, 61
    jal _pend
_PE56:
    li $a0, 56
    jal _pend
P57:    # 0003-FECHA-ARQUIVO
    la $a0, F1
    jal _fclose
    sw $v0, W20
    lw $a0, W20
    li $a1, 0
    la $a2, FN1
    jal _fstat
P62:    # 0003-END
_PE62:
    li $a0, 62
    jal _pend
_PE57:
    li $a0, 57
    jal _pend
P58:    # 9999-FINALIZAR
    la $a0, LT64
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    lw $t0, W17
    sw $t0, _RT_PSP
    lw $ra, W16
    jr $ra
P63:    # 9999-END
_PE63:
    li $a0, 63
    jal _pend
_PE58:
    li $a0, 58
    jal _pend
    lw $t0, W17
    sw $t0, _RT_PSP
    lw $ra, W16
    jr $ra

# ===== subprogram REL0001A =====
PG5:
    sw $ra, W21
    lw $t0, _RT_PSP
    sw $t0, W22
    lw $t0, _RT_ARGS+0
    sw $t0, LP253
P64:    # 0000-PROCESSAR
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 65
    la $t1, _L204
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P65
_L204:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 66
    la $t1, _L205
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P66
_L205:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 67
    la $t1, _L206
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P67
_L206:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 68
    la $t1, _L207
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P68
_L207:
_L208:
    la $a0, R183+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    lw $t0, LP253
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    li $t0, 1
    bgtz $v0, _L210
    li $t0, 0
_L210:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    bnez $t0, _L209
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 69
    la $t1, _L211
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P69
_L211:
    j _L208
_L209:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 70
    la $t1, _L212
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P70
_L212:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 71
    la $t1, _L213
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P71
_L213:
P72:    # 0000-END
_PE72:
    li $a0, 72
    jal _pend
_PE64:
    li $a0, 64
    jal _pend
P65:    # 0001-ABRE-ARQUIVO
    la $a0, F2
    li $a1, 2
    jal _fopen
    sw $v0, W23
    lw $a0, W23
    li $a1, 0
    la $a2, FN2
    jal _fstat
P73:    # 0001-END
_PE73:
    li $a0, 73
    jal _pend
_PE65:
    li $a0, 65
    jal _pend
P66:    # 0002-OBTER-DATA
    la $t0, R235+0
    sw $t0, _RT_ARGS+0
    li $a0, 1
    jal PG1    # CALL PROGDATA
P74:    # 0002-END
_PE74:
    li $a0, 74
    jal _pend
_PE66:
    li $a0, 66
    jal _pend
P67:    # 0003-OBTER-TIME
    la $t0, R235+0
    sw $t0, _RT_ARGS+0
    li $a0, 1
    jal PG7    # CALL PROGTIME
P75:    # 0003-END
_PE75:
    li $a0, 75
    jal _pend
_PE67:
    li $a0, 67
    jal _pend
P68:    # 0004-GERAR-CABECALHO
    la $a0, R235+0
    li $a1, 4
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R185+6
    li $a1, 4
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 4
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R235+4
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R185+3
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R235+6
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R185+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R235+53
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R191+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R235+55
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R191+3
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R179+0
    li $a1, 100
    la $a2, R195+0
    li $a3, 80
    jal _amove
    la $a0, F2
    li $a1, 100
    jal _fwrite
    move $a0, $v0
    li $a1, 0
    la $a2, FN2
    jal _fstat
    li $t0, 1
    beq $v0, 10, _L214
    li $t0, 0
    blt $v0, 20, _L215
    bge $v0, 30, _L215
    li $t0, 1
_L214:
_L215:
    sw $t0, W24
    la $a0, R182+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R202+8
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R198+67
    li $a1, 10
    la $a2, R185+0
    li $a3, 10
    jal _amove
    la $a0, R179+0
    li $a1, 100
    la $a2, R198+0
    li $a3, 80
    jal _amove
    la $a0, F2
    li $a1, 100
    jal _fwrite
    move $a0, $v0
    li $a1, 0
    la $a2, FN2
    jal _fstat
    li $t0, 1
    beq $v0, 10, _L216
    li $t0, 0
    blt $v0, 20, _L217
    bge $v0, 30, _L217
    li $t0, 1
_L216:
_L217:
    sw $t0, W25
    la $a0, R202+72
    li $a1, 5
    la $a2, R191+0
    li $a3, 5
    jal _amove
    la $a0, R179+0
    li $a1, 100
    la $a2, R202+0
    li $a3, 80
    jal _amove
    la $a0, F2
    li $a1, 100
    jal _fwrite
    move $a0, $v0
    li $a1, 0
    la $a2, FN2
    jal _fstat
    li $t0, 1
    beq $v0, 10, _L218
    li $t0, 0
    blt $v0, 20, _L219
    bge $v0, 30, _L219
    li $t0, 1
_L218:
_L219:
    sw $t0, W26
    la $a0, R179+0
    li $a1, 100
    la $a2, R195+0
    li $a3, 80
    jal _amove
    la $a0, F2
    li $a1, 100
    jal _fwrite
    move $a0, $v0
    li $a1, 0
    la $a2, FN2
    jal _fstat
    li $t0, 1
    beq $v0, 10, _L220
    li $t0, 0
    blt $v0, 20, _L221
    bge $v0, 30, _L221
    li $t0, 1
_L220:
_L221:
    sw $t0, W27
    sw $zero, _RT_DIVZ
    sw $zero, W28
    la $a0, R181+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K4
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    add.d $f0, $f12, $f14
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R181+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
P76:    # 0004-END
_PE76:
    li $a0, 76
    jal _pend
_PE68:
    li $a0, 68
    jal _pend
P69:    # 0005-GERAR-DETALHE
    la $a0, R181+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K10
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    li $t0, 1
    bgtz $v0, _L222
    li $t0, 0
_L222:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L223
    la $a0, R181+0
    li $a1, 2
    li $a2, 48
    jal _afill
    sw $zero, _RT_DIVZ
    sw $zero, W29
    la $a0, R182+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K1
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    add.d $f0, $f12, $f14
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R182+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R179+0
    li $a1, 100
    la $a2, R197+0
    li $a3, 80
    jal _amove
    la $a0, F2
    li $a1, 100
    jal _fwrite
    move $a0, $v0
    li $a1, 0
    la $a2, FN2
    jal _fstat
    li $t0, 1
    beq $v0, 10, _L225
    li $t0, 0
    blt $v0, 20, _L226
    bge $v0, 30, _L226
    li $t0, 1
_L225:
_L226:
    sw $t0, W30
    sw $zero, _RT_DIVZ
    sw $zero, W31
    la $a0, R181+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K1
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    add.d $f0, $f12, $f14
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R181+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 68
    la $t1, _L227
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P68
_L227:
_L223:
    lw $t0, LP253
    addiu $t0, $t0, 4
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R183+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 30
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    la $a0, R208+6
    li $a1, 30
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    lw $t0, LP253
    addiu $t0, $t0, 2
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R183+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R208+47
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R179+0
    li $a1, 100
    la $a2, R208+0
    li $a3, 49
    jal _amove
    la $a0, F2
    li $a1, 100
    jal _fwrite
    move $a0, $v0
    li $a1, 0
    la $a2, FN2
    jal _fstat
    li $t0, 1
    beq $v0, 10, _L228
    li $t0, 0
    blt $v0, 20, _L229
    bge $v0, 30, _L229
    li $t0, 1
_L228:
_L229:
    sw $t0, W32
    lw $t0, LP253
    addiu $t0, $t0, 36
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R183+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 8
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R184+0
    li $a1, 8
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 8
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R184+0
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _aparses
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R185+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R184+2
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _aparses
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R185+3
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R184+4
    li $a1, 4
    li $a2, 0
    li $a3, 1
    jal _aparses
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R185+6
    li $a1, 4
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 4
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R213+25
    li $a1, 10
    la $a2, R185+0
    li $a3, 10
    jal _amove
    lw $t0, LP253
    addiu $t0, $t0, 34
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R183+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R213+8
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R179+0
    li $a1, 100
    la $a2, R213+0
    li $a3, 57
    jal _amove
    la $a0, F2
    li $a1, 100
    jal _fwrite
    move $a0, $v0
    li $a1, 0
    la $a2, FN2
    jal _fstat
    li $t0, 1
    beq $v0, 10, _L230
    li $t0, 0
    blt $v0, 20, _L231
    bge $v0, 30, _L231
    li $t0, 1
_L230:
_L231:
    sw $t0, W33
    lw $t0, LP253
    addiu $t0, $t0, 44
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R183+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    la $a0, R220+7
    li $a1, 20
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    lw $t0, LP253
    addiu $t0, $t0, 114
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R183+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 9
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R213+48
    li $a1, 9
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 9
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    lw $t0, LP253
    addiu $t0, $t0, 64
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R183+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 50
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    la $a0, R220+38
    li $a1, 30
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    la $a0, R179+0
    li $a1, 100
    la $a2, R220+0
    li $a3, 68
    jal _amove
    la $a0, F2
    li $a1, 100
    jal _fwrite
    move $a0, $v0
    li $a1, 0
    la $a2, FN2
    jal _fstat
    li $t0, 1
    beq $v0, 10, _L232
    li $t0, 0
    blt $v0, 20, _L233
    bge $v0, 30, _L233
    li $t0, 1
_L232:
_L233:
    sw $t0, W34
    lw $t0, LP253
    addiu $t0, $t0, 123
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R183+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 50
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    la $a0, R225+10
    li $a1, 50
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    la $a0, R179+0
    li $a1, 100
    la $a2, R225+0
    li $a3, 60
    jal _amove
    la $a0, F2
    li $a1, 100
    jal _fwrite
    move $a0, $v0
    li $a1, 0
    la $a2, FN2
    jal _fstat
    li $t0, 1
    beq $v0, 10, _L234
    li $t0, 0
    blt $v0, 20, _L235
    bge $v0, 30, _L235
    li $t0, 1
_L234:
_L235:
    sw $t0, W35
    lw $t0, LP253
    addiu $t0, $t0, 173
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R183+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 30
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    la $a0, R228+14
    li $a1, 30
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    lw $t0, LP253
    addiu $t0, $t0, 203
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R183+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    la $a0, R228+55
    li $a1, 2
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    lw $t0, LP253
    addiu $t0, $t0, 205
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R183+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 8
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R228+65
    li $a1, 8
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 8
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R179+0
    li $a1, 100
    la $a2, R228+0
    li $a3, 73
    jal _amove
    la $a0, F2
    li $a1, 100
    jal _fwrite
    move $a0, $v0
    li $a1, 0
    la $a2, FN2
    jal _fstat
    li $t0, 1
    beq $v0, 10, _L236
    li $t0, 0
    blt $v0, 20, _L237
    bge $v0, 30, _L237
    li $t0, 1
_L236:
_L237:
    sw $t0, W36
    la $a0, R179+0
    li $a1, 100
    la $a2, R195+0
    li $a3, 80
    jal _amove
    la $a0, F2
    li $a1, 100
    jal _fwrite
    move $a0, $v0
    li $a1, 0
    la $a2, FN2
    jal _fstat
    li $t0, 1
    beq $v0, 10, _L238
    li $t0, 0
    blt $v0, 20, _L239
    bge $v0, 30, _L239
    li $t0, 1
_L238:
_L239:
    sw $t0, W37
    sw $zero, _RT_DIVZ
    sw $zero, W38
    la $a0, R183+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K1
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    add.d $f0, $f12, $f14
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R183+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    sw $zero, _RT_DIVZ
    sw $zero, W39
    la $a0, R181+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K5
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    add.d $f0, $f12, $f14
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R181+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
P77:    # 0005-END
_PE77:
    li $a0, 77
    jal _pend
_PE69:
    li $a0, 69
    jal _pend
P70:    # 0006-FECHA-ARQUIVO
    la $a0, F2
    jal _fclose
    sw $v0, W40
    lw $a0, W40
    li $a1, 0
    la $a2, FN2
    jal _fstat
P78:    # 0006-END
_PE78:
    li $a0, 78
    jal _pend
_PE70:
    li $a0, 70
    jal _pend
P71:    # 9999-FINALIZAR
    la $a0, LT65
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    lw $t0, W22
    sw $t0, _RT_PSP
    lw $ra, W21
    jr $ra
P79:    # 9999-END
_PE79:
    li $a0, 79
    jal _pend
_PE71:
    li $a0, 71
    jal _pend
    lw $t0, W22
    sw $t0, _RT_PSP
    lw $ra, W21
    jr $ra

# ===== subprogram SORT001A =====
PG6:
    sw $ra, W41
    lw $t0, _RT_PSP
    sw $t0, W42
    lw $t0, _RT_ARGS+0
    sw $t0, LP292
P80:    # 0000-PROCESSAR
    la $a0, LT66
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    la $a0, LT67
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    jal _accept
    addiu $sp, $sp, -8
    sw $v0, 4($sp)
    sw $v1, 0($sp)
    la $a0, R273+0
    li $a1, 1
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    la $a2, LT28
    li $a3, 1
    la $a0, R273+0
    li $a1, 1
    jal _acmp
    li $t0, 1
    bnez $v0, _L240
    li $t0, 0
_L240:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a2, LT30
    li $a3, 1
    la $a0, R273+0
    li $a1, 1
    jal _acmp
    li $t0, 1
    bnez $v0, _L241
    li $t0, 0
_L241:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t1, 0($sp)
    addiu $sp, $sp, 4
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    and $t0, $t0, $t1
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R273+0
    li $a1, 1
    la $a2, LT37
    li $a3, 1
    jal _acmpp
    li $t0, 1
    bnez $v0, _L242
    li $t0, 0
_L242:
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
    beqz $t0, _L243
    la $a0, LT68
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
    lw $t0, W43
    jr $t0
    j _L244
_L243:
    la $a2, LT28
    li $a3, 1
    la $a0, R273+0
    li $a1, 1
    jal _acmp
    li $t0, 1
    beqz $v0, _L245
    li $t0, 0
_L245:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L246
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 81
    la $t1, _L248
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P81
_L248:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 82
    la $t1, _L249
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P82
_L249:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 83
    la $t1, _L250
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P83
_L250:
    la $a0, LT69
    li $v0, 4
    syscall
    li $a0, 10
    li $v0, 11
    syscall
_L246:
_L244:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 84
    la $t1, _L251
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P84
_L251:
P85:    # 0000-END
_PE85:
    li $a0, 85
    jal _pend
_PE80:
    li $a0, 80
    jal _pend
P81:    # 0001-CARREGAR-TAB-INT
    lw $t0, LP292
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R269+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    l.d $f0, K1
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R270+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
_L252:
    la $a0, R270+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R269+0
    li $a1, 2
    jal _nload
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    li $t0, 1
    bgtz $v0, _L254
    li $t0, 0
_L254:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    bnez $t0, _L253
    lw $t0, LP292
    addiu $t0, $t0, 2
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R270+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $t0, R274+0
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R270+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    lw $t0, LP292
    addiu $t0, $t0, 4
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R270+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 30
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    la $t0, R274+2
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R270+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 30
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    lw $t0, LP292
    addiu $t0, $t0, 34
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R270+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $t0, R274+32
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R270+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    lw $t0, LP292
    addiu $t0, $t0, 36
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R270+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 8
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $t0, R274+34
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R270+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 8
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 8
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    lw $t0, LP292
    addiu $t0, $t0, 44
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R270+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    la $t0, R274+42
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R270+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    lw $t0, LP292
    addiu $t0, $t0, 64
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R270+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 50
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    la $t0, R274+62
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R270+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 50
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    lw $t0, LP292
    addiu $t0, $t0, 114
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R270+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 9
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $t0, R274+112
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R270+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 9
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 9
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    lw $t0, LP292
    addiu $t0, $t0, 123
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R270+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 50
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    la $t0, R274+121
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R270+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 50
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    lw $t0, LP292
    addiu $t0, $t0, 173
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R270+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 30
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    la $t0, R274+171
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R270+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 30
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    lw $t0, LP292
    addiu $t0, $t0, 203
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R270+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    la $t0, R274+201
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R270+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    lw $t0, LP292
    addiu $t0, $t0, 205
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R270+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 8
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $t0, R274+203
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R270+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 8
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 8
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R270+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K1
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    add.d $f0, $f12, $f14
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R270+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    j _L252
_L253:
P86:    # 0001-END
_PE86:
    li $a0, 86
    jal _pend
_PE81:
    li $a0, 81
    jal _pend
P82:    # 0002-CLASSIFICAR-REG
    l.d $f0, K1
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R270+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
_L255:
    la $a0, R270+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R269+0
    li $a1, 2
    jal _nload
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    li $t0, 1
    bgez $v0, _L257
    li $t0, 0
_L257:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    bnez $t0, _L256
    l.d $f0, K1
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R271+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
_L258:
    la $a0, R271+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R269+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R270+0
    li $a1, 2
    jal _nload
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    sub.d $f0, $f12, $f14
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    li $t0, 1
    bgtz $v0, _L260
    li $t0, 0
_L260:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    bnez $t0, _L259
    la $t0, R274+2
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R271+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 30
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    la $t0, R274+2
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R271+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K1
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    add.d $f0, $f12, $f14
    mov.d $f12, $f0
    jal _dtrunc
    cvt.w.d $f0, $f0
    mfc1 $v0, $f0
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 30
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _acmp
    li $t0, 1
    bgtz $v0, _L261
    li $t0, 0
_L261:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    beqz $t0, _L262
    la $t0, R274+0
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R271+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 211
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    la $a0, R272+0
    li $a1, 220
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    la $t0, R274+0
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R271+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K1
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    add.d $f0, $f12, $f14
    mov.d $f12, $f0
    jal _dtrunc
    cvt.w.d $f0, $f0
    mfc1 $v0, $f0
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 211
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    la $t0, R274+0
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R271+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 211
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    la $t0, R274+0
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R271+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K1
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    add.d $f0, $f12, $f14
    mov.d $f12, $f0
    jal _dtrunc
    cvt.w.d $f0, $f0
    mfc1 $v0, $f0
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 211
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, R272+0
    li $a3, 220
    jal _amove
_L262:
    la $a0, R271+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K1
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    add.d $f0, $f12, $f14
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R271+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    j _L258
_L259:
    la $a0, R270+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K1
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    add.d $f0, $f12, $f14
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R270+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    j _L255
_L256:
P87:    # 0002-END
_PE87:
    li $a0, 87
    jal _pend
_PE82:
    li $a0, 82
    jal _pend
P83:    # 0003-DESCARREGAR-TAB-INT
    l.d $f0, K1
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R270+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
_L264:
    la $a0, R270+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R269+0
    li $a1, 2
    jal _nload
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    li $t0, 1
    bgtz $v0, _L266
    li $t0, 0
_L266:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, 0($sp)
    addiu $sp, $sp, 4
    bnez $t0, _L265
    la $t0, R274+0
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R270+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    lw $t0, LP292
    addiu $t0, $t0, 2
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R270+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $t0, R274+2
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R270+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 30
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $t0, LP292
    addiu $t0, $t0, 4
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R270+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 30
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    la $t0, R274+32
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R270+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    lw $t0, LP292
    addiu $t0, $t0, 34
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R270+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $t0, R274+34
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R270+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 8
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    lw $t0, LP292
    addiu $t0, $t0, 36
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R270+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 8
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 8
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $t0, R274+42
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R270+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $t0, LP292
    addiu $t0, $t0, 44
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R270+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    la $t0, R274+62
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R270+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 50
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $t0, LP292
    addiu $t0, $t0, 64
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R270+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 50
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    la $t0, R274+112
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R270+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 9
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    lw $t0, LP292
    addiu $t0, $t0, 114
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R270+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 9
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 9
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $t0, R274+121
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R270+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 50
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $t0, LP292
    addiu $t0, $t0, 123
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R270+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 50
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    la $t0, R274+171
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R270+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 30
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $t0, LP292
    addiu $t0, $t0, 173
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R270+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 30
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    la $t0, R274+201
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R270+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $t0, LP292
    addiu $t0, $t0, 203
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R270+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
    la $t0, R274+203
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R270+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 8
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    lw $t0, LP292
    addiu $t0, $t0, 205
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    la $a0, R270+0
    li $a1, 2
    jal _nloadi
    addiu $v0, $v0, -1
    li $t1, 211
    mul $v0, $v0, $t1
    lw $t0, 0($sp)
    addu $t0, $t0, $v0
    sw $t0, 0($sp)
    li $t1, 8
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 8
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    la $a0, R270+0
    li $a1, 2
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K1
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    add.d $f0, $f12, $f14
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    la $a0, R270+0
    li $a1, 2
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a1, 2
    li $a2, 0
    li $a3, 1
    jal _nmove
    sw $zero, _RT_DIVZ
    j _L264
_L265:
P88:    # 0003-END
_PE88:
    li $a0, 88
    jal _pend
_PE83:
    li $a0, 83
    jal _pend
P84:    # 9999-FINALIZAR
    lw $t0, W42
    sw $t0, _RT_PSP
    lw $ra, W41
    jr $ra
P89:    # 9999-END
_PE89:
    li $a0, 89
    jal _pend
_PE84:
    li $a0, 84
    jal _pend
    lw $t0, W42
    sw $t0, _RT_PSP
    lw $ra, W41
    jr $ra

# ===== subprogram PROGTIME =====
PG7:
    sw $ra, W44
    lw $t0, _RT_PSP
    sw $t0, W45
    lw $t0, _RT_ARGS+0
    sw $t0, LP308
P90:    # 0000-PROCESSAR
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 91
    la $t1, _L267
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P91
_L267:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 92
    la $t1, _L268
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P92
_L268:
    lw $t2, _RT_PSP
    la $t0, _RT_PSP
    bgeu $t2, $t0, _pstkovf
    li $t0, 93
    la $t1, _L269
    sw $t0, 0($t2)
    sw $t1, 4($t2)
    addiu $t2, $t2, 8
    sw $t2, _RT_PSP
    j P93
_L269:
P94:    # 0000-END
_PE94:
    li $a0, 94
    jal _pend
_PE90:
    li $a0, 90
    jal _pend
P91:    # 0001-OBTER-TIME
    li $a0, 3
    jal _dtfmt
    addiu $sp, $sp, -8
    sw $v0, 4($sp)
    sw $v1, 0($sp)
    lw $t0, LP308
    addiu $t0, $t0, 53
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 8
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    addiu $sp, $sp, 8
    jal _amove
P95:    # 0001-END
_PE95:
    li $a0, 95
    jal _pend
_PE91:
    li $a0, 91
    jal _pend
P92:    # 0002-OBTER-PERIODO
    lw $t0, LP308
    addiu $t0, $t0, 53
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K6
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    li $t0, 1
    bgez $v0, _L270
    li $t0, 0
_L270:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, LP308
    addiu $t0, $t0, 53
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K12
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    li $t0, 1
    blez $v0, _L271
    li $t0, 0
_L271:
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
    beqz $t0, _L272
    lw $t0, LP308
    addiu $t0, $t0, 61
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT70
    li $a3, 9
    jal _amove
    j _L273
_L272:
    lw $t0, LP308
    addiu $t0, $t0, 53
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K19
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    li $t0, 1
    bgez $v0, _L274
    li $t0, 0
_L274:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, LP308
    addiu $t0, $t0, 53
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K15
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    li $t0, 1
    blez $v0, _L275
    li $t0, 0
_L275:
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
    beqz $t0, _L276
    lw $t0, LP308
    addiu $t0, $t0, 61
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT71
    li $a3, 11
    jal _amove
    j _L277
_L276:
    lw $t0, LP308
    addiu $t0, $t0, 53
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    jal _nload
    addiu $sp, $sp, -8
    swc1 $f0, 0($sp)
    swc1 $f1, 4($sp)
    l.d $f0, K20
    mov.d $f14, $f0
    lwc1 $f12, 0($sp)
    lwc1 $f13, 4($sp)
    addiu $sp, $sp, 8
    li $a0, 0
    jal _dcmp
    li $t0, 1
    bgez $v0, _L278
    li $t0, 0
_L278:
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    lw $t0, LP308
    addiu $t0, $t0, 53
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 2
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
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
    blez $v0, _L279
    li $t0, 0
_L279:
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
    beqz $t0, _L280
    lw $t0, LP308
    addiu $t0, $t0, 61
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT72
    li $a3, 11
    jal _amove
    j _L281
_L280:
    lw $t0, LP308
    addiu $t0, $t0, 61
    addiu $sp, $sp, -4
    sw $t0, 0($sp)
    li $t1, 20
    addiu $sp, $sp, -4
    sw $t1, 0($sp)
    lw $a1, 0($sp)
    lw $a0, 4($sp)
    addiu $sp, $sp, 8
    la $a2, LT73
    li $a3, 11
    jal _amove
_L281:
_L277:
_L273:
P96:    # 0002-END
_PE96:
    li $a0, 96
    jal _pend
_PE92:
    li $a0, 92
    jal _pend
P93:    # 9999-FINALIZAR
    lw $t0, W45
    sw $t0, _RT_PSP
    lw $ra, W44
    jr $ra
P97:    # 9999-END
_PE97:
    li $a0, 97
    jal _pend
_PE93:
    li $a0, 93
    jal _pend
    lw $t0, W45
    sw $t0, _RT_PSP
    lw $ra, W44
    jr $ra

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
_dfloor:
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _dtrunc
    c.le.d $f0, $f12
    bc1t _dfloor_ret
    l.d $f2, _RT_ONE
    sub.d $f0, $f0, $f2
_dfloor_ret:
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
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
_nloadi:
    addiu $sp, $sp, -4
    sw $ra, 0($sp)
    jal _nload
    cvt.w.d $f0, $f0
    mfc1 $v0, $f0
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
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
_amoven:
    addiu $sp, $sp, -12
    sw $ra, 0($sp)
    sw $a0, 4($sp)
    sw $a1, 8($sp)
    jal _amove
    lw $a0, 4($sp)
    lw $a1, 8($sp)
    ble $a3, $a1, _amoven_last
    move $a3, $a1
_amoven_last:
    blez $a3, _amoven_ret
    addu $t0, $a0, $a3
    lbu $t1, -1($t0)
    blt $t1, 112, _amoven_ret
    bgt $t1, 121, _amoven_ret
    addiu $t1, $t1, -64
    sb $t1, -1($t0)
_amoven_ret:
    lw $ra, 0($sp)
    addiu $sp, $sp, 12
    jr $ra
_afill:
    blez $a1, _afill_end
    sb $a2, 0($a0)
    addiu $a0, $a0, 1
    addiu $a1, $a1, -1
    j _afill
_afill_end:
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
_acmpp:
    li $t0, 0
    li $t4, 0
_acmpp_loop:
    bge $t0, $a1, _acmpp_eq
    blt $t4, $a3, _acmpp_get
    li $t4, 0
_acmpp_get:
    addu $t3, $a0, $t0
    lbu $t1, 0($t3)
    addu $t3, $a2, $t4
    lbu $t2, 0($t3)
    addiu $t0, $t0, 1
    addiu $t4, $t4, 1
    beq $t1, $t2, _acmpp_loop
    li $v0, -1
    bltu $t1, $t2, _acmpp_ret
    li $v0, 1
    jr $ra
_acmpp_eq:
    li $v0, 0
_acmpp_ret:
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
_curdate:
    addiu $sp, $sp, -8
    sw $ra, 0($sp)
    lw $t0, _RT_FIXDT
    beqz $t0, _cd_clock
    la $t0, _RT_FIXDT
    la $t1, _RT_DT
    li $t2, 0
_cd_copy:
    bge $t2, 36, _cd_ret
    addu $t3, $t0, $t2
    lw $t4, 0($t3)
    addu $t3, $t1, $t2
    sw $t4, 0($t3)
    addiu $t2, $t2, 4
    j _cd_copy
_cd_clock:
    li $v0, 30
    syscall
    mtc1 $a1, $f2
    cvt.d.w $f2, $f2
    l.d $f4, _RT_TWO32
    mul.d $f2, $f2, $f4
    srl $t0, $a0, 1
    mtc1 $t0, $f6
    cvt.d.w $f6, $f6
    add.d $f6, $f6, $f6
    andi $t0, $a0, 1
    mtc1 $t0, $f8
    cvt.d.w $f8, $f8
    add.d $f6, $f6, $f8
    add.d $f2, $f2, $f6
    lw $t0, _RT_TZOFF
    mtc1 $t0, $f4
    cvt.d.w $f4, $f4
    l.d $f6, _RT_THOUSAND
    mul.d $f4, $f4, $f6
    add.d $f20, $f2, $f4
    div.d $f12, $f20, $f6
    jal _dfloor
    mov.d $f22, $f0
    l.d $f6, _RT_THOUSAND
    mul.d $f4, $f0, $f6
    sub.d $f4, $f20, $f4
    cvt.w.d $f4, $f4
    mfc1 $t0, $f4
    li $t1, 10
    div $t0, $t1
    mflo $t0
    sw $t0, _RT_DT+24
    l.d $f12, _RT_DAY
    div.d $f12, $f22, $f12
    jal _dfloor
    cvt.w.d $f2, $f0
    mfc1 $t0, $f2
    l.d $f4, _RT_DAY
    mul.d $f4, $f0, $f4
    sub.d $f4, $f22, $f4
    cvt.w.d $f4, $f4
    mfc1 $t1, $f4
    la $t9, _RT_DT
    li $t2, 3600
    div $t1, $t2
    mflo $t3
    sw $t3, 12($t9)
    mfhi $t1
    li $t2, 60
    div $t1, $t2
    mflo $t3
    sw $t3, 16($t9)
    mfhi $t3
    sw $t3, 20($t9)
    addiu $t2, $t0, 3
    li $t3, 7
    div $t2, $t3
    mfhi $t2
    addiu $t2, $t2, 1
    sw $t2, 28($t9)
    li $t2, 719468
    addu $t2, $t0, $t2
    li $t3, 146097
    div $t2, $t3
    mflo $t4
    mfhi $t5
    li $t3, 1460
    div $t5, $t3
    mflo $t6
    subu $t6, $t5, $t6
    li $t3, 36524
    div $t5, $t3
    mflo $t7
    addu $t6, $t6, $t7
    li $t3, 146096
    div $t5, $t3
    mflo $t7
    subu $t6, $t6, $t7
    li $t3, 365
    div $t6, $t3
    mflo $t6
    li $t3, 400
    mul $t7, $t4, $t3
    addu $t7, $t7, $t6
    li $t3, 365
    mul $t8, $t6, $t3
    srl $t3, $t6, 2
    addu $t8, $t8, $t3
    li $t3, 100
    div $t6, $t3
    mflo $t3
    subu $t8, $t8, $t3
    subu $t8, $t5, $t8
    li $t3, 5
    mul $t4, $t8, $t3
    addiu $t4, $t4, 2
    li $t3, 153
    div $t4, $t3
    mflo $t4
    li $t3, 153
    mul $t5, $t4, $t3
    addiu $t5, $t5, 2
    li $t3, 5
    div $t5, $t3
    mflo $t5
    subu $t5, $t8, $t5
    addiu $t5, $t5, 1
    sw $t5, 8($t9)
    addiu $t6, $t4, 3
    blt $t4, 10, _cd_month
    addiu $t6, $t4, -9
_cd_month:
    sw $t6, 4($t9)
    bgt $t6, 2, _cd_year
    addiu $t7, $t7, 1
_cd_year:
    sw $t7, 0($t9)
    addiu $t2, $t7, -1
    li $t3, 400
    div $t2, $t3
    mflo $t4
    mfhi $t5
    li $t3, 365
    mul $t6, $t5, $t3
    srl $t3, $t5, 2
    addu $t6, $t6, $t3
    li $t3, 100
    div $t5, $t3
    mflo $t3
    subu $t6, $t6, $t3
    addiu $t6, $t6, 306
    li $t3, 146097
    mul $t4, $t4, $t3
    addu $t6, $t6, $t4
    li $t3, 719468
    subu $t6, $t6, $t3
    subu $t6, $t0, $t6
    addiu $t6, $t6, 1
    sw $t6, 32($t9)
_cd_ret:
    lw $ra, 0($sp)
    addiu $sp, $sp, 8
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
_fopen:
    move $t9, $a0
    lw $t0, 4($t9)
    li $v0, 41
    bnez $t0, _fo_ret
    sw $zero, 8($t9)
    sw $zero, 12($t9)
    li $t1, 0
    beq $a1, 1, _fo_flags
    beq $a1, 3, _fo_flags
    li $t1, 1
    beq $a1, 2, _fo_flags
    li $t1, 9
_fo_flags:
    move $t2, $a1
    bne $t2, 4, _fo_open
    lw $a0, 24($t9)
    li $a1, 0
    li $a2, 0
    li $v0, 13
    syscall
    bltz $v0, _fo_fail
    move $a0, $v0
    li $v0, 16
    syscall
    move $a1, $t2
_fo_open:
    lw $a0, 24($t9)
    sw $a1, 4($t9)
    move $a1, $t1
    li $a2, 0
    li $v0, 13
    syscall
    sw $v0, 0($t9)
    bgez $v0, _fo_ok
    sw $zero, 4($t9)
    li $v0, 37
    beq $t2, 2, _fo_ret
_fo_fail:
    li $v0, 35
    jr $ra
_fo_ok:
    li $v0, 0
_fo_ret:
    jr $ra
_fclose:
    lw $t0, 4($a0)
    li $v0, 42
    beqz $t0, _fc_ret
    sw $zero, 4($a0)
    move $t9, $a0
    lw $a0, 0($t9)
    li $v0, 16
    syscall
    li $t0, -1
    sw $t0, 0($t9)
    li $v0, 0
_fc_ret:
    jr $ra
_fgetc:
    lw $t0, 8($a0)
    lw $t1, 12($a0)
    blt $t0, $t1, _fg_have
    move $t9, $a0
    lw $a0, 0($t9)
    lw $a1, 20($t9)
    li $a2, 512
    li $v0, 14
    syscall
    move $a0, $t9
    sw $zero, 8($a0)
    bgtz $v0, _fg_fill
    sw $zero, 12($a0)
    li $v0, -1
    jr $ra
_fg_fill:
    sw $v0, 12($a0)
    li $t0, 0
_fg_have:
    lw $t1, 20($a0)
    addu $t1, $t1, $t0
    lbu $v0, 0($t1)
    addiu $t0, $t0, 1
    sw $t0, 8($a0)
    jr $ra
_fread:
    addiu $sp, $sp, -16
    sw $ra, 0($sp)
    sw $a0, 4($sp)
    lw $t0, 4($a0)
    li $v0, 47
    beq $t0, 1, _fr_go
    bne $t0, 3, _fr_ret
_fr_go:
    sw $zero, 8($sp)
    sw $zero, 12($sp)
_fr_loop:
    lw $a0, 4($sp)
    jal _fgetc
    bltz $v0, _fr_eof
    lw $t0, 12($sp)
    addiu $t0, $t0, 1
    sw $t0, 12($sp)
    lw $a0, 4($sp)
    lw $t1, 16($a0)
    bnez $t1, _fr_store
    beq $v0, 10, _fr_line
    beq $v0, 13, _fr_loop
_fr_store:
    lw $t0, 8($sp)
    lw $t2, 32($a0)
    bge $t0, $t2, _fr_skip
    lw $t3, 28($a0)
    addu $t3, $t3, $t0
    sb $v0, 0($t3)
    addiu $t0, $t0, 1
    sw $t0, 8($sp)
    bnez $t1, _fr_full
    j _fr_loop
_fr_skip:
    j _fr_loop
_fr_full:
    lw $t2, 32($a0)
    blt $t0, $t2, _fr_loop
    j _fr_line
_fr_eof:
    lw $t0, 12($sp)
    li $v0, 10
    beqz $t0, _fr_ret
_fr_line:
    lw $a0, 4($sp)
    lw $t0, 8($sp)
    lw $t2, 32($a0)
    lw $t3, 28($a0)
    li $t4, 32
_fr_pad:
    bge $t0, $t2, _fr_ok
    addu $t5, $t3, $t0
    sb $t4, 0($t5)
    addiu $t0, $t0, 1
    j _fr_pad
_fr_ok:
    li $v0, 0
_fr_ret:
    lw $ra, 0($sp)
    addiu $sp, $sp, 16
    jr $ra
_fwrite:
    lw $t0, 4($a0)
    li $v0, 48
    beq $t0, 2, _fw_go
    beq $t0, 4, _fw_go
    bne $t0, 3, _fw_ret
_fw_go:
    move $t9, $a0
    lw $t1, 16($t9)
    lw $t2, 28($t9)
    bnez $t1, _fw_write
_fw_trim:
    blez $a1, _fw_write
    addu $t3, $t2, $a1
    lbu $t4, -1($t3)
    bne $t4, 32, _fw_write
    addiu $a1, $a1, -1
    j _fw_trim
_fw_write:
    move $a2, $a1
    move $a1, $t2
    lw $a0, 0($t9)
    li $v0, 15
    syscall
    lw $t1, 16($t9)
    bnez $t1, _fw_ok
    lw $a0, 0($t9)
    la $a1, _NL
    li $a2, 1
    li $v0, 15
    syscall
_fw_ok:
    li $v0, 0
_fw_ret:
    jr $ra
_ferror:
    move $t0, $a0
    move $t1, $a1
    la $a0, _RT_ERRMSG1
    li $v0, 4
    syscall
    move $a0, $t0
    li $v0, 1
    syscall
    la $a0, _RT_ERRMSG2
    li $v0, 4
    syscall
    move $a0, $t1
    li $v0, 4
    syscall
    la $a0, _NL
    li $v0, 4
    syscall
    li $a0, 1
    li $v0, 17
    syscall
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
_fn_reverse:
    addu $t1, $a0, $a1
    addiu $t1, $t1, -1
_fn_reverse_loop:
    bge $a0, $t1, _fn_reverse_end
    lbu $t2, 0($a0)
    lbu $t3, 0($t1)
    sb $t3, 0($a0)
    sb $t2, 0($t1)
    addiu $a0, $a0, 1
    addiu $t1, $t1, -1
    j _fn_reverse_loop
_fn_reverse_end:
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
_fstat:
    move $v0, $a0
    beqz $a1, _fst_nostat
    li $t0, 10
    div $a0, $t0
    mflo $t1
    mfhi $t2
    addiu $t1, $t1, 48
    addiu $t2, $t2, 48
    sb $t1, 0($a1)
    sb $t2, 1($a1)
    jr $ra
_fst_nostat:
    blt $a0, 30, _fst_ret
    move $a1, $a2
    j _ferror
_fst_ret:
    jr $ra
_putdig:
    addu $t0, $a0, $a2
    move $t1, $a1
    li $t3, 10
_pd_loop:
    beq $t0, $a0, _pd_end
    addiu $t0, $t0, -1
    div $t1, $t3
    mfhi $t2
    mflo $t1
    addiu $t2, $t2, 48
    sb $t2, 0($t0)
    j _pd_loop
_pd_end:
    addu $a0, $a0, $a2
    jr $ra
_dtfmt:
    addiu $sp, $sp, -8
    sw $ra, 0($sp)
    sw $a0, 4($sp)
    jal _curdate
    lw $t9, 4($sp)
    la $a0, _RT_NUMBUF
    la $t8, _RT_DT
    beq $t9, 1, _dtf_yymmdd
    beq $t9, 2, _dtf_yyyymmdd
    beq $t9, 3, _dtf_time
    beq $t9, 4, _dtf_yyddd
    beq $t9, 5, _dtf_yyyyddd
    beq $t9, 6, _dtf_dow
    lw $a1, 0($t8)
    li $a2, 4
    jal _putdig
    li $t7, 4
_dtf_cd:
    addu $t6, $t8, $t7
    lw $a1, 0($t6)
    li $a2, 2
    jal _putdig
    addiu $t7, $t7, 4
    ble $t7, 24, _dtf_cd
    lw $t0, _RT_TZOFF
    li $t1, 43
    bgez $t0, _dtf_tzs
    li $t1, 45
    sub $t0, $zero, $t0
_dtf_tzs:
    sb $t1, 0($a0)
    addiu $a0, $a0, 1
    li $t1, 60
    div $t0, $t1
    mflo $t0
    div $t0, $t1
    mflo $a1
    mfhi $t7
    li $a2, 2
    jal _putdig
    move $a1, $t7
    li $a2, 2
    jal _putdig
    li $v1, 21
    j _dtf_ret
_dtf_yymmdd:
    lw $a1, 0($t8)
    li $t0, 100
    div $a1, $t0
    mfhi $a1
    li $a2, 2
    jal _putdig
    lw $a1, 4($t8)
    li $a2, 2
    jal _putdig
    lw $a1, 8($t8)
    li $a2, 2
    jal _putdig
    li $v1, 6
    j _dtf_ret
_dtf_yyyymmdd:
    lw $a1, 0($t8)
    li $a2, 4
    jal _putdig
    lw $a1, 4($t8)
    li $a2, 2
    jal _putdig
    lw $a1, 8($t8)
    li $a2, 2
    jal _putdig
    li $v1, 8
    j _dtf_ret
_dtf_time:
    lw $a1, 12($t8)
    li $a2, 2
    jal _putdig
    lw $a1, 16($t8)
    li $a2, 2
    jal _putdig
    lw $a1, 20($t8)
    li $a2, 2
    jal _putdig
    lw $a1, 24($t8)
    li $a2, 2
    jal _putdig
    li $v1, 8
    j _dtf_ret
_dtf_yyddd:
    lw $a1, 0($t8)
    li $t0, 100
    div $a1, $t0
    mfhi $a1
    li $a2, 2
    jal _putdig
    lw $a1, 32($t8)
    li $a2, 3
    jal _putdig
    li $v1, 5
    j _dtf_ret
_dtf_yyyyddd:
    lw $a1, 0($t8)
    li $a2, 4
    jal _putdig
    lw $a1, 32($t8)
    li $a2, 3
    jal _putdig
    li $v1, 7
    j _dtf_ret
_dtf_dow:
    lw $a1, 28($t8)
    li $a2, 1
    jal _putdig
    li $v1, 1
_dtf_ret:
    la $v0, _RT_NUMBUF
    lw $ra, 0($sp)
    addiu $sp, $sp, 8
    jr $ra
