
       WORKING-STORAGE SECTION.
       01  M-STATUS          PIC 99.
           88  M-OK        VALUE 00.
           88  M-NICHT-DA  VALUE 23.


       VORLAUF SECTION.

           OPEN I-O MITARB.
           INITIALIZE M-SATZ.

       VERARBEITUNG SECTION.

           IF AUSWAHL NOT = "E" OR NOT = "ES"
              PERFORM PRUEF
           ELSE
              MOVE "J" TO ZEIGER
           END-IF.


             EVALUATE AUSWAHL
              WHEN "E" CONTINUE
              WHEN "ES" PERFORM STATISTIK
              WHEN "L"
                        PERFORM ZAEHLER
                        CALL "LIEFERST" USING A-DATUM, R-DATUM
              WHEN "A"
                        PERFORM ZAEHLER
                        CALL "UARTIKEL" USING A-DATUM, R-DATUM
              WHEN "DL"
                        PERFORM ZAEHLER
                        CALL "LIEF-ART" USING A-DATUM, R-DATUM
              WHEN "DA"
                        PERFORM ZAEHLER
                        CALL "ART-LIEF" USING A-DATUM, R-DATUM
              WHEN OTHER PERFORM FEHLER
             END-EVALUATE
           END-IF.


       PRUEF SECTION.
           IF PERS-NR = ZERO
              MOVE "Falsche Personalnummer" TO F-MELDUNG
              MOVE "N" TO ZEIGER
           ELSE
              MOVE "J" TO ZEIGER
           END-IF.

       ZAEHLER SECTION.
           READ MITARB.
           EVALUATE AUSWAHL
            WHEN "L"  ADD 1 TO H-L
            WHEN "A"  ADD 1 TO H-A
            WHEN "DL" ADD 1 TO H-DL
            WHEN "DA" ADD 1 TO H-DA
           END-EVALUATE.

           IF M-NICHT-DA
              WRITE M-SATZ
           ELSE
              REWRITE M-SATZ
           END-IF.
           MOVE ZERO TO PERS-NR.


       STATISTIK SECTION.
      * freigehalten für Anzeige der Statistik
           MOVE "E" TO AUSWAHL.



       NACHLAUF SECTION.
           CLOSE MITARB.

       FEHLER SECTION.
           MOVE "Falsche Eingabe" TO F-MELDUNG.

