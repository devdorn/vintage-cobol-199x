       IDENTIFICATION DIVISION.
       PROGRAM-ID.    P8-3-18.
       ENVIRONMENT DIVISION.
       DATA DIVISION.
      *----------------------------------------------------
       WORKING-STORAGE SECTION.
       01  TEXTZEILE PIC X(30).
       01  NAMENSFELD PIC X(4).
       01  NACHNAME PIC X(15).
       01  VORNAME PIC X(15).
       01  ZAEHLER-1 PIC 99.
       01  ZAEHLER-2 PIC 99.
       01  ZAEHLER-3 PIC 99.
       01  EMPFANGSFELDER PIC 9.
      *---------------------------------------------------
       PROCEDURE DIVISION.
       UNSTRING-DEMO SECTION.
       STR.
            ACCEPT TEXTZEILE AT 0101.
            UNSTRING TEXTZEILE DELIMITED BY ":" OR " "
                     INTO NAMENSFELD COUNT IN ZAEHLER-1
                          VORNAME    COUNT IN ZAEHLER-2
                          NACHNAME   COUNT IN ZAEHLER-3
                     TALLYING EMPFANGSFELDER.
            DISPLAY NAMENSFELD AT 0201
            DISPLAY NACHNAME AT 0301.
            DISPLAY VORNAME  AT 0401.
            DISPLAY ZAEHLER-1 AT 0501.
            DISPLAY ZAEHLER-2 AT 0601.
            DISPLAY ZAEHLER-3 AT 0701.
            DISPLAY EMPFANGSFELDER AT 0801.
       STR-ENDE.
            STOP RUN.
