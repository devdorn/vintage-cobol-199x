000010 IDENTIFICATION DIVISION.
000020 PROGRAM-ID. P2-5-1.
000030*--------------------------------------------------------------
000040 ENVIRONMENT DIVISION.
000050 CONFIGURATION SECTION.
000060 SOURCE-COMPUTER. IBM-PC.
000070 OBJECT-COMPUTER. IBM-PC.
000080*--------------------------------------------------------------
000090* Erläuterungen: Beispiel
000100* zur "Druckaufbereitung"
000110* dargestellt im Rahmen eines COBOL-Programms
000120*--------------------------------------------------------------
000130 DATA DIVISION.
000140 WORKING-STORAGE SECTION.
000150*
000160* Die Datenelemente haben durch eine arithmetische Operation
000170* ein Ergebnis zugewiesen bekommen:
000180*
000190 77  R-FELD1  PIC 999V99.
000200 77  R-FELD2  PIC 9(5).
000210*
000220* Darstellung der Einfügungszeichen. Der Inhalt des Sende-
000230* feldes S-FELD wird durch die MOVE-Anweisung in die ver-
000240* schieden druckaufbereiteten Druckfelder übertragen.
000250*
000260 77 S1-FELD    PIC 9(7) VALUE 1234567.
000270 77 D1-FELD1   PIC 99,999,99.
000280 77 D1-FELD2   PIC 99B999B99.
000290 77 D1-FELD3   PIC 99,999B99.
000300 77 D1-FELD4   PIC 9B9B9.
000310 77 D1-FELD5   PIC 999B999,99.
000320 77 D1-FELD6   PIC 9,9,9.
000330*
000340*-----------------------------------------------------
000350 PROCEDURE DIVISION.
000360 ANFANG.
000370     DISPLAY "Programm: P2-5-1"
000380     MOVE 123.45 TO R-FELD1.
000390     MOVE 00123 TO R-FELD2.
000400     DISPLAY "R:"   ">"   R-FELD1 "< >"
000410                          R-FELD2 "<".
000420 S1.
000430     MOVE S1-FELD TO D1-FELD1, D1-FELD2, D1-FELD3,
000440                     D1-FELD4, D1-FELD5, D1-FELD6.
000450     DISPLAY "S1:"  ">"   D1-FELD1 "< >"
000460                          D1-FELD2 "< >"
000470                          D1-FELD3 "< >"
000480                          D1-FELD4 "< >"
000490                          D1-FELD5 "< >"
000500                          D1-FELD6 "<".
000510     STOP RUN.
