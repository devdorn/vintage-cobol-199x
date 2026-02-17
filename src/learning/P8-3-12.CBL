       IDENTIFICATION DIVISION.
       PROGRAM-ID.    P8-3-12.
       ENVIRONMENT DIVISION.
       DATA DIVISION.
      *-----------------------------------------------------
       WORKING-STORAGE SECTION.
       01  NACHNAME PIC X(15).
       01  VORNAME  PIC X(15).
       01  TEXTZEILE PIC X(30).
      *-----------------------------------------------------
       PROCEDURE DIVISION.
       STRING-DEMO SECTION.
       STR.
            ACCEPT NACHNAME AT 0101.
            ACCEPT VORNAME  AT 0201
            STRING NACHNAME DELIMITED BY SPACE
                   SPACE DELIMITED BY SIZE
                   VORNAME  DELIMITED BY SPACE
                   INTO TEXTZEILE.
      *Übertragen der einzelnen Datenfelder. Die Felder werden
      *nur bis einschließlich des ersten Leerzeichens übertragen.
            DISPLAY TEXTZEILE AT 0301.
       STR-ENDE.
           STOP RUN.
