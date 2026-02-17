000010 IDENTIFICATION DIVISION.
000020 PROGRAM-ID. P2-5-7.
000030*-----------------------------------------------------
000040 ENVIRONMENT DIVISION.
000050 CONFIGURATION SECTION.
000060 SOURCE-COMPUTER. IBM-PC.
000070 OBJECT-COMPUTER. IBM-PC.
000080*-----------------------------------------------------
000090* Erläuterungen:
000100* Beispiele zur "Druckaufbereitung"
000110* Es sind sowohl richtige, wie auch fehlerhafte
000120* Zuweisungen aufgeführt und entsprechen gekenn-
000130* zeichnet. Wenn Sie für dieses Programm eine
000140* Umwandlung durchführen, werden Sie auch vom
000150* Compiler auf die fehlerhaften Eintragungen
000160* hingewiesen werden. Um das Programm trotzdem
000170* ablauffähig zu machen, können Sie die fehler-
000180* haften Zeilen auf Kommentar setzen ("*" in Spalte 7).
000190*------------------------------------------------------
000200 DATA DIVISION.
000210 WORKING-STORAGE SECTION.
000220*
000230*
000240* BLANK WHEN ZERO-Klausel
000250*
000260 01  S21-FELD    PIC 99V99.
000270 01  D21-FELD1   PIC ZZ.99.
000280 01  D21-FELD2   PIC ZZ.99 BLANK WHEN ZERO.
000290* Die nachfolgende Eintragung wird beim Kompilieren
000300* als fehlerhaft abgewiesen:
000310*01  D21-FELD3   PIC **.** BLANK WHEN ZERO.
000320*
000330*-----------------------------------------------------
000340 PROCEDURE DIVISION.
000350 ANFANG.
000360     DISPLAY "Programm: P2-5-7".
000370 S21.
000380     MOVE 0000      TO S21-FELD.
000390     MOVE S21-FELD TO D21-FELD1, D21-FELD2
000400* Für fehlerfreien Lauf nächste Zeile auf
000410* Kommentar setzen:
000420*                     D21-FELD3.
000430     DISPLAY "S21:"  ">" D21-FELD1 "< >"
000440                         D21-FELD2 "<"
000450* Für fehlerfreien Lauf nächste Zeile auf
000460* Kommentar setzen:
000470*                        D21-FELD3.
000480     STOP RUN.
