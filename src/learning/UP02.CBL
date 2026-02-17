       IDENTIFICATION DIVISION.
       PROGRAM-ID.    UP02.
      *-----------------------------------------------------------------
      *    Erläuterung : Lösung Korrekturaufgabe 4 Lehrbrief CBL09
      *    UNTERPROGRAMM
      *----------------------------------------------------------------
       ENVIRONMENT DIVISION.
       DATA DIVISION.
      *----------------------------------------------------
       WORKING-STORAGE SECTION.
      * Übergabebereich
       LINKAGE SECTION.
          COPY UP2KONST.
      * Ende Übergabebereich
      *----------------------------------------------------
       PROCEDURE DIVISION USING PARAMETER-BLOCK.
       PRO.
            IF STEUERUNG = UP-INIT THEN
               PERFORM INIT.
            IF STEUERUNG = UP-OEFFNEN THEN
               PERFORM OEFFNEN.
            IF STEUERUNG = UP-LESEN THEN
               PERFORM LESEN.
            IF STEUERUNG = UP-SCHLIESS THEN
               PERFORM SCHLIESSEN.
        PRO-ENDE.
        EXIT.
        EXIT PROGRAM.
      *
      *****************************************************
      * Beispielhafte Rückgabewerte
      *****************************************************
        INIT.
           DISPLAY "INIT".
           MOVE 0 TO RETURNCODE.
        INIT-ENDE.
        EXIT.
      *
        OEFFNEN.
           DISPLAY "OEFFNEN".
           IF DATEI-CODE = D01 THEN
               DISPLAY "Datei D01"
           IF DATEI-CODE = D02 THEN
               DISPLAY "Datei D02"
           IF DATEI-CODE = D03 THEN
               DISPLAY "Datei D03".
           MOVE 9 TO RETURNCODE.
        OEFFNEN-ENDE.
        EXIT.
      *
        LESEN.
           DISPLAY "LESEN".
           MOVE 1 TO RETURNCODE.
        LESEN-ENDE.
        EXIT.
      *
        SCHLIESSEN.
           DISPLAY "SCHLIESSEN".
           MOVE 0 TO RETURNCODE.
        SCHLIESSEN-ENDE.
        EXIT.
