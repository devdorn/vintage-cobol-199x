000010 IDENTIFICATION DIVISION.
000020 PROGRAM-ID. P2-5-3A.
000030*------------------------------------------------
000040 ENVIRONMENT DIVISION.
000050 CONFIGURATION SECTION.
000060 SOURCE-COMPUTER. IBM-PC.
000070 OBJECT-COMPUTER. IBM-PC.
000080*------------------------------------------------
000090* Erläuterungen:
000100* Beispiel zur DECIMAL-POINT IS COMMA-Klausel,
000110* dargestellt im Rahmen eines COBOL-Programms.
000120*------------------------------------------------
000130 DATA DIVISION.
000140 WORKING-STORAGE SECTION.
000150*
000160*Austausch der Funktionen von Punkt und Komma
000170*Beispiel ohne DECIMAL-POINT IST COMMA-Klausel:*
000180*
000190
000200 77  S-FELD    PIC 9(5)V99.
000210 77  D-FELD    PIC 99,999.99.
000220*
000230*
000240*-----------------------------------------------------
000250 PROCEDURE DIVISION.
000260 ANFANG.
000270     DISPLAY "Programm: P2-5-3A".
000280 S7.
000290     MOVE 12345.67 TO S-FELD.
000300     MOVE S-FELD  TO D-FELD.
000310     DISPLAY "S: "    ">"  D-FELD   "<".
000320     STOP RUN.
