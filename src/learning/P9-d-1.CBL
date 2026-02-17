       IDENTIFICATION DIVISION.
       PROGRAM-ID.    P9-D-1.
      *-----------------------------------------------------------------
      *    Erläuterung : Lösung Korrekturaufgabe 4 Lehrbrief CBL09
      *    AUFRUFBEISPIEL
      *----------------------------------------------------------------
       ENVIRONMENT DIVISION.
       DATA DIVISION.
      *----------------------------------------------------
       WORKING-STORAGE SECTION.
       COPY UP2KONST.
      *----------------------------------------------------
       PROCEDURE DIVISION.
       PROGRAMM SECTION.
      *****************************************************
      * Aufrufbeispiel mit: "Datei D01 öffnen mit beispielhaftem
      * Rückgabewert".
      *
      *****************************************************
       PRO.
           MOVE UP-OEFFNEN TO STEUERUNG.
           MOVE D01 TO DATEI-CODE.

           CALL "UP02" USING PARAMETER-BLOCK.
           CANCEL "UP02".

           IF UP-OK THEN PERFORM OK-MSG.
           IF UP-EOF THEN PERFORM EOF-MSG.
           IF UP-PARM-FEHL THEN PERFORM FEHL-MSG.

       PRO-ENDE.
           EXIT.
       STOP RUN.
      *
       OK-MSG.
           DISPLAY "ALLES O.K.".
       OK-MSG-ENDE.
       EXIT.
      *
       EOF-MSG.
           DISPLAY "Kein Datensatz gelesen (EOF)".
       EOF-MSG-ENDE.
       EXIT.
      *
       FEHL-MSG.
           DISPLAY "PARAMETERFEHLER".
       FEHL-MSG-ENDE.
       EXIT.
      *----------------------------------------------------

