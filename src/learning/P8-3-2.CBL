       IDENTIFICATION DIVISION.
       PROGRAM-ID. P8-3-2.
       ENVIRONMENT DIVISION.
      *---------------------------------------------------
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01  ZAEHLER PIC 99 VALUE ZERO.
      *Definition des Feldes für das Rechenergebnis
       01  TEXTZEILE PIC X(80).
      *---------------------------------------------------
       PROCEDURE DIVISION.
       INSPECT-DEMO SECTION.
       INS.
       DISPLAY SPACE UPON CRT.
       ACCEPT TEXTZEILE AT 0101.
      *Eingabe des Textes wie in der Textzeile beschrieben
       INSPECT TEXTZEILE TALLYING ZAEHLER FOR ALL "COBOL".
       DISPLAY ZAEHLER AT 0201.
      *Auf dem Bildschirm erscheint die Anzahl der gezählten
      *COBOL, nämlich 3
       INS-ENDE.
           STOP RUN.
