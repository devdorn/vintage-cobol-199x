000010 IDENTIFICATION DIVISION.
000020 PROGRAM-ID. P12-3-3.
000030*
000040* Unterprogramm zur Ermittlung
000050* und Aufbereitung der Fehler-
000060* meldungen.
000070*
000080 ENVIRONMENT DIVISION.
000090 CONFIGURATION SECTION.
000100 SOURCE-COMPUTER. IBM-PC.
000110 OBJECT-COMPUTER. IBM-PC.
000120
000130 DATA DIVISION.
000140 WORKING-STORAGE SECTION.
000150 01  K-MAX-FEHLERNUMMER  PIC 9(3) VALUE 26.
000160
000170 01  K-FEHLERTEXTE.
000180     05 FILLER           PIC X(54) VALUE
000190     "Gewähltes Steuerungskennzeichen nicht möglich.".
000200     05 FILLER           PIC X(54) VALUE
000210     "Artikel-Kennung darf nicht leer sein.".
000220     05 FILLER           PIC X(54) VALUE
000230     "Artikel-Kennung bereits vorhanden.".
000240     05 FILLER           PIC X(54) VALUE
000250     "Artikel-Kennung nicht gefunden.".
000260     05 FILLER           PIC X(54) VALUE
000270     "Daten wurden nicht zurückgeschrieben.".
000280     05 FILLER           PIC X(54) VALUE
000290     "Löschung nicht durchführbar, da Bestand größer 0.".
000300     05 FILLER           PIC X(54) VALUE
000310     "Daten wurden nicht gelöscht.".
000320     05 FILLER           PIC X(54) VALUE
000330     "Bitte nur 'J' oder 'N' eingeben.".
000340     05 FILLER           PIC X(54) VALUE
000350     "Bestellnummer darf nicht leer sein.".
000360     05 FILLER           PIC X(54) VALUE
000370     "Bestellmenge darf nicht 0 sein.".
000380     05 FILLER           PIC X(54) VALUE
000390     "Datum liegt in der Vergangenheit.".
000400     05 FILLER           PIC X(54) VALUE
000410     "Bestellnummer ist bereits vorhanden.".
000420     05 FILLER           PIC X(54) VALUE
000430     "Bestellnummer nicht gefunden.".
000440     05 FILLER           PIC X(54) VALUE
000450     "Bestellung bereits als Zugang verbucht.".
000460     05 FILLER           PIC X(54) VALUE
000470     "Lagerort nicht zulässig.".
000480     05 FILLER           PIC X(54) VALUE
000490     "Lagerort durch einen anderen Artikel belegt.".
000500     05 FILLER           PIC X(54) VALUE
000510     "Lagerort nicht gefunden.".
000520     05 FILLER           PIC X(54) VALUE
000530     "Entnahmemenge darf nicht 0 sein.".
000540     05 FILLER           PIC X(54) VALUE
000550     "Lfd. Nr. des Lagerortes ist nicht zulässig.".
000560     05 FILLER           PIC X(54) VALUE
000570     "Entnahmemenge ist größer als Lagerortmenge.".
000580     05 FILLER           PIC X(54) VALUE
000590     "Entnahmenummer darf nicht leer sein.".
000600     05 FILLER           PIC X(54) VALUE
000610     "Entnahmenummer nicht gefunden.".
000620     05 FILLER           PIC X(54) VALUE
000630     "Entnahme bereits als Abgang verbucht.".
000640     05 FILLER           PIC X(54) VALUE
000650     "Zeitraum falsch angegeben.".
000660     05 FILLER           PIC X(54) VALUE
000670     "**** **** Dateizuordnungsfehler **** ****".
000680     05 FILLER           PIC X(54) VALUE
000690     "Entnahmenummer ist bereits vorhanden.".
000700
000710 01  TAB-FEHLER REDEFINES K-FEHLERTEXTE.
000720     05 T-FEHLER         PIC X(54) OCCURS 26 TIMES.
000730
000740 01  H-ZEILE.
000750     05 FILLER           PIC X     VALUE "[".
000760     05 NUMMER           PIC 9(03).
000770     05 FILLER           PIC XX    VALUE "]".
000780     05 TEXTZEILE        PIC X(54).
000790
000800 LINKAGE SECTION.
000810     COPY PAR-ALLE.
000820
000830 PROCEDURE DIVISION USING PAR-ALLE.
000840 BEGINN SECTION.
000850 BEG-ANFANG.
000860     IF H-STATUSNUMMER = ZERO OR
000870        H-STATUSNUMMER > K-MAX-FEHLERNUMMER THEN
000880          MOVE ZERO                      TO NUMMER
000890          MOVE "Unbekannter Fehler."     TO TEXTZEILE
000900     ELSE
000910          MOVE H-STATUSNUMMER            TO NUMMER
000920          MOVE T-FEHLER (H-STATUSNUMMER) TO TEXTZEILE.
000930     MOVE H-ZEILE TO H-STATUSZEILE.
000940 BEG-AUSGANG.
000950     EXIT PROGRAM.
