       IDENTIFICATION DIVISION.
       PROGRAM-ID. P12-D-T.
      *
       ENVIRONMENT DIVISION.
       CONFIGURATION SECTION.
      ******************************************************************
      *
      * TESTPROGRAMM ZUR UMSETZUNG DES STRUKTOGRAMMS CBL12 AUFGABE 2
      *
      ******************************************************************
      *
       SOURCE-COMPUTER. IBM-PC.
       OBJECT-COMPUTER. IBM-PC.
      *
       SPECIAL-NAMES.
           DECIMAL-POINT IS COMMA.
      *
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           COPY D04.
      *
       DATA DIVISION.
       FILE SECTION.
           COPY FD-D04.
           COPY S04.
      *
       WORKING-STORAGE SECTION.

       01  H-MENGE                 PIC 9(6).

       01  S04-ENDE                PIC X VALUE "N".
           88   EOF                      VALUE "J".

       01  ARTIKELNR               PIC X(6).
      *

       PROCEDURE DIVISION.

       BEGINN SECTION.
       BEG-ANFANG.

           OPEN    I-O            D04-ZUGANG.
           DISPLAY SPACE UPON CRT.

           DISPLAY "ARTIKEL-NR.  :" AT 0101.
           ACCEPT ARTIKELNR AT 0118.
           MOVE ARTIKELNR TO S04-ARTIKEL-KENN.
           MOVE ZERO TO H-MENGE.

           START D04-ZUGANG KEY IS = S04-ARTIKEL-KENN
                            INVALID KEY
                            DISPLAY "nicht gefunden" AT 0125
                            CLOSE D04-ZUGANG
                            STOP RUN.

           IF S04-REALER-ZUGANG = "N" THEN
                  COMPUTE H-MENGE = H-MENGE + S04-ZUGANG
           ELSE
           CONTINUE
           END-IF.

           PERFORM SEQ-LESEN UNTIL EOF.

           DISPLAY "MENGE        :" AT 0201.
           DISPLAY H-MENGE  AT 0216.

       BEG-ENDE.
       STOP RUN.

      *-----------------------------------------------------------------

       SEQ-LESEN.
           READ D04-ZUGANG NEXT
               AT END MOVE "J" TO S04-ENDE
               CLOSE D04-ZUGANG.

           IF S04-ENDE NOT ="J"
           IF S04-ARTIKEL-KENN = ARTIKELNR
               THEN
               IF S04-REALER-ZUGANG = "N" THEN
                      COMPUTE H-MENGE = H-MENGE + S04-ZUGANG
               ELSE
                   CONTINUE
               END-IF.
       SEQ-LESEN-ENDE.
       EXIT.
