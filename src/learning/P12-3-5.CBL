000010 IDENTIFICATION DIVISION.
000020 PROGRAM-ID. P12-3-5.
000030*
000040* Neuerfassung von Lagerartikeln
000050* durchführen.
000060* Entspricht Steuerungskennzeichen: 110
000070*
000080 ENVIRONMENT DIVISION.
000090 CONFIGURATION SECTION.
000100 SOURCE-COMPUTER. IBM-PC.
000110 OBJECT-COMPUTER. IBM-PC.
000120 SPECIAL-NAMES.
000130     DECIMAL-POINT IS COMMA.
000140 INPUT-OUTPUT SECTION.
000150 FILE-CONTROL.
000160     COPY D06.
000170
000180 DATA DIVISION.
000190 FILE SECTION.
000200*    Datei D06-ARTIKEL
000210     COPY FD-D06.
000220     COPY S06.
000230
000240 WORKING-STORAGE SECTION.
000250*    Maskenbeschreibung
000260     COPY "M002.DDS".
000270
000280*    Bereich zum Aufruf weiterer Unterprogramme
000290     COPY PAR-ALLE REPLACING PAR-ALLE BY PAR-HIER.
000300
000310*    Schalter ob Dialog fertig
000320 01  S-FERTIG                PIC X     VALUE "N".
000330     88 SB-FERTIG                      VALUE "J".
000340
000350*    Schalter ob Eingabe in der Maske OK
000360 01  S-OK                    PIC X     VALUE "N".
000370     88 SB-OK                          VALUE "J".
000380
000390*    Dialog- und Hilfebereichskennung
000400 01  K-DIESER-DIALOG         PIC X(03) VALUE "110".
000410 01  K-HILFE-1               PIC X(04) VALUE "1101".
000420
000430 LINKAGE SECTION.
000440     COPY PAR-ALLE.
000450
000460************************************************************
000470* Dialog: Neue Erfassung von Lagerartikeln
000480************************************************************
000490 PROCEDURE DIVISION USING PAR-ALLE.
000500 BEGINN SECTION.
000510 BEG-ANFANG.
000520     OPEN    I-O             D06-ARTIKEL.
000530     MOVE    PAR-ALLE        TO    PAR-HIER.
000540     MOVE    "N"             TO    S-FERTIG.
000550     PERFORM BEG-VERARBEITEN UNTIL SB-FERTIG.
000560     CLOSE   D06-ARTIKEL.
000570 BEG-AUSGANG.
000580     EXIT PROGRAM.
000590
000600*-----------------------------------------------------------
000610* Die Maskenfelder initialisieren und die Maske
000620* so lange ausgeben, bis die Eingaben OK sind.
000630*-----------------------------------------------------------
000640 BEG-VERARBEITEN.
000650*    Maskenfelder initialisieren
000660     DISPLAY SPACE            UPON CRT.
000670     MOVE    H-DATUM-AKTUELL  IN PAR-ALLE TO M002-00-0173.
000680     MOVE    DIALOG-ALT       IN PAR-ALLE TO M002-00-0205.
000690     MOVE    H-UNTERTITEL     IN PAR-ALLE TO M002-00-0213.
000700     MOVE    SPACE                        TO M002-01-0731.
000710     MOVE    SPACE                        TO M002-01-0831.
000720     MOVE    ZEROS                        TO M002-01-1131.
000730     MOVE    SPACE                        TO M002-01-1431.
000740     MOVE    ZEROS                        TO M002-01-1531.
000750     MOVE    ZEROS                        TO M002-00-1631.
000760     MOVE    H-AKTUELL-TAG    IN PAR-ALLE TO M002-00-1731.
000770     MOVE    H-AKTUELL-MONAT  IN PAR-ALLE TO M002-00-1734.
000780     MOVE    H-AKTUELL-JAHR   IN PAR-ALLE TO M002-00-1737.
000790     MOVE    ZEROS                        TO M002-00-1831.
000800     MOVE    K-DIESER-DIALOG              TO M002-01-2306.
000810
000820*    Die einzelnen Masken verarbeiten
000830     MOVE    "N"              TO    S-OK
000840     PERFORM BEG-MASKE-EINZEL UNTIL SB-FERTIG OR SB-OK.
000850
000860*-----------------------------------------------------------
000870* Die Maske ausgeben und die Eingabe lesen.
000880* Es wird geprüft, ob die Hilfe oder ein anderer
000890* als dieser Dialog gewählt wurde.
000900*-----------------------------------------------------------
000910 BEG-MASKE-EINZEL.
000920*    Maske anzeigen und lesen
000930     MOVE    H-STATUSZEILE IN   PAR-HIER TO M002-00-2401.
000940     DISPLAY M002-00       UPON CRT.
000950     ACCEPT  M002-01       FROM CRT.
000960     MOVE    SPACE         TO   H-STATUSZEILE IN PAR-HIER,
000965                                H-STATUSZEILE IN PAR-ALLE.
000970
000980*    Steuerungskennzeichen prüfen und auswerten
000990     IF M002-01-2306 = "???" THEN
001000*       Hilfe gewählt
001010        MOVE    K-DIESER-DIALOG TO DIALOG-ALT IN PAR-HIER
001020        MOVE    K-HILFE-1       TO HILFE-NR   IN PAR-HIER
001030        CALL    "P12-3-2"       USING PAR-HIER
001040        MOVE    K-DIESER-DIALOG TO    M002-01-2306
001050        DISPLAY SPACE           UPON  CRT
001060     ELSE
001070        IF M002-01-2306 NOT = K-DIESER-DIALOG THEN
001080*          Einen anderen Dialog gewählt
001090           MOVE M002-01-2306 TO DIALOG-NEU IN PAR-ALLE
001100           MOVE "J"          TO S-FERTIG
001110        ELSE
001120*          gleicher Dialog; Eingabe prüfen
001130           PERFORM BEG-PLAUSI.
001140
001150*-----------------------------------------------------------
001160* Die Eingabe auf ihre Richtigkeit prüfen
001170*-----------------------------------------------------------
001180 BEG-PLAUSI.
001190*    alles OK annehmen
001200     MOVE 1         TO    H-STATUSNUMMER IN PAR-HIER.
001210     CALL "P12-3-4" USING PAR-HIER.
001220     MOVE "J"       TO    S-OK.
001230
001240     IF M002-01-0731 = SPACE THEN
001250*       Schlüsselfeld ist leer; Fehler
001260        MOVE 2         TO    H-STATUSNUMMER IN PAR-HIER
001270        CALL "P12-3-3" USING PAR-HIER
001280        MOVE "N"       TO    S-OK
001290     ELSE
001300*       Datensatz füllen und schreiben
001310        MOVE  M002-01-0731 TO S06-ARTIKEL-KENN
001320        MOVE  M002-01-0831 TO S06-ARTIKEL-BEZ
001330        MOVE  M002-01-1131 TO S06-FESTPREIS
001340        MOVE  M002-01-1431 TO S06-MENGEN-KENN
001350        MOVE  M002-01-1531 TO S06-MIN-BESTAND
001360        MOVE  M002-00-1631 TO S06-BESTAND
001370        MOVE  M002-00-1731 TO S06-BEST-TAG
001380        MOVE  M002-00-1734 TO S06-BEST-MONAT
001390        MOVE  M002-00-1737 TO S06-BEST-JAHR
001400        MOVE  M002-00-1831 TO S06-VERBRAUCH
001410        WRITE S06-SATZ INVALID KEY
001420*                      Satz schon vorhanden; Fehler
001430                       MOVE 3 TO H-STATUSNUMMER IN PAR-HIER
001440                       CALL "P12-3-3" USING PAR-HIER
001450                       MOVE "N"       TO    S-OK.
