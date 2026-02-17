000010 IDENTIFICATION DIVISION.
000020 PROGRAM-ID. P2-4-4.
000030*---------------------------------------------------
000040 ENVIRONMENT DIVISION.
000050 CONFIGURATION SECTION.
000060 SOURCE-COMPUTER. IBM-PC.
000070 OBJECT-COMPUTER. IBM-PC.
000080*---------------------------------------------------
000090* Erläuterungen: Beispiele zum Thema "Anfangswertzu-
000100* weisungen im Rahmen eines COBOL-Programms.
000110* Es sind sowohl richtige, wie auch fehlerhafte Zu-
000120* weisungen aufgeführt und entsprechend gekennzeichnet.
000130* Wenn Sie für dieses Programm eine Umwandlung durch-
000140* führen, werden Sie auch vom Compiler auf die fehler-
000150* haften Eintragungen hingewiesen werden. Um das Pro-
000160* gramm trotzdem ablauffähig zu machen, können Sie die
000170* fehlerhaften Zeilen auf Kommentar setzen
000180* ("*" in Spalte 7).
000190*-----------------------------------------------------
000200 DATA DIVISION.
000210 WORKING-STORAGE SECTION.
000220*
000230* Zuweisung numerischer Literale in numerische
000240* Datenelemente
000250*
000260 77  V-FELD1  PIC 9999    USAGE IS DISPLAY VALUE 1234.
000270 77  V-FELD2  PIC 99V99   USAGE IS COMP VALUE 12.34.
000280 77  V-FELD3  PIC 999V999 VALUE 12.34.
000290*
000300* Zuweisung numerischer Literale in numerische
000310* Datenelemente
000320* Richtige Anfangswertzuweisungen:
000330*
000340 77  V-FELD4  PIC 999   VALUE 123.
000350 77  V-FELD5  PIC 999   VALUE 00123.
000360 77  V-FELD6  PIC 99V99 VALUE 12.34.
000370*
000380* Zuweisung numerischer Literale in numerische
000390* Datenelemente
000400* Falsche Anfangswertzuweisungen:
000410*
000420*77  V-FELD7  PIC 999 VALUE 1234.
000430*77  V-FELD8  PIC 999 VALUE 0001234.
000440*77  V-FELD9  PIC 99V99 VALUE 12.345.
000450*
000460* Zuweisung numerischer Literale in alphanumerische
000470* Datenelemente
000480*
000490 77  V-FELD10    PIC XXXX VALUE "123".
000500 77  V-FELD11    PIC XXXX VALUE "  A".
000510*
000520* Zuweisung numerischer Literale in alphanumerische
000530* Datenelemente
000540* Richtige Anfangswertzuweisungen:
000550*
000560 77  V-FELD12    PIC X(5) VALUE "12345".
000570 77  V-FELD13    PIC X(5) VALUE "ABCDE".
000580*
000590* Zuweisungen in alphanumerische Datenelemente
000600* mit Literalen
000610* falscher Größe.
000620* Falsche Anfangswertzuweisungen:
000630*
000640*77  V-FELD14    PIC XX VALUE "12345".
000650*77  V-FELD15    PIC XX VALUE "ABCDE".
000660*
000670* Zuweisungen mit figurativen Konstanten
000680*
000690 77  V-FELD16    PIC 9(3) VALUE 0.
000700 77  V-FELD17    PIC 9(3) VALUE ZERO.
000710 77  V-FELD18    PIC X(3) VALUE " ".
000720 77  V-FELD19    PIC X(3) VALUE SPACES.
000730*
000740* Anwendung der REDEFINES-Klausel
000750*
000760 01  FELD1       PIC 9999.
000770 01  FELD2   REDEFINES FELD1 PIC 9V999.
000780 01  FELD4   REDEFINES FELD1 PIC XXXX.
000790*
000800*----------------------------------------------
000810*
000820 PROCEDURE DIVISION.
000830 ANFANG.
000840     DISPLAY "Programm: P2-4-4"
000850*
000860     DISPLAY "V-FELD1 : " V-FELD1
000870     DISPLAY "V-FELD2 : " V-FELD2
000880     DISPLAY "V-FELD3 : " V-FELD3
000890     DISPLAY "V-FELD4 : " V-FELD4
000900     DISPLAY "V-FELD5 : " V-FELD5
000910     DISPLAY "V-FELD6 : " V-FELD6
000920* Für korrekten Programmlauf die nächsten 3 Zeilen auf
000930* Kommentar setzen:
000940*    DISPLAY "V-FELD7 : " V-FELD7
000950*    DISPLAY "V-FELD8 : " V-FELD8
000960*    DISPLAY "V-FELD9 : " V-FELD9
000970     DISPLAY "V-FELD10: " V-FELD10
000980     DISPLAY "V-FELD11: " V-FELD11
000990     DISPLAY "V-FELD12: " V-FELD12
001000     DISPLAY "V-FELD13: " V-FELD13
001010* Für korrekten Programmlauf die nächsten 2 Zeilen auf
001020* Kommentar setzen:
001030*    DISPLAY "V-FELD14: " V-FELD14
001040*    DISPLAY "V-FELD15: " V-FELD15
001050     DISPLAY "V-FELD16: " V-FELD16
001060     DISPLAY "V-FELD17: " V-FELD17
001070     DISPLAY "V-FELD18: " V-FELD18
001080     DISPLAY "V-FELD19: " V-FELD19
001090     STOP RUN.
001100*------------------------------------------------------
