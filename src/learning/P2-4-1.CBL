000010 IDENTIFICATION DIVISION.
000020 PROGRAM-ID. P2-4-1.
000030*----------------------------------------------
000040 ENVIRONMENT DIVISION.
000050 CONFIGURATION SECTION.
000060 SOURCE-COMPUTER. IBM-PC.
000070 OBJECT-COMPUTER. IBM-PC.
000080*------------------------------------------------------
000090*Erläuterungen:
000100*Vollständige PICTURE-Beschreibung des "PERSONALSATZES"
000110*
000120*------------------------------------------------------
000130 DATA DIVISION.
000140 WORKING-STORAGE SECTION.
000150*----------------------------------------------
000160* Vollständige
000170* Datensatzbeschreibung für den "PERSONALSATZ"
000180* Programmteil P2-4-0
000190 01  PERSONALSATZ.
000200     05  PERSONALNUMMER          PIC 9(6).
000210     05  NAME.
000220         10  VORNAME             PIC A(15).
000230         10  NACHNAME            PIC A(15).
000240     05  ANSCHRIFT.
000250         10  STRASSE             PIC X(25).
000260         10  ORT                 PIC X(25).
000270     05  GEBURTSDATUM.
000280         10  TAG                 PIC 99.
000290         10  MONAT               PIC 99.
000300         10  JAHR                PIC 9(4).
000310     05  EINTRITTSDATUM.
000320         10  TAG                 PIC 99.
000330         10  MONAT               PIC 99.
000340         10  JAHR                PIC 9(4).
000350     05  GEHALTSGRUPPE           PIC X(3).
000360     05  STUNDEN.
000370         10  SOLLSTUNDEN         PIC 99.
000380         10  UEBERSTUNDEN        PIC 99.
000390     05  ABTEILUNG               PIC X(10).
000400     05  AUSBILDUNG              PIC X(50).
000410     05  STEUERKLASSE            PIC XX.
000420     05  FAMILIENSTAND           PIC 9.
000430     05  KINDERZAHL              PIC 99.
000440     05  RELIGION                PIC A(10).
000450     05  BESONDERES              PIC X(100).
000460*----------------------------------------------
000470 PROCEDURE DIVISION.
000480 ANFANG.
000490     DISPLAY "Programm P2-4-1".
000500*
000510     STOP RUN.
000520*----------------------------------------------
