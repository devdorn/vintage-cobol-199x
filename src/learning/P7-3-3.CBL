       IDENTIFICATION DIVISION.
       PROGRAM-ID.    P7-3-3.
       ENVIRONMENT DIVISION.
       CONFIGURATION SECTION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT KUNDEN-DATEI ASSIGN TO "KUNDEN.CBL"
           ORGANIZATION IS RELATIVE
      *Definition der KUNDEN-DATEI als relative Datei.
           ACCESS MODE IS DYNAMIC
           RELATIVE KEY IS SATZ-NUMMER.
      *Vergabe des Datennamens der RELATIVE KEY-Klausel
      *------------------------------------------------
       DATA DIVISION.
       FILE SECTION.
       FD  KUNDEN-DATEI.
       01  KUNDEN-SATZ.
           05 KUNDEN-NR PIC 9(6).
           05 NACHNAME  PIC X(15).
           05 VORNAME   PIC X(15).
           05 PLZ       PIC 9(4).
           05 ORT       PIC X(15).
           05 STRASSE   PIC X(15).
      *-------------------------------------------------------
       WORKING-STORAGE SECTION.
       77  SATZ-NUMMER PIC 9(4).
      *Definition des Datenfeldes der RELATIVE KEY-Klausel als
      *unabhängiges Datenfeld.
      *-------------------------------------------------------
       PROCEDURE DIVISION.
       PROGRAMM-STEUERUNG.
       PROG-STEU.
           OPEN I-O KUNDEN-DATEI.
           MOVE 1 TO SATZ-NUMMER.
      *Vergabe der ersten Satznummer für den ersten KUNDEN-SATZ.
           READ KUNDEN-DATEI.
           PERFORM KUNDEN-ANLEGEN UNTIL KUNDEN-NR = 999999.
      *Das interne Unterprogramm KUNDEN-ANLEGEN wird so lange
      *ausgeführt, bis Sie die KUNDEN-NR 999999 eingeben.
       PROG-STEU-ENDE.
           CLOSE KUNDEN-DATEI.
           STOP RUN.

       KUNDEN-ANLEGEN SECTION.
       K-ANLEGEN.
           MOVE SPACES TO KUNDEN-SATZ.
           ACCEPT KUNDEN-SATZ AT 1001.
           IF KUNDEN-NR = 999999 NEXT SENTENCE
              ELSE WRITE KUNDEN-SATZ
                   ADD 1 TO SATZ-NUMMER
                   READ KUNDEN-DATEI.
       K-ANLEGEN-ENDE.
           EXIT.
