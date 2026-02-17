       IDENTIFICATION DIVISION.
       PROGRAM-ID.    P11-D-1.
      *-----------------------------------------------------------------
      *    Erläuterung : Lösung Korrekturaufgabe 4 Lehrbrief CBL11
      *
      *----------------------------------------------------------------
       ENVIRONMENT DIVISION.
       CONFIGURATION SECTION.
       SOURCE-COMPUTER. IBM-PC.
       OBJECT-COMPUTER. IBM-PC.
      *
       WORKING-STORAGE SECTION.
       01  BESCHÄFTIGUNG                    PIC 99.
       01  ABWESENHEIT                      PIC 999.

       01  PRAEMIEN.
           05  TREUE                        PIC A(20)
               VALUE "Treueprämie vergeben".
           05  UND-FÜLL                     PIC A(5)
               VALUE " und ".
           05  ANWESEN                      PIC A(27)
               VALUE "Anwesenheitsprämie vergeben".

       77  AKTIONEN                         PIC A(10)
           VALUE "AKTIONEN :".

       77  ANZEIGE                          PIC X(4) VALUE "1515".
      *----------------------------------------------------
       PROCEDURE DIVISION.

       VORLAUF SECTION.
       VOR.

           DISPLAY SPACE UPON CRT.

           DISPLAY "Beschäftigungsdauer:" AT 0515.
           ACCEPT BESCHÄFTIGUNG AT 0537.

           DISPLAY "Abwesenheit / Tage :" AT 0715.
           ACCEPT ABWESENHEIT AT 0736.

           DISPLAY AKTIONEN AT 1315.

       VOR-ENDE.


       ENTSCHEID SECTION.
       ENT.
                EVALUATE (BESCHÄFTIGUNG > 10 ) ALSO
                         (ABWESENHEIT < 10)


                WHEN TRUE       ALSO TRUE
                   DISPLAY PRAEMIEN AT ANZEIGE

                WHEN TRUE       ALSO FALSE
                   DISPLAY TREUE AT ANZEIGE

                WHEN FALSE      ALSO TRUE
                   DISPLAY ANWESEN AT ANZEIGE

                WHEN OTHER
                   DISPLAY "Ausschüttung von DM 200,--" AT ANZEIGE

                END-EVALUATE.

       ENT-ENDE. STOP RUN.
