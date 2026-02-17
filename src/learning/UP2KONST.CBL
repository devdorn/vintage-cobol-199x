      *-----------------------------------------------------------------
      *    Erläuterung : Lösung Korrekturaufgabe 4 Lehrbrief CBL09
      *    COPY-ELEMENT FÜR UNTERPROGRAMM UP02
      *----------------------------------------------------------------
      * Übergabebereich
       01  PARAMETER-BLOCK.
           05  STEUERUNG                    PIC 9.
           05  RETURNCODE                   PIC 9.
               88  UP-OK                    VALUE 0.
               88  UP-EOF                   VALUE 1.
               88  UP-PARM-FEHL             VALUE 9.
           05  DATEI-CODE                   PIC 9.
           05  DATENSATZ                    PIC X(80).
      *
      * UP Steuerungsparameter
           05  UP-INIT                      PIC 9 VALUE 1.
           05  UP-OEFFNEN                   PIC 9 VALUE 2.
           05  UP-LESEN                     PIC 9 VALUE 3.
           05  UP-SCHLIESS                  PIC 9 VALUE 4.
      *
      * UP Datei-Code
           05  D01                          PIC 9 VALUE 1.
           05  D02                          PIC 9 VALUE 2.
           05  D03                          PIC 9 VALUE 3.
      *
      *****************************************************
      *                   ENDE COPY-ELEMENT
      *****************************************************
