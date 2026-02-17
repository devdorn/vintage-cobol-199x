       IDENTIFICATION DIVISION.
       PROGRAM-ID.    P8-4-7.
      *-----------------------------------------------------------------
      *    Erläuterung : Lösung Korrekturaufgabe 9 Lehrbrief CBL08
      *    UNTERPROGRAMM
      *----------------------------------------------------------------
       ENVIRONMENT DIVISION.
       DATA DIVISION.
      *----------------------------------------------------
       WORKING-STORAGE SECTION.
       01  MWSTPROZ              PIC 99 VALUE 14.
      *
       LINKAGE SECTION.
       01 RECHNUNGSBETRAG.
          05  NETTODM            PIC 9(6)V99.
          05  BRUTTODM           PIC 9(6)V99.
          05  MWSTDM             PIC 9(6)V99.
      *----------------------------------------------------
       PROCEDURE DIVISION USING RECHNUNGSBETRAG.
       PROGRAMM SECTION.
       PRO.
           PERFORM RECHNE.
       PRO-ENDE.
           EXIT.
      *----------------------------------------------------
       RECHNE SECTION.
       RECH.
           COMPUTE MWSTDM = NETTODM*MWSTPROZ/100.
           COMPUTE BRUTTODM=NETTODM+MWSTDM.
       RECH-ENDE.
       EXIT PROGRAM.
      *----------------------------------------------------

