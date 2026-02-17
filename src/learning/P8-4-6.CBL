       IDENTIFICATION DIVISION.
       PROGRAM-ID.    P8-4-6.
      *-----------------------------------------------------------------
      *    Erläuterung : Lösung Korrekturaufgabe 9 Lehrbrief CBL08
      *    HAUPTPROGRAMM
      *----------------------------------------------------------------
       ENVIRONMENT DIVISION.
       CONFIGURATION SECTION.
       SPECIAL-NAMES.
           DECIMAL-POINT IS COMMA.
       DATA DIVISION.
      *----------------------------------------------------
       WORKING-STORAGE SECTION.
       01 RECHNUNGSBETRAG.
          05  NETTODM            PIC 9(6)V99 VALUE ZERO.
          05  BRUTTODM           PIC 9(6)V99 VALUE ZERO.
          05  MWSTDM             PIC 9(6)V99 VALUE ZERO.
      *
       01 AUSGABE.
          05  FILLER             PIC X(11) VALUE "ERGEBNIS  :".
          05  FILLER             PIC X(69).
          05  FILLER             PIC X(21) VALUE ALL "_".
          05  FILLER             PIC X(59).
          05  FILLER             PIC X(80).
          05  FILLER             PIC X(11) VALUE "NETTO-DM  :".
          05  A-NETTODM          PIC ZZZ.ZZZ,99.
          05  FILLER             PIC X(59).
          05  FILLER             PIC X(11) VALUE "MWST-DM   :".
          05  A-MWSTDM           PIC ZZZ.ZZZ,99.
          05  FILLER             PIC X(59).
          05  FILLER             PIC X(11) VALUE "BRUTTO-DM :".
          05  A-BRUTTODM         PIC ZZZ.ZZZ,99.
          05  FILLER             PIC X(59).
          05  FILLER             PIC X(21) VALUE ALL "_".
      *----------------------------------------------------
       PROCEDURE DIVISION.
       PROGRAMM SECTION.
       PRO.
           DISPLAY SPACE UPON CRT.
           PERFORM EINGABE.
           PERFORM UPRO-AUFRUF.
           PERFORM ANZEIGE.
       PRO-ENDE.
           STOP RUN.
      *----------------------------------------------------
       EINGABE SECTION.
       EIN.
           ACCEPT NETTODM AT 0101.
       EIN-ENDE.
           EXIT.
      *----------------------------------------------------
       UPRO-AUFRUF SECTION.
       UPR.
           CALL "P8-4-7" USING RECHNUNGSBETRAG.
       UPR-ENDE.
           EXIT.
      *----------------------------------------------------
       ANZEIGE SECTION.
       ANZ.
           DISPLAY SPACE UPON CRT.
           MOVE NETTODM TO A-NETTODM.
           MOVE MWSTDM TO A-MWSTDM.
           MOVE BRUTTODM TO A-BRUTTODM.
           DISPLAY AUSGABE.
       ANZ-ENDE.
           EXIT.

