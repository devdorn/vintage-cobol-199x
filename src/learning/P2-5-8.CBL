000010 IDENTIFICATION DIVISION.
000020 PROGRAM-ID. P2-5-8.
000030*-----------------------------------------------------
000040 ENVIRONMENT DIVISION.
000050 CONFIGURATION SECTION.
000060 SOURCE-COMPUTER. IBM-PC.
000070 OBJECT-COMPUTER. IBM-PC.
000080*-----------------------------------------------------
000090* Erläuterungen:
000100* Beispiele zur "Druckaufbereitung"
000110*------------------------------------------------------
000120 DATA DIVISION.
000130 WORKING-STORAGE SECTION.
000140*
000150* Alphanumerische Druckaufbereitung
000160* Die Datenübertragung kann unvollständig sein.
000170*
000180 01  S22-FELD    PIC X(8) VALUE "NUMMER10".
000190 01  D22-FELD1   PIC X(6)BXX.
000200 01  D22-FELD2   PIC X(6)BB.
000210 01  D22-FELD3   PIC X(8)BXX JUST.
000220 01  D22-FELD4   PIC X(4)BBXX JUST.
000230*
000240*-----------------------------------------------------
000250 PROCEDURE DIVISION.
000260 ANFANG.
000270     DISPLAY "Programm: P2-5-8".
000280 S22.
000290     MOVE S22-FELD TO D22-FELD1, D22-FELD2, D22-FELD3,
000300                      D22-FELD4.
000310     DISPLAY "S22:"   ">" D22-FELD1 "< >"
000320                          D22-FELD2 "< >"
000330                          D22-FELD3 "< >"
000340                          D22-FELD4 "<".
000350     STOP RUN.
