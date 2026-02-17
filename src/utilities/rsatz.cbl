       IDENTIFICATION DIVISION.
       PROGRAM-ID.    RSATZ.
       AUTHOR.        B.Dorn.
       DATE-WRITTEN.  03.11.1998.
       ENVIRONMENT DIVISION.
       CONFIGURATION SECTION.
       SOURCE-COMPUTER. IBM-PC.
       OBJECT-COMPUTER. IBM-PC.
       SPECIAL-NAMES.
           DECIMAL-POINT IS COMMA,
           CONSOLE IS CRT.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT       EINGABE ASSIGN TO "r.txt",
                        ORGANIZATION IS LINE SEQUENTIAL.

           SELECT       AUSGABE ASSIGN TO "rsatz1.TXT",
                        ORGANIZATION IS LINE SEQUENTIAL.
      *----------------------------------------------------
       DATA DIVISION.
       FILE SECTION.
       FD EINGABE.
       01  E-SATZ1.
           05   E-ZNR1       PIC X(3).
              88   E-ZNRX1   VALUE "011".
           05   E-BEZ1       PIC X(18).
           05   E-LKZ1       PIC X(3).

       01  E-SATZ2.
           05 E-ZNR2         PIC X(3).
              88   E-ZNRX2   VALUE "021".
           05   E-BEZ2       PIC X(60).

       01  E-SATZ3.
           05 E-ZNR3         PIC X(3).
              88   E-ZNRX3   VALUE "031".
           05   E-BEZ3       PIC X(60).

       01  E-SATZ4.
           05 E-ZNR4         PIC X(3).
              88   E-ZNRX4   VALUE "041".
           05   E-BEZ4       PIC X(60).


       FD AUSGABE.
       01  A-SATZ.
           05   A-ZNR        PIC X(3).
           05   FILLER       PIC X(2).
           05   A-BEZ1       PIC X(20).
           05   A-LKZ        PIC X(3).
           05   A-BEZ2       PIC X(60).
           05   A-BEZ3       PIC X(60).
           05   A-BEZ4       PIC X(60).

      *----------------------------------------------------
       WORKING-STORAGE SECTION.
       01  SCHALTER         PIC 9 VALUE 0.
       88  DATEI-ENDE       VALUE 1.
       01  ZAEHLER1          PIC 9(5) VALUE 0.
       01  ZAEHLER2          PIC 9(5) VALUE 0.
       01  ZAEHLER3          PIC 9(5) VALUE 0.
       01  ZAEHLER4          PIC 9(5) VALUE 0.
       01  ERGZAEHLER        PIC 9(5) VALUE 0.
       01  HAUPTZAEHLER      PIC 9(5) VALUE 0.

       01  A-PROT.
           05   FILLER       PIC X(320).
           05   TEXT1        PIC X(30)
           VALUE "PRÜFSUMME1 : ".
           05   A-SUM1       PIC 9(5).
           05   FILLER       PIC X(45).
           05   TEXT2        PIC X(30)
           VALUE "PRÜFSUMME2 : ".
           05   A-SUM2       PIC 9(5).
           05   FILLER       PIC X(45).
           05   TEXT3        PIC X(30)
           VALUE "PRÜFSUMME3 : ".
           05   A-SUM3       PIC 9(5).
           05   FILLER       PIC X(45).
           05   TEXT4        PIC X(30)
           VALUE "PRÜFSUMME4 : ".
           05   A-SUM4       PIC 9(5).
           05   FILLER       PIC X(45).
           05   FILLER       PIC X(30).
           05   LINIE        PIC X(5)
           VALUE ALL "-".
           05   FILLER       PIC X(75).
           05   A-ERG        PIC 9(5).
      *---------------------------------------------------
       PROCEDURE DIVISION.
       PROGRAMM-STEUERUNG SECTION.
       PR-1000.
           PERFORM VORLAUF.
           PERFORM VERARBEITUNG UNTIL DATEI-ENDE.
           PERFORM NACHLAUF.
       PR-9999.
           STOP RUN.
      *---------------------------------------------------
       VORLAUF SECTION.
       VOR-1000.
           OPEN INPUT EINGABE,
                OUTPUT AUSGABE.
           MOVE ZEROS TO ZAEHLER1 ZAEHLER2 ZAEHLER3 ZAEHLER4
           HAUPTZAEHLER.
           DISPLAY SPACES UPON CRT.
           PERFORM LESEN.
       VOR-9999.
           EXIT.
      *---------------------------------------------------
       VERARBEITUNG SECTION.
       VER-1000.

               IF E-ZNR1 = "011" THEN PERFORM 011
               PERFORM LESEN.
               IF E-ZNR2 = "021" THEN PERFORM 021
               PERFORM LESEN.
               IF E-ZNR3 = "031" THEN PERFORM 031
               PERFORM LESEN.
               IF E-ZNR4 = "041" THEN PERFORM 041
               PERFORM LESEN.
               WRITE A-SATZ.
               MOVE SPACES TO A-SATZ.

       VER-9999.
           EXIT.

       011 SECTION.
       011-1000.
           ADD 1 TO ZAEHLER1 HAUPTZAEHLER
           MOVE E-ZNR1 TO A-ZNR
           MOVE E-BEZ1 TO A-BEZ1
           MOVE E-LKZ1 TO A-LKZ.
       011-9999.
           EXIT.

       021 SECTION.
       021-1000.
           ADD 1 TO ZAEHLER2 HAUPTZAEHLER
           MOVE E-BEZ2 TO A-BEZ2.
       021-9999.
           EXIT.

       031 SECTION.
       031-1000.
           ADD 1 TO ZAEHLER3 HAUPTZAEHLER
           MOVE E-BEZ3 TO A-BEZ3.
       031-9999.
           EXIT.

       041 SECTION.
       041-1000.
           ADD 1 TO ZAEHLER4 HAUPTZAEHLER
           MOVE E-BEZ4 TO A-BEZ4.
       041-9999.
           EXIT.

      *---------------------------------------------------
       LESEN SECTION.
       LES-1000.
           READ EINGABE AT END MOVE 1 TO SCHALTER.
           DISPLAY HAUPTZAEHLER AT 0101.

       LES-9999.
           EXIT.
      *---------------------------------------------------
       NACHLAUF SECTION.
       NAC-1000.
           MOVE SPACE TO A-SATZ.
           MOVE  ZAEHLER1 TO A-SUM1
           MOVE  ZAEHLER2 TO A-SUM2
           MOVE  ZAEHLER3 TO A-SUM3
           MOVE  ZAEHLER4 TO A-SUM4
           COMPUTE ERGZAEHLER = ZAEHLER1 + ZAEHLER2 + ZAEHLER3 +
           ZAEHLER4
           MOVE ERGZAEHLER TO A-ERG
           WRITE A-SATZ.
           CLOSE EINGABE, AUSGABE.
           DISPLAY A-PROT.
       NAC-9999.
           EXIT.
