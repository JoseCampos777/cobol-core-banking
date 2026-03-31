>>SOURCE FORMAT FREE
       IDENTIFICATION DIVISION.
       PROGRAM-ID. BATCH-INTERESES.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT CUENTAS-FILE ASSIGN TO "cuentas.dat"
           ORGANIZATION IS LINE SEQUENTIAL.

       DATA DIVISION.
       FILE SECTION.
       FD  CUENTAS-FILE.
       01  REG-CUENTA.
           05  CTA-ID            PIC 9(10).
           05  CTA-NOMBRE        PIC X(30).
           05  CTA-TIPO          PIC 9(01).
           05  CTA-SALDO         PIC 9(08)V99.

       WORKING-STORAGE SECTION.
       01  WS-FIN-ARCHIVO        PIC X(01) VALUE 'N'.
       
       01  WS-VARIABLES-CALCULO.
           05 WS-INTERES-DIARIO  PIC 9(07)V9999  USAGE COMP-3.
           05 WS-TASA-DIARIA     PIC V99999      VALUE .00005.
           05 WS-NUEVO-SALDO     PIC 9(08)V99    USAGE COMP-3.
           05 WS-TOTAL-PAGADO    PIC 9(12)V99    VALUE 0 USAGE COMP-3.
       
       *> La pieza que falta para que el TOTAL se vea como de los 80s
       01  WS-TOTAL-EDITADO      PIC $ZZZ,ZZZ,ZZ9.99.

       01  WS-FORMATO-SALIDA.
           05 DET-ID             PIC 9(10).
           05 FILLER             PIC X(03) VALUE SPACES.
           05 DET-NOMBRE         PIC X(30).
           05 FILLER             PIC X(03) VALUE SPACES.
           05 DET-SALDO-ANT      PIC $ZZZ,ZZ9.99.
           05 FILLER             PIC X(03) VALUE SPACES.
           05 DET-INTERES        PIC $ZZ,ZZ9.99.
           05 FILLER             PIC X(03) VALUE SPACES.
           05 DET-SALDO-NUE      PIC $ZZZ,ZZ9.99.

       PROCEDURE DIVISION.
       000-MAIN.
           OPEN INPUT CUENTAS-FILE
           DISPLAY "=====   REPORTE DE CAPITALIZACION DIARIA - BANCO CENTRAL   ====="
           DISPLAY " "
           DISPLAY "ID            NOMBRE                               ANTERIOR      INTERES        NUEVO"
           DISPLAY "------------------------------------------------------------------------------------"
           
           PERFORM 100-PROCESAR-CUENTA UNTIL WS-FIN-ARCHIVO = 'S'
           
           CLOSE CUENTAS-FILE
           DISPLAY "------------------------------------------------------------------------------------"
		   DISPLAY " "
           *> Pasamos el acumulador a la máscara de edición
           MOVE WS-TOTAL-PAGADO TO WS-TOTAL-EDITADO
           DISPLAY "TOTAL INTERESES PAGADOS POR EL BANCO CENTRAL:          " WS-TOTAL-EDITADO
           STOP RUN.

       100-PROCESAR-CUENTA.
           READ CUENTAS-FILE
               AT END
                   MOVE 'S' TO WS-FIN-ARCHIVO
               NOT AT END
                   PERFORM 200-CALCULAR-DINERO
           END-READ.

       200-CALCULAR-DINERO.
           COMPUTE WS-INTERES-DIARIO = CTA-SALDO * WS-TASA-DIARIA
           ADD CTA-SALDO, WS-INTERES-DIARIO GIVING WS-NUEVO-SALDO
           ADD WS-INTERES-DIARIO TO WS-TOTAL-PAGADO

           MOVE CTA-ID     TO DET-ID
           MOVE CTA-NOMBRE TO DET-NOMBRE
           MOVE CTA-SALDO  TO DET-SALDO-ANT
           MOVE WS-INTERES-DIARIO TO DET-INTERES
           MOVE WS-NUEVO-SALDO    TO DET-SALDO-NUE
           
           DISPLAY WS-FORMATO-SALIDA.
		   