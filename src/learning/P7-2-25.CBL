       IDENTIFICATION DIVISION.
       PROGRAM-ID.    P7-2-25.
       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT ARTIKEL-DATEI ASSIGN TO "ARTIKEL.CBL"
                  ORGANIZATION IS INDEXED,
                  ACCESS MODE IS DYNAMIC,
                  RECORD KEY IS ARTIKEL-NR IN ARTIKEL-SATZ,
                  FILE STATUS IS ARTIKEL-STATUS.
           SELECT NEU-DATEI ASSIGN TO "NEUDATEN.CBL",
                  ORGANIZATION IS INDEXED,
                  ACCESS MODE IS DYNAMIC,
                  RECORD KEY IS ARTIKEL-NR IN NEU-SATZ.
      *----------------------------------------------------
       DATA DIVISION.
       FILE SECTION.
       FD  ARTIKEL-DATEI.
       01  ARTIKEL-SATZ.
           05 ARTIKEL-NR               PIC 9(8).
           05 ARTIKEL-BEZEICHNUNG      PIC X(15).
           05 MENGE                    PIC 9(6).
           05 LAGERORT                 PIC X(15).
       FD  NEU-DATEI.
       01  NEU-SATZ.
           05 ARTIKEL-NR               PIC 9(8).
           05 ARTIKEL-BEZEICHNUNG      PIC X(15).
           05 MENGE                    PIC 9(6).
           05 LAGERORT                 PIC X(15).
      *----------------------------------------------------
       WORKING-STORAGE SECTION.
       01  ARTIKEL-STATUS                  PIC 99.
           88 DATEI-ENDE                   VALUE 10.
      *----------------------------------------------------
       PROCEDURE DIVISION.
       BEGINN SECTION.
       VORLAUF SECTION.
       VOR.
           OPEN I-O ARTIKEL-DATEI, NEU-DATEI.
           PERFORM NEUSCHREIBEN UNTIL DATEI-ENDE.
       VOR-ENDE.
           CLOSE ARTIKEL-DATEI NEU-DATEI
           STOP RUN.
      *----------------------------------------------------
       NEUSCHREIBEN SECTION.
       NEU.
           READ ARTIKEL-DATEI NEXT.
           MOVE CORR ARTIKEL-SATZ TO NEU-SATZ.
           WRITE NEU-SATZ.
       NEU-ENDE.
           EXIT.
