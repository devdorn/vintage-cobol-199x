       IDENTIFICATION DIVISION.
       PROGRAM-ID.    P8-4-1.
       ENVIRONMENT DIVISION.
       DATA DIVISION.
      *----------------------------------------------------
       WORKING-STORAGE SECTION.
       01 UEBERSCHRIFT.
          05  UEBERTEXT            PIC X(40) VALUE
          "                         Inventur vom: ".
          05  UEBERGABEDATUM       PIC 9(8).
      *----------------------------------------------------
       PROCEDURE DIVISION.
       PROGRAMM SECTION.
       PRO.
           DISPLAY SPACE UPON CRT.
           PERFORM UPRO-AUFRUF.
           DISPLAY UEBERSCHRIFT AT 0101.
       PRO-ENDE.
           STOP RUN.
      *----------------------------------------------------
       UPRO-AUFRUF SECTION.
       UPR.
           CALL "P8-4-5" USING UEBERGABEDATUM.
       UPR-Ende.
           EXIT.
