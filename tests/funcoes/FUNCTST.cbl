       IDENTIFICATION DIVISION.
       PROGRAM-ID. FUNCTST.
      *> Teste das funcoes intrinsecas e de LOW-VALUES/HIGH-VALUES.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01  WS-CHAR        PIC X VALUE "A".
       01  WS-NOME        PIC X(10).
       01  WS-TXT         PIC X(10).
       01  WS-N           PIC S9(9).
       01  WS-A           PIC S9(9) VALUE 17.
       01  WS-B           PIC S9(9) VALUE 5.
       01  WS-NEG         PIC S9(9) VALUE -17.
       01  WS-DATA        PIC 9(8) VALUE 20240301.
       01  WS-DATA2       PIC 9(8) VALUE 20240228.
       01  WS-I           PIC 9(2) VALUE 2.
       01  WS-TAB.
           05 WS-ITEM     PIC 9(3) OCCURS 3 TIMES.
       PROCEDURE DIVISION.
           MOVE "abc Def" TO WS-NOME
           MOVE 10 TO WS-ITEM(1)
           MOVE 20 TO WS-ITEM(2)
           MOVE 30 TO WS-ITEM(3)
           COMPUTE WS-N = FUNCTION ORD(WS-CHAR)
           DISPLAY "ORD A: " WS-N
           COMPUTE WS-N = FUNCTION MOD(WS-A, WS-B)
           DISPLAY "MOD 17 5: " WS-N
           COMPUTE WS-N = FUNCTION MOD(WS-NEG, WS-B)
           DISPLAY "MOD -17 5: " WS-N
           COMPUTE WS-N = FUNCTION REM(WS-NEG, WS-B)
           DISPLAY "REM -17 5: " WS-N
           COMPUTE WS-N = FUNCTION MOD(WS-A * 2 + 1, (WS-B - 1) * 2)
           DISPLAY "MOD 35 8: " WS-N
           COMPUTE WS-N = 1 + FUNCTION INTEGER(WS-A * (WS-B - 2))
           DISPLAY "1+INT(51): " WS-N
           COMPUTE WS-N = FUNCTION MAX(WS-A, WS-B, 42, WS-ITEM(WS-I))
           DISPLAY "MAX: " WS-N
           COMPUTE WS-N = FUNCTION MIN(WS-A, WS-B, WS-NEG)
           DISPLAY "MIN: " WS-N
           COMPUTE WS-N = FUNCTION ABS(WS-NEG)
           DISPLAY "ABS: " WS-N
           COMPUTE WS-N = FUNCTION LENGTH(WS-NOME)
           DISPLAY "LENGTH: " WS-N
           COMPUTE WS-N = FUNCTION INTEGER-OF-DATE(WS-DATA)
                        - FUNCTION INTEGER-OF-DATE(WS-DATA2)
           DISPLAY "DIAS: " WS-N
           COMPUTE WS-N = FUNCTION INTEGER-OF-DATE(16010101)
           DISPLAY "IOD 1601: " WS-N
           COMPUTE WS-N = FUNCTION INTEGER-OF-DATE(20000101)
           DISPLAY "IOD 2000: " WS-N
           COMPUTE WS-N = FUNCTION MOD(FUNCTION ORD(WS-CHAR), 10)
           DISPLAY "MOD(ORD): " WS-N
           IF FUNCTION MOD(WS-A, 2) = 1
               DISPLAY "IMPAR"
           END-IF
           MOVE FUNCTION UPPER-CASE(WS-NOME) TO WS-TXT
           DISPLAY "UPPER: [" WS-TXT "]"
           MOVE FUNCTION LOWER-CASE(WS-NOME) TO WS-TXT
           DISPLAY "LOWER: [" WS-TXT "]"
           MOVE FUNCTION REVERSE(WS-NOME) TO WS-TXT
           DISPLAY "REVERSE: [" WS-TXT "]"
           DISPLAY "UPPER(REVERSE): ["
                   FUNCTION UPPER-CASE(FUNCTION REVERSE(WS-NOME)) "]"
           MOVE "  oi  " TO WS-TXT
           DISPLAY "TRIM: [" FUNCTION TRIM(WS-TXT) "]"
           MOVE LOW-VALUES TO WS-TXT
           IF WS-TXT = LOW-VALUES
               DISPLAY "LOW-VALUES OK"
           END-IF
           STOP RUN.
