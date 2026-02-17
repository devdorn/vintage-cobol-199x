       IDENTIFICATION DIVISION.
       PROGRAM-ID.    BINTEC.
       AUTHOR.        B.Dorn.
       DATE-WRITTEN.  04.09.1998.
       ENVIRONMENT DIVISION.
       CONFIGURATION SECTION.
       SOURCE-COMPUTER. IBM-PC.
       OBJECT-COMPUTER. IBM-PC.
       SPECIAL-NAMES.
           DECIMAL-POINT IS COMMA.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT       EINGABE ASSIGN TO "AKTUELL.LOG",
                        ORGANIZATION IS LINE SEQUENTIAL.

           SELECT       AUSGABE ASSIGN TO "BINTEC.TXT",
                        ORGANIZATION IS LINE SEQUENTIAL.
      *----------------------------------------------------
       DATA DIVISION.
       FILE SECTION.
       FD EINGABE.
       01  E-SATZ.
           05   E-ROUTER         PIC X(16).
           05   E-DATUM1.
                10  E-MONAT1   PIC X(2).
                10  FILLER     PIC X.
                10  E-TAG1     PIC X(2).
                10  FILLER     PIC X.
                10  E-JAHR1    PIC X(2).
           05   FILLER         PIC X.
           05   E-UHR1         PIC X(8).
           05   FILLER         PIC X(45).
           05   E-ART          PIC X(4).
           05   FILLER         PIC X(2).
           05   E-DATUM.
                10 E-TAG       PIC 99.
                10 FILLER      PIC X.
                10 E-MONAT     PIC 99.
                10 FILLER      PIC X.
                10 E-JAHR      PIC 9(4).
           05   FILLER         PIC X(1).
           05   E-UHR          PIC X(8).
           05   E-REST         PIC X(90).

       FD AUSGABE.
       01  A-SATZ           PIC X(207).

      *----------------------------------------------------
       WORKING-STORAGE SECTION.
       01  SCHALTER         PIC 9 VALUE 0.
       88  DATEI-ENDE       VALUE 1.
       01  REST.
            05   w1   PIC X(15) JUST.
            05   w2   PIC X(15) JUST.
            05   w3   PIC X(2) JUST.
            05   w4   PIC X(30).
            05   w5   PIC X(15).
            05   w6   PIC X(30).
            05   w7   PIC X(15) JUST.
            05   w8   PIC X(15) JUST.
            05   w9   PIC X(15) JUST.
            05   w10  PIC X(15) JUST.
            05   w11  PIC X(15).
            05   w12  PIC X(5).
            05   w13  PIC X(5).
            05   w14  PIC X(15).
            05   w15  PIC X(5).
            05   w16  PIC X(5).


        01  AUFBEREITUNG.
            05   A-ROUTER    PIC X(16).
            05   A-DATUM1.
                 10 A-TAG1   PIC 99.
                 10 FILLER   PIC X VALUE ".".
                 10 A-MONAT1 PIC 99.
                 10 FILLER   PIC X VALUE ".".
                 10 A-JAHR1  PIC 9(4).
            05   FILLER      PIC X.
            05   A-UHR1      PIC X(8).
            05   FILLER      PIC X.
            05   A-ART       PIC X(4).
            05   FILLER      PIC X(1).
            05   A-DATUM.
                10 A-TAG     PIC 99.
                10 FILLER    PIC X.
                10 A-MONAT   PIC 99.
                10 FILLER    PIC X.
                10 A-JAHR    PIC 9(4).
            05   FILLER      PIC X(1).
            05   A-UHR       PIC X(8).
            05   FILLER      PIC X(1).
            05   A-DUR-SEC   PIC X(15).
            05   FILLER      PIC X(1).
            05   A-PROT      PIC X(2).
            05   FILLER      PIC X(1).
            05   A-SOURCE-IP PIC X(15).
            05   FILLER      PIC X(1).
            05   A-PORT1     PIC X(5).
            05   FILLER      PIC X(1).
            05   A-IFLINDEX1 PIC X(5).
            05   FILLER      PIC X(1).
            05   A-DEST-IP   PIC X(15).
            05   FILLER      PIC X(1).
            05   A-PORT2     PIC X(5).
            05   FILLER      PIC X(1).
            05   A-IFLINDEX2 PIC X(5).
            05   FILLER      PIC X(1).
            05   A-OUTPAK    PIC X(15).
            05   FILLER      PIC X(1).
            05   A-OUTOCT    PIC X(15).
            05   FILLER      PIC X(1).
            05   A-INPAK     PIC X(15).
            05   FILLER      PIC X(1).
            05   A-INOCT     PIC X(15).
            05   FILLER      PIC X(1).
            05   A-MM        PIC 99.
            05   FILLER      PIC X(1).
            05   A-JJJJ      PIC 9(4).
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
           PERFORM LESEN.
       VOR-9999.
           EXIT.
      *---------------------------------------------------
       VERARBEITUNG SECTION.
       VER-1000.

           UNSTRING E-REST DELIMITED BY ALL SPACE
                    INTO W1 W2 W3 W4 W5 W6 W7 W8 W9 W10

           UNSTRING W4 DELIMITED BY ":" OR "/" OR " "
                    INTO W11 W12 W13.

           UNSTRING W6 DELIMITED BY ":" OR "/" OR " "
                    INTO W14 W15 W16.



           IF E-ART = "INET" THEN
           MOVE E-ROUTER TO A-ROUTER
           MOVE E-TAG1 TO A-TAG1
           MOVE E-MONAT1 TO A-MONAT1
           MOVE E-JAHR TO A-JAHR1
           MOVE E-UHR1 TO A-UHR1
           MOVE E-ART TO A-ART
           MOVE E-DATUM TO A-DATUM
           MOVE E-UHR TO A-UHR
           MOVE A-MONAT TO A-MM
           MOVE A-JAHR TO A-JJJJ
           MOVE W2 TO A-DUR-SEC
           MOVE W3 TO A-PROT

           MOVE W11 TO A-SOURCE-IP
           MOVE W12 TO A-PORT1
           MOVE W13 TO A-IFLINDEX1
           MOVE W14 TO A-DEST-IP
           MOVE W15 TO A-PORT2
           MOVE W16 TO A-IFLINDEX2

           MOVE W7 TO A-OUTPAK
           MOVE W8 TO A-OUTOCT
           MOVE W9 TO A-INPAK
           MOVE W10 TO A-INOCT

           MOVE AUFBEREITUNG TO A-SATZ
           WRITE A-SATZ
           PERFORM LESEN
           ELSE
           PERFORM LESEN.
       VER-9999.
           EXIT.

      *---------------------------------------------------
       LESEN SECTION.
       LES-1000.
           READ EINGABE AT END MOVE 1 TO SCHALTER.
       LES-9999.
           EXIT.
      *---------------------------------------------------
       NACHLAUF SECTION.
       NAC-1000.
           CLOSE EINGABE, AUSGABE.
       NAC-9999.
           EXIT.
