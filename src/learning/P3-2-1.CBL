000010 IDENTIFICATION DIVISION.
000020 PROGRAM-ID. P3-2-1.
000030*----------------------------------------------
000040*Erläuterungen:
000050*Beispiel für die Änderung des Währungszeichens
000060*
000070*----------------------------------------------
000080 ENVIRONMENT DIVISION.
000090 CONFIGURATION SECTION.
000100 SOURCE-COMPUTER. IBM-PC.
000110 OBJECT-COMPUTER. IBM-PC.
000120 SPECIAL-NAMES.
000130               CURRENCY SIGN IS "M".
000140*----------------------------------------------
000150 DATA DIVISION.
000160 WORKING-STORAGE SECTION.
000170 77      SUMME           PIC MM,MMM,MM9.99.
000180 77      PROVISION       PIC MM,MM9.99.
000190*----------------------------------------------
000200 PROCEDURE DIVISION.
000210 ANFANG.
000220     DISPLAY "Programm P3-2-1".
000230*
000240     MOVE 44000.27 TO SUMME.
000250     MOVE 0.00 TO PROVISION.
000260     DISPLAY "Summe: " SUMME.
000270     DISPLAY "Provision: " PROVISION.
000280*
000290     STOP RUN.
000300*----------------------------------------------
