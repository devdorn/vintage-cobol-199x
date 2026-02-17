       IDENTIFICATION DIVISION.
       PROGRAM-ID.    P7-2-22.
       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT ARTIKEL-DATEI ASSIGN TO "ARTIKEL.CBL",
                  ORGANIZATION IS INDEXED,
                  ACCESS MODE IS DYNAMIC
                  RECORD KEY IS ARTIKEL-NR IN ARTIKEL-SATZ,
                  FILE STATUS IS ARTIKEL-STATUS.
      *----------------------------------------------------
       DATA DIVISION.
       FILE SECTION.
       FD  ARTIKEL-DATEI.
       01  ARTIKEL-SATZ.
           05 ARTIKEL-NR               PIC 9(8).
           05 ARTIKEL-BEZEICHNUNG      PIC X(15).
           05 MENGE                    PIC 9(6).
           05 LAGERORT                 PIC X(15).
      *----------------------------------------------------
       WORKING-STORAGE SECTION.
       01  ARTIKEL-STATUS              PIC 99.
           88 EIN-AUSGABE-ERFOLGREICH       VALUE 00.
           88 DATEI-ENDE                    VALUE 10.
           88 SATZ-EXISTIERT-BEREITS        VALUE 22.
           88 SATZ-EXISTIERT-NICHT          VALUE 23.
      *----------------------------------------------------
       PROCEDURE DIVISION.
       VORLAUF SECTION.
       VOR.
           OPEN I-O ARTIKEL-DATEI  MOVE ZEROS TO ARTIKEL-NR.
           PERFORM EINGEBEN UNTIL ARTIKEL-NR = 99999999.
      *Bei Eingabe der Artikel-Nr = 99999999 wird das Programm
      *beendet.
       VOR-ENDE.
           CLOSE ARTIKEL-DATEI.
           STOP RUN.
      *-----------------------------------------------------
       EINGEBEN SECTION.
       EIN.
           ACCEPT ARTIKEL-NR.
           IF ARTIKEL-NR = 99999999 NEXT SENTENCE
      *Damit nicht zum Schluß ein ARTIKEL-SATZ mit der
      *ARTIKEL-NR = 99999999 angelegt wird, wird die
      *ARTIKEL-NR geprüft
              ELSE READ ARTIKEL-DATEI
      *Hier muß geprüft werden, ob ein ARTIKEL-SATZ mit der
      *eben eingegebenen ARTIKEL-NR schon exisitiert.
                   IF EIN-AUSGABE-ERFOLGREICH
                      PERFORM DATENSATZ-AENDERN
                   ELSE PERFORM FEHLER-2.
       EIN-ENDE.
           EXIT.
      *-----------------------------------------------------
       DATENSATZ-AENDERN SECTION.
       DAT.
           DISPLAY ARTIKEL-SATZ.
           ACCEPT ARTIKEL-SATZ.
      *In diesem Programm wird der gesamte ARTIKEL-SATZ über die
      *ACCEPT-Anweisung eingegeben. Danach erfolgt der
      *Schreibversuch mit Hilfe der WRITE-Anweisung.
           REWRITE ARTIKEL-SATZ.
           IF NOT EIN-AUSGABE-ERFOLGREICH PERFORM FEHLER-1
              ELSE NEXT SENTENCE.
      *Diese Prüfung ist sehr wichtig.
      *Nur wenn der FILE STATUS-Wert = 00 ist, wurde der
      *ARTIKEL-SATZ korrekt in die ARTIKEL-DATEI
      *zurückgeschrieben.
       DAT-ENDE.
           EXIT.
      *-----------------------------------------------------
       FEHLER-1 SECTION.
       F-1.
           DISPLAY "Der Datensatz wurde nicht korrekt "
                   "zurückgeschrieben !".
       F-1-ENDE.
           EXIT.
      *-----------------------------------------------------
       FEHLER-2 SECTION.
       F-2.
           DISPLAY "Der Datensatz konnte nicht gefunden werden.".
       F-2-ENDE.
           EXIT.
