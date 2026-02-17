000010 IDENTIFICATION DIVISION.
000020 PROGRAM-ID. P2-3-1.
000030*----------------------------------------------
000040 ENVIRONMENT DIVISION.
000050 CONFIGURATION SECTION.
000060 SOURCE-COMPUTER. IBM-PC.
000070 OBJECT-COMPUTER. IBM-PC.
000080*------------------------------------------------------------
000090*Erläuterungen:
000100*Beispiel für die Namensklassifizierung mit "IN" und "OF"
000110*
000120*------------------------------------------------------------
000130 DATA DIVISION.
000140 WORKING-STORAGE SECTION.
000150*----------------------------------------------
000160* Auszug aus der
000170* Datensatzbeschreibung für den "PERSONALSATZ".
000180 01  PERSONALSATZ.
000190     05  PERSONALNUMMER          PICTURE IS  9(6).
000200     05  NAME.
000210         10  VORNAME             PICTURE IS  A(15).
000220         10  NACHNAME            PICTURE IS  A(15).
000230     05  GEBURTSDATUM.
000240         10  TAG                 PICTURE IS  99.
000250         10  MONAT               PICTURE IS  99.
000260         10  JAHR                PICTURE IS  9(4).
000270     05  EINTRITTSDATUM.
000280         10  TAG                 PICTURE IS  99.
000290         10  MONAT               PICTURE IS  99.
000300         10  JAHR                PICTURE IS  9(4).
000310*----------------------------------------------
000320 PROCEDURE DIVISION.
000330 ANFANG.
000340     DISPLAY "Programm P2-3-1".
000350*
000360* Übertragen der Daten in der Form Tag, Monat, Jahr
000370* in die Felder EINTRITTSDATUM und GEBURTSDATUM
000380     MOVE "17071989" TO EINTRITTSDATUM.
000390     MOVE "05061989" TO GEBURTSDATUM.
000400*
000410* Anzeigen der Tagesangaben aus
000420* den Feldern EINTRITTSDATUM und GEBURTSDATUM
000430     DISPLAY TAG OF EINTRITTSDATUM.
000440     DISPLAY TAG IN GEBURTSDATUM.
000450*
000460     STOP RUN.
000470*----------------------------------------------
