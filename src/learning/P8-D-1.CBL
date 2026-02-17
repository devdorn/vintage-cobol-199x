       IDENTIFICATION DIVISION.
       PROGRAM-ID.    P8-D-1.
      *-----------------------------------------------------------------
      *  Erläuterung : Lösung Korrekturaufgabe 1 Lehrbrief CBL08
      *
      *-----------------------------------------------------------------
       ENVIRONMENT DIVISION.
       CONFIGURATION SECTION.
       SOURCE-COMPUTER. IBM-PC.
       OBJECT-COMPUTER. IBM-PC.
      *
       DATA DIVISION.
      *-----------------------------------------------------
       WORKING-STORAGE SECTION.
       01  EINGABEFELD PIC X(20) VALUE "EINGABEFELD".
       01  AUSGABEFELD PIC X(20) VALUE "AUSGABEFELD".
      *-----------------------------------------------------
       SCREEN SECTION.
       01  BILD.
           05  BLANK SCREEN.
           05  LINE 10 COLUMN 15 PIC X(20) FROM EINGABEFELD.
           05  LINE 15 COLUMN 10 PIC X(20) FROM AUSGABEFELD.
      *-----------------------------------------------------
       PROCEDURE DIVISION.
       STEUERUNG SECTION.
       ST.
           PERFORM DEMO1.
           PERFORM DEMO2.
       ST-ENDE.
           EXIT.
           STOP RUN.
      *-----------------------------------------------------
       DEMO SECTION.
      ***********************************
      * AUFGABENLÖSUNG MIT DISPLAY/ACCEPT
      ***********************************
       DEMO1.
           DISPLAY SPACE UPON CRT.
           ACCEPT EINGABEFELD AT 1015.
           ACCEPT AUSGABEFELD AT 1510.
       DEMO1-ENDE.
       EXIT.
      ************************************
      * AUFGABENLÖSUNG MIT SCREEN SECTION
      ************************************
       DEMO2.
           DISPLAY BILD.
       DEMO2-ENDE.
       EXIT.
