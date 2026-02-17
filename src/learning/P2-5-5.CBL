000010 IDENTIFICATION DIVISION.
000020 PROGRAM-ID. P2-5-5.
000030*--------------------------------------------------------------
000040 ENVIRONMENT DIVISION.
000050 CONFIGURATION SECTION.
000060 SOURCE-COMPUTER. IBM-PC.
000070 OBJECT-COMPUTER. IBM-PC.
000080*------------------------------------------------------
000090* Erläuterungen: Beispiele zur "Druckaufbereitung"
000100* Es sind sowohl richtige, wie auch fehlerhafte Zu-
000110* weisungen aufgeführt und entsprechend gekennzeichnet.
000120* Wenn Sie für dieses Programm eine Umwandlung durch-
000130* führen, werden Sie auch vom Compiler auf die fehler-
000140* haften Eintragungen hingewiesen werden. Um das Pro-
000150* gramm trotzdem ablauffähig zu machen, können Sie die
000160* fehlerhaften Zeilen auf Kommentar setzen
000170* ("*" in Spalte 7).
000180*------------------------------------------------------
000190 DATA DIVISION.
000200 WORKING-STORAGE SECTION.
000210*
000220*
000230* Für die gleitende Einfügung können folgende Zeichen ver-
000240* wendet werden: + (Vorzeichen), - (Vorzeichen), $ (Währ-
000250* ungszeichen).
000260*
000270 77  S10-FELD    PIC S999V99.
000280 77  D10-FELD1   PIC ++++.99.
000290 77  D10-FELD2   PIC ++99.99.
000300 77  D10-FELD3   PIC ++++.++.
000310 77  D10-FELD4   PIC ----.--.
000320*
000330 77  S11-FELD    PIC S999V99.
000340 77  D11-FELD1   PIC +++9.99.
000350 77  D11-FELD2   PIC ++++.99.
000360 77  D11-FELD3   PIC ++++.++.
000370*
000380 77  S12-FELD    PIC S99V99.
000390 77  D12-FELD1   PIC +++9.99.
000400 77  D12-FELD2   PIC ++++.99.
000410* Die nachfolgende Eintragung wird  beim Kompilieren als
000420* fehlerhaft abgewiesen:
000430*77  D12-FELD3   PIC ++++.+9.
000440 77  D12-FELD4   PIC ++++.++.
000450*
000460 77  S13-FELD    PIC 999V99.
000470 77  D13-FELD1   PIC $$$$.99.
000480 77  D13-FELD2   PIC $$$$.$$.
000490*
000500 77  S14-FELD    PIC S999V99.
000510 77  D14-FELD1   PIC +++.++.
000520 77  D14-FELD2   PIC ++++.99.
000530*
000540 77  S15-FELD    PIC S9(5)V99.
000550 77  D15-FELD1   PIC +++,+++.99.
000560 77  D15-FELD2   PIC +++B+++.99.
000570*
000580*-----------------------------------------------------
000590 PROCEDURE DIVISION.
000600 ANFANG.
000610     DISPLAY "Programm: P2-5-5".
000620 S10.
000630     MOVE -012.34   TO S10-FELD.
000640     MOVE S10-FELD TO D10-FELD1, D10-FELD2, D10-FELD3, D10-FELD4.
000650     DISPLAY "S10:"  ">"D10-FELD1 "< >"
000660                        D10-FELD2 "< >"
000670                        D10-FELD3 "< >"
000680                        D10-FELD4 "<".
000690 S11.
000700     MOVE 000.12     TO S11-FELD.
000710     MOVE S11-FELD TO D11-FELD1, D11-FELD2, D11-FELD3.
000720     DISPLAY "S11:"  ">"   D11-FELD1 "< >"
000730                           D11-FELD2 "< >"
000740                           D11-FELD3 "<".
000750 S12.
000760     MOVE 000.00     TO S12-FELD.
000770     MOVE S12-FELD TO D12-FELD1, D12-FELD2, D12-FELD4.
000780*
000790     DISPLAY "S12:"  ">"   D12-FELD1 "< >"
000800                           D12-FELD2 "< >"
000810                           D12-FELD4 "<".
000820*
000830 S13.
000840     MOVE 012.34     TO S13-FELD.
000850     MOVE S13-FELD TO D13-FELD1, D13-FELD2.
000860     DISPLAY "S13:"  ">" D13-FELD1 "< >"
000870                         D13-FELD2 "<".
000880 S14.
000890     MOVE -0123.45   TO S14-FELD.
000900     MOVE S14-FELD TO D14-FELD1, D14-FELD2.
000910     DISPLAY "S14:"  ">" D14-FELD1 "< >"
000920                         D14-FELD2 "<".
000930 S15.
000940     MOVE 12345.67   TO S15-FELD.
000950     MOVE S15-FELD TO D15-FELD1, D15-FELD2.
000960     DISPLAY "S15:"  ">" D15-FELD1 "< >"
000970                         D15-FELD2 "<".
000980     STOP RUN.
