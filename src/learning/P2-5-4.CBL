000010 IDENTIFICATION DIVISION.
000020 PROGRAM-ID. P2-5-4.
000030*--------------------------------------------------------------
000040 ENVIRONMENT DIVISION.
000050 CONFIGURATION SECTION.
000060 SOURCE-COMPUTER. IBM-PC.
000070 OBJECT-COMPUTER. IBM-PC.
000080*--------------------------------------------------------------
000090* Erläuterungen: Beispiele
000100* zur "Druckaufbereitung"
000110*
000120*--------------------------------------------------------------
000130 DATA DIVISION.
000140 WORKING-STORAGE SECTION.
000150*
000160* Für die feste Einfügung können folgende Zeichen ver-
000170* wendet werden: + (Vorzeichen), - (Vorzeichen), $ (Wäh-
000180* rungszeichen).
000190*
000200 77  S8-FELD    PIC S9(4).
000210 77  D8-FELD1   PIC +9999.
000220 77  D8-FELD2   PIC -9999.
000230 77  D8-FELD3   PIC 9999+.
000240 77  D8-FELD4   PIC 9999-.
000250 77  D8-FELD5   PIC -$9999.
000260*
000270 77  S9-FELD    PIC S9999.
000280 77  D9-FELD1   PIC +9999.
000290 77  D9-FELD2   PIC -9999.
000300 77  D9-FELD3   PIC 9999+.
000310 77  D9-FELD4   PIC 9999-.
000320 77  D9-FELD5   PIC +$9999.
000330*
000340*-----------------------------------------------------
000350 PROCEDURE DIVISION.
000360 ANFANG.
000370     DISPLAY "Programm: P2-5-4".
000380 S8.
000390     MOVE 0123     TO S8-FELD.
000400     MOVE S8-FELD TO D8-FELD1, D8-FELD2, D8-FELD3, D8-FELD4,
000410                     D8-FELD5.
000420     DISPLAY "S8:"  ">"    D8-FELD1 "< >"
000430                           D8-FELD2 "< >"
000440                           D8-FELD3 "< >"
000450                           D8-FELD4 "< >"
000460                           D8-FELD5 "<".
000470 S9.
000480     MOVE -0123    TO S9-FELD.
000490     MOVE S9-FELD TO D9-FELD1, D9-FELD2, D9-FELD3, D9-FELD4,
000500                     D9-FELD5.
000510     DISPLAY "S9:"  ">"   D9-FELD1 "< >"
000520                          D9-FELD2 "< >"
000530                          D9-FELD3 "< >"
000540                          D9-FELD4 "< >"
000550                          D9-FELD5 "<".
000560     STOP RUN.
