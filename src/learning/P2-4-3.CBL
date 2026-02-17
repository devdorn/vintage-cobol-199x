000010 IDENTIFICATION DIVISION.
000020 PROGRAM-ID. P2-4-3.
000030*----------------------------------------------
000040 ENVIRONMENT DIVISION.
000050 CONFIGURATION SECTION.
000060 SOURCE-COMPUTER. IBM-PC.
000070 OBJECT-COMPUTER. IBM-PC.
000080*------------------------------------------------------------
000090*Erläuterungen:
000100*Beispiel für die Wertezuweisung bei Bedingungsnamen.
000110*
000120*------------------------------------------------------------
000130 DATA DIVISION.
000140 WORKING-STORAGE SECTION.
000150*----------------------------------------------
000160* Auszug aus der
000170* Datensatzbeschreibung für den "PERSONALSATZ"
000180 01  PERSONALSATZ.
000190     05  PERSONALNUMMER          PICTURE IS  9(6).
000200     05  NAME.
000210         10  VORNAME             PICTURE IS  A(15).
000220         10  NACHNAME            PICTURE IS  A(15).
000230     05  FAMILIENSTAND           PICTURE IS  9.
000240         88 LEDIG                VALUE 1.
000250         88 VERHEIRATET          VALUE 2.
000260         88 VERWITWET            VALUE 3.
000270         88 GESCHIEDEN           VALUE 4.
000280*----------------------------------------------
000290 PROCEDURE DIVISION.
000300 ANFANG.
000310     DISPLAY "Programm P2-4-3".
000320*
000330     MOVE 3 TO FAMILIENSTAND.
000340     IF VERHEIRATET DISPLAY "Familienstand: verheiratet".
000350     IF VERWITWET   DISPLAY "Familienstand: verwitwet".
000360*
000370     DISPLAY FAMILIENSTAND.
000380     STOP RUN.
000390*----------------------------------------------
