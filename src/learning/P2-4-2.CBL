000010 IDENTIFICATION DIVISION.
000020 PROGRAM-ID. P2-4-2.
000030*--------------------------------------------------------------
000040 ENVIRONMENT DIVISION.
000050 CONFIGURATION SECTION.
000060 SOURCE-COMPUTER. IBM-PC.
000070 OBJECT-COMPUTER. IBM-PC.
000080*--------------------------------------------------------------
000090* Erläuterungen:
000100* Beispiel für die Textzuweisung mit FILLER und VALUE
000110* Beispiel für die Verwendung des Fortsetzungszeichens
000120*--------------------------------------------------------------
000130 DATA DIVISION.
000140 WORKING-STORAGE SECTION.
000150*
000160* Zuweisung von Texten durch die kombinierte Anwendung
000170* von FILLER und VALUE-Klausel
000180*
000190 01  ZEILENSUMME.
000200     05 FILLER PIC X(5) VALUE "SUMME".
000210     05 FILLER PIC X(10) VALUE ALL ".".
000220     05 SUMME  PIC 99999 VALUE 12345.
000230     05 FILLER PIC X(4) VALUE ALL "*".
000240*
000250* Schreibweise für VALUE-Klausel, die sich über mehr als
000260* eine Zeile erstreckt.
000270*
000280 01  LANGER-WERT.
000290     05 FILLER PIC X(90)
000300                         VALUE "Schreibweise für eine VALUE-Klause
000310-                              "l, die sich über mehr als eine Zei
000320-                              "le erstreckt".
000330*
000340*----------------------------------------------
000350*
000360 PROCEDURE DIVISION.
000370 ANFANG.
000380     DISPLAY "Programm: P2-4-2"
000390*
000400     DISPLAY "ZEILENSUMME: " ZEILENSUMME
000410     DISPLAY "LANGER-WERT: " LANGER-WERT
000420     STOP RUN.
000430*----------------------------------------------
