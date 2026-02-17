       IDENTIFICATION DIVISION.
       PROGRAM-ID.    P7-D-2.
      *-----------------------------------------------------------------
      *    Erläuterung : Lösung Korrekturaufgabe 4 Lehrbrief CBL07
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
       FD  KUNDEN-DATEI.
       01  KUNDEN-SATZ.
           05 KUNDEN-NR                 PIC 9(6).
           05 NACHNAME                  PIC X(15).
           05 VORNAME                   PIC X(15).
           05 STRASSE                   PIC X(15).
           05 PLZ                       PIC 9(5).
           05 ORT                       PIC X(15).
      *------------------------------------------------
       WORKING-STORAGE SECTION.
       01  FEHLER-CODE                       PIC 99.
           88 EIN-AUSGABE-ERFOLGREICH       VALUE 00.
      *----------------------------------------------------
       PROCEDURE DIVISION.
       VORLAUF SECTION.
       VOR.
           OPEN I-O KUNDEN-DATEI  MOVE ZEROS TO KUNDEN-NR.
           PERFORM EINGEBEN UNTIL KUNDEN-NR = 999999.
       VOR-ENDE.
           CLOSE KUNDEN-DATEI.
           STOP RUN.
      *-----------------------------------------------------
       EINGEBEN SECTION.
       EIN.
           MOVE ZEROS TO KUNDEN-NR.
           ACCEPT KUNDEN-NR AT 0101.
           IF KUNDEN-NR = 999999 NEXT SENTENCE
              ELSE
              PERFORM DATEI-ANLEGEN.
       EIN-ENDE.
           EXIT.
      *-----------------------------------------------------
       DATEI-ANLEGEN SECTION.
       DAT.
           DISPLAY SPACES UPON CRT.
           DISPLAY KUNDEN-NR  AT 0101.
           MOVE SPACE TO NACHNAME.
           MOVE SPACE TO VORNAME.
           MOVE SPACE TO STRASSE.
           MOVE ZEROS TO PLZ.
           MOVE SPACE TO ORT.
           ACCEPT NACHNAME    AT 0401.
           ACCEPT VORNAME     AT 0420.
           ACCEPT STRASSE     AT 0501.
           ACCEPT PLZ         AT 0601.
           ACCEPT ORT         AT 0610.
           WRITE KUNDEN-SATZ
           IF NOT EIN-AUSGABE-ERFOLGREICH PERFORM SCHREIBFEHLER
              ELSE NEXT SENTENCE.
       DAT-ENDE.
           EXIT.
      *-----------------------------------------------------

       FEHLER SECTION.
      *
       SCHREIBFEHLER.
           DISPLAY "Der Datensatz wurde nicht korrekt "
                   "geschrieben !".
       SCHREIBFEHLER-ENDE.
           EXIT.
      *-----------------------------------------------------

