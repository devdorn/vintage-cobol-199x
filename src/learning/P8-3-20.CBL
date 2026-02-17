       IDENTIFICATION DIVISION.
       PROGRAM-ID.    P8-3-20.
      *-----------------------------------------------------------------
      *  Erläuterung : Lösung Korrekturaufgabe 8 Lehrbrief CBL08
      *
      *-----------------------------------------------------------------
       ENVIRONMENT DIVISION.
       DATA DIVISION.
      *-----------------------------------------------------
       WORKING-STORAGE SECTION.
       01  SENDEFELD-1       PIC X(10) VALUE "Aufgabe".
       01  SENDEFELD-2       PIC X(10) VALUE "ist".
       01  SENDEFELD-3       PIC X(10) VALUE "eine".
       01  SENDEFELD-4       PIC X(16) VALUE "String-Anweisung".
       01  SENDEFELD-5       PIC X(10) VALUE "zur".
       01  SENDEFELD-6       PIC X(10) VALUE "Dies".
       01  TEXTZEILE         PIC X(80).   
      *-----------------------------------------------------
       PROCEDURE DIVISION.
       STRING-DEMO SECTION.
       STR.
            STRING SENDEFELD-6 DELIMITED BY SPACE
                   SPACE DELIMITED BY SIZE
                   SENDEFELD-2 DELIMITED BY SPACE
                   SPACE DELIMITED BY SIZE
                   SENDEFELD-3 DELIMITED BY SPACE
                   SPACE DELIMITED BY SIZE
                   SENDEFELD-1 DELIMITED BY SPACE
                   SPACE DELIMITED BY SIZE
                   SENDEFELD-5 DELIMITED BY SPACE
                   SPACE DELIMITED BY SIZE
                   SENDEFELD-4 DELIMITED BY SPACE
                   SPACE DELIMITED BY SIZE
                   INTO TEXTZEILE.
            DISPLAY TEXTZEILE AT 0301.
       STR-ENDE.
           STOP RUN.
