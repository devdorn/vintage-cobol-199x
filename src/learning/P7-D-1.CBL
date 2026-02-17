       IDENTIFICATION DIVISION.
       PROGRAM-ID.    P7-D-1.
      *-----------------------------------------------------------------
      *    Erläuterung : Lösung Korrekturaufgabe 2 Lehrbrief CBL07
      *
      *----------------------------------------------------------------
       ENVIRONMENT DIVISION.
       CONFIGURATION SECTION.
       SOURCE-COMPUTER. IBM-PC.
       OBJECT-COMPUTER. IBM-PC.
      *
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT KUNDEN-DATEI ASSIGN TO "KUNDEN.CBL",
           ORGANIZATION IS INDEXED,
           ACCESS MODE IS DYNAMIC,
           RECORD KEY IS KUNDEN-NR IN KUNDEN-SATZ,
           FILE STATUS IS FEHLER-CODE.
      *------------------------------------------------
       DATA DIVISION.
       FILE SECTION.
       FD  KUNDEN-DATEI.
       01  KUNDEN-SATZ.
           05 KUNDEN-NR                 PIC 9(6).
           05 NACHNAME                  PIC X(15).
           05 VORNAME                   PIC X(15).
           05 PLZ                       PIC 9(4).
           05 ORT                       PIC X(15).
           05 STRASSE                   PIC X(15).
      *-------------------------------------------------------
       WORKING-STORAGE SECTION.

       01  FEHLER-CODE                  PIC 99.
           88 EIN-AUSGABE-ERFOLGREICH   VALUE 00.
           88 DATEI-ENDE                VALUE 10.
           88 SATZ-EXISTIERT-NICHT      VALUE 23.
      *-------------------------------------------------------
