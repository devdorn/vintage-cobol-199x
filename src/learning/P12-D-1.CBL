       IDENTIFICATION DIVISION.
       PROGRAM-ID. P12-D-1.
      *-----------------------------------------------------------------
      *    Erläuterung : Lösung Korrekturaufgabe 1 Lehrbrief CBL12
      *    HAUPTPROGRAMM AUFRUFBEISPIEL
      *----------------------------------------------------------------
      *
       ENVIRONMENT DIVISION.
       SOURCE-COMPUTER. IBM-PC.
       OBJECT-COMPUTER. IBM-PC.

       WORKING-STORAGE SECTION.

       01  PRUEF-DATUM.
           05  PRUEF-JAHR      PIC 99.
           05  PRUEF-MONAT     PIC 99.
           05  PRUEF-TAG       PIC 99.
           05  PRUEF-RETURN    PIC X.
               88  PRUEF-OK    VALUE "J".

       01  D-DATUM.
           05  D-JAHR          PIC X(6)
               VALUE "Jahr :".
           05  D-MONAT         PIC X(7)
               VALUE "Monat :".
           05  D-TAG           PIC X(5)
               VALUE "Tag :".

      *-----------------------------------------------------------------

       PROCEDURE DIVISION.

       BEGINN SECTION.
       BEG-ANFANG.

           DISPLAY SPACE UPON CRT.
           INITIALIZE PRUEF-DATUM.

           DISPLAY D-TAG         AT 0101.
           ACCEPT  PRUEF-TAG     AT 0110.
           DISPLAY D-MONAT       AT 0201.
           ACCEPT  PRUEF-MONAT   AT 0210.
           DISPLAY D-JAHR        AT 0301.
           ACCEPT  PRUEF-JAHR    AT 0310.

           PERFORM UPRO-AUFRUF.

           IF PRUEF-OK
               THEN
                   DISPLAY "Datum richtig !" AT 1515
               ELSE
                   DISPLAY "Datum falsch !"  AT 1515
            END-IF.
            STOP RUN.

       BEG-ENDE.
      *-----------------------------------------------------------------

       UPRO-AUFRUF SECTION.
       UPRO.
           CALL "P12-D-11" USING PRUEF-DATUM.
           CANCEL "P12-D-11".
       UPRO-ENDE.


