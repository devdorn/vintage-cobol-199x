       IDENTIFICATION DIVISION.
       PROGRAM-ID. P12-D-11.
      *-----------------------------------------------------------------
      *    Erläuterung : Lösung Korrekturaufgabe 1 Lehrbrief CBL12
      *    UNTERPROGRAMM
      *----------------------------------------------------------------
      *
       ENVIRONMENT DIVISION.
       SOURCE-COMPUTER. IBM-PC.
       OBJECT-COMPUTER. IBM-PC.

       WORKING-STORAGE SECTION.

       01  MONAT-TAB.
           05  JANUAR          PIC 99 VALUE 31.
           05  FEBRUAR         PIC 99 VALUE 28.
           05  MÄRZ            PIC 99 VALUE 31.
           05  APRIL           PIC 99 VALUE 30.
           05  MAI             PIC 99 VALUE 31.
           05  JUNI            PIC 99 VALUE 30.
           05  JULI            PIC 99 VALUE 31.
           05  AUGUST          PIC 99 VALUE 31.
           05  SEPTEMBER       PIC 99 VALUE 30.
           05  OKTOBER         PIC 99 VALUE 31.
           05  NOVEMBER        PIC 99 VALUE 30.
           05  DEZEMBER        PIC 99 VALUE 31.
       01  MONAT-TAGE-TAB REDEFINES MONAT-TAB.
           05  MONAT-TAGE PIC 99 OCCURS 12 TIMES
                                 INDEXED BY I-ZEIGER.

       01  SCHALTTEST-1        PIC 99V99.

       01  SCHALTTEST-2.
           05  VORKOMMA        PIC XX.
           05  FILLER          PIC X.
           05  NACHKOMMA       PIC XX VALUE ZERO.

       01  SCHALT-PRUEF        PIC X.

      *         Übergabebereich 
       LINKAGE SECTION.
       
       01  PRUEF-DATUM.
           05  PRUEF-JAHR      PIC 99.
           05  PRUEF-MONAT     PIC 99.
           05  PRUEF-TAG       PIC 99.
           05  PRUEF-RETURN    PIC X.
               88  PRUEF-OK    VALUE "J".

      *-----------------------------------------------------------------

       PROCEDURE DIVISION USING PRUEF-DATUM.

       BEGINN SECTION.
       BEG-ANFANG.
           
      * Prüfung, ob eingegebenes Daten 0 bzw. leer sind
           
           IF PRUEF-JAHR NOT ZERO
               AND
              PRUEF-MONAT NOT ZERO
               AND
              PRUEF-TAG NOT ZERO
           THEN

           PERFORM SCHALTJAHR
           PERFORM MAX-MONAT-PRUEF
       
           ELSE

           MOVE "N" TO PRUEF-RETURN
           END-IF.


       BEG-ENDE.
           EXIT  PROGRAM.
      *-----------------------------------------------------------------
      * Prüfung, ob eingegebenes Jahr ein Schaltjahr ist  
       
       SCHALTJAHR SECTION.
       SCHALT-ANFANG.
           COMPUTE SCHALTTEST-1=PRUEF-JAHR /4.
               MOVE SCHALTTEST-1 TO SCHALTTEST-2.

               IF NACHKOMMA > ZERO
                   THEN
                        MOVE "N" TO SCHALT-PRUEF
                   ELSE
                        MOVE "J" TO SCHALT-PRUEF
               END-IF.
       SCHALT-ENDE.
       EXIT.
      *-----------------------------------------------------------------
      * Prüfen, ob eingegebener Monat die Maximalanzahl überschreitet 
      
       MAX-MONAT-PRUEF SECTION.
       MONAT-ANFANG.

            IF PRUEF-MONAT > 12
               THEN
                   MOVE "N" TO PRUEF-RETURN
                   EXIT PROGRAM
               ELSE
                   PERFORM MAX-TAG-PRUEF
            END-IF.
       MONAT-ENDE.
       EXIT.
      *-----------------------------------------------------------------
      * Prüfen, ob eingegebener Tag die Maximalanzahl überschreitet 
       
       MAX-TAG-PRUEF SECTION.
       MAX-TAG-ANFANG.
             IF PRUEF-TAG > 31
               THEN
                   MOVE "N" TO PRUEF-RETURN
                   EXIT PROGRAM
               ELSE
                   PERFORM TAGPRUEF
              END-IF.
       MAX-TAG-ENDE.
       EXIT.
      *-----------------------------------------------------------------

       TAGPRUEF SECTION.
       TAG-ANFANG.

           SET I-ZEIGER TO PRUEF-MONAT.
      
      * Prüfen ob eingegebener Monat Februar ist

           IF  I-ZEIGER = 2 
               AND
                   SCHALT-PRUEF="J"        
               THEN
                   PERFORM PRUEF-FEBRUAR
           ELSE
      
      * Prüfen ob eingegebener Tag für eingegebenen Monat gültig ist
           
           IF PRUEF-TAG > MONAT-TAGE(I-ZEIGER)
              THEN
                  MOVE "N" TO PRUEF-RETURN
                  EXIT PROGRAM
              ELSE
                  MOVE "J" TO PRUEF-RETURN
           END-IF.

       TAG-ENDE.
       EXIT.
      *-----------------------------------------------------------------
      
       PRUEF-FEBRUAR SECTION.
       P-FEB.
                           IF PRUEF-TAG > 29
                               THEN
                                   MOVE "N" TO PRUEF-RETURN
                               ELSE
                                   MOVE "J" TO PRUEF-RETURN
                           END-IF.
       P-FEB-ENDE.
       EXIT.
      *-----------------------------------------------------------------

