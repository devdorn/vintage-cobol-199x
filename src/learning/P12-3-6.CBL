000010 IDENTIFICATION DIVISION.
000020 PROGRAM-ID. P12-3-6.
000030*
000040* Änderung von Lagerartikeln
000050* durchführen.
000060* Entspricht Steuerungskennzeichen: 120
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
000250*    Maskenbeschreibungen
000260     COPY "M003.DDS".
000270     COPY "M004.DDS".
000280
000290*    Bereich zum Aufruf weiterer Unterprogramme
000300     COPY PAR-ALLE REPLACING PAR-ALLE BY PAR-HIER.
000310
000320*    Schalter ob Dialog fertig
000330 01  S-FERTIG                PIC X     VALUE "N".
000340     88 SB-FERTIG                      VALUE "J".
000350
000360*    Schalter ob Eingabe in der Maske OK
000370 01  S-OK                    PIC X     VALUE "N".
000380     88 SB-OK                          VALUE "J".
000390
000400*    Dialog- und Hilfebereichskennung
000410 01  K-DIESER-DIALOG         PIC X(03) VALUE "120".
000420 01  K-HILFE-1               PIC X(04) VALUE "1201".
000430 01  K-HILFE-2               PIC X(04) VALUE "1202".
000440
000450*    Maskenfolgenummer
000460 01  H-MASKE-NR              PIC 9.
000470
000480 LINKAGE SECTION.
000490     COPY PAR-ALLE.
000500
000510************************************************************
000520* Dialog: Änderung von Lagerartikeln
000530************************************************************
000540 PROCEDURE DIVISION USING PAR-ALLE.
000550 BEGINN SECTION.
000560 BEG-ANFANG.
000570     OPEN    I-O             D06-ARTIKEL.
000580     MOVE    PAR-ALLE        TO    PAR-HIER.
000590     MOVE    1               TO    H-MASKE-NR.
000600     MOVE    "N"             TO    S-FERTIG.
000610     PERFORM BEG-VERARBEITEN THRU BEG-VERARB-END
000620             UNTIL SB-FERTIG.
000630     CLOSE   D06-ARTIKEL.
000640 BEG-AUSGANG.
000650     EXIT PROGRAM.
000660
000670*-----------------------------------------------------------
000680* Die einzelnen Masken auswählen.
000690*-----------------------------------------------------------
000700 BEG-VERARBEITEN.
000710     GO TO BEG-MASKE-1, BEG-MASKE-2
000720           DEPENDING H-MASKE-NR.
000730 BEG-MASKE-1.
000740     PERFORM BEG-VERARB-1.
000750     GO TO   BEG-VERARB-END.
000760 BEG-MASKE-2.
000770     PERFORM BEG-VERARB-2.
000780     GO TO   BEG-VERARB-END.
000790 BEG-VERARB-END.
000800     EXIT.
000810
000820*-----------------------------------------------------------
000830* Die Maskenfelder initialisieren und die Maske
000840* so lange ausgeben, bis die Eingaben OK sind.
000850*-----------------------------------------------------------
000860 BEG-VERARB-1.
000870*    Maskenfelder initialisieren
000880     DISPLAY SPACE            UPON CRT.
000890     MOVE    H-DATUM-AKTUELL  IN PAR-ALLE TO M003-00-0173.
000900     MOVE    DIALOG-ALT       IN PAR-ALLE TO M003-00-0205.
000910     MOVE    H-UNTERTITEL     IN PAR-ALLE TO M003-00-0213.
000920     MOVE    SPACE                        TO M003-01-0731.
000930     MOVE    K-DIESER-DIALOG              TO M003-01-2306.
000940
000950*    Die einzelnen Masken verarbeiten
000960     MOVE    "N"                TO    S-OK
000970     PERFORM BEG-MASKE-1-EINZEL UNTIL SB-FERTIG OR SB-OK.
000980
000990*-----------------------------------------------------------
001000* Die Maske ausgeben und die Eingabe lesen.
001010* Es wird geprüft, ob die Hilfe oder ein anderer
001020* als dieser Dialog gewählt wurde.
001030*-----------------------------------------------------------
001040 BEG-MASKE-1-EINZEL.
001050*    Maske anzeigen und lesen
001060     MOVE    H-STATUSZEILE IN   PAR-HIER TO M003-00-2401.
001070     DISPLAY M003-00       UPON CRT.
001080     ACCEPT  M003-01       FROM CRT.
001090     MOVE    SPACE         TO   H-STATUSZEILE IN PAR-HIER,
001095                                H-STATUSZEILE IN PAR-ALLE.
001100
001110*    Steuerungskennzeichen prüfen und auswerten
001120     IF M003-01-2306 = "???" THEN
001130*       Hilfe gewählt
001140        MOVE    K-DIESER-DIALOG TO DIALOG-ALT IN PAR-HIER
001150        MOVE    K-HILFE-1       TO HILFE-NR   IN PAR-HIER
001160        CALL    "P12-3-2"       USING PAR-HIER
001170        MOVE    K-DIESER-DIALOG TO    M003-01-2306
001180        DISPLAY SPACE           UPON  CRT
001190     ELSE
001200        IF M003-01-2306 NOT = K-DIESER-DIALOG THEN
001210*          Einen anderen Dialog gewählt
001220           MOVE M003-01-2306 TO DIALOG-NEU IN PAR-ALLE
001230           MOVE "J"          TO S-FERTIG
001240        ELSE
001250*          gleicher Dialog; Eingabe prüfen
001260           PERFORM BEG-PLAUSI-1.
001270
001280*-----------------------------------------------------------
001290* Die Eingabe auf ihre Richtigkeit prüfen
001300*-----------------------------------------------------------
001310 BEG-PLAUSI-1.
001320*    alles OK annehmen
001330     MOVE "J" TO S-OK.
001340     MOVE  2  TO H-MASKE-NR.
001350
001360     IF M003-01-0731 = SPACE THEN
001370*       Schlüsselfeld ist leer; Fehler
001380        MOVE 2         TO    H-STATUSNUMMER IN PAR-HIER
001390        CALL "P12-3-3" USING PAR-HIER
001400        MOVE "N"       TO    S-OK
001410        MOVE 1         TO    H-MASKE-NR
001420     ELSE
001430*       Datensatz füllen und lesen
001440        MOVE  M003-01-0731 TO S06-ARTIKEL-KENN
001450        READ  D06-ARTIKEL INVALID KEY
001460*                      Satz nicht vorhanden; Fehler
001470                       MOVE 4 TO H-STATUSNUMMER IN PAR-HIER
001480                       CALL "P12-3-3" USING PAR-HIER
001490                       MOVE "N"       TO    S-OK
001500                       MOVE  1        TO    H-MASKE-NR.
001510
001520*-----------------------------------------------------------
001530* Die Maskenfelder initialisieren und die Maske
001540* so lange ausgeben, bis die Eingaben OK sind.
001550*-----------------------------------------------------------
001560 BEG-VERARB-2.
001570*    Maskenfelder initialisieren
001580     DISPLAY SPACE            UPON CRT.
001590     MOVE    H-DATUM-AKTUELL  IN PAR-ALLE TO M004-00-0173.
001600     MOVE    DIALOG-ALT       IN PAR-ALLE TO M004-00-0205.
001610     MOVE    H-UNTERTITEL     IN PAR-ALLE TO M004-00-0213.
001620     MOVE    S06-ARTIKEL-KENN             TO M004-00-0731.
001630     MOVE    S06-ARTIKEL-BEZ              TO M004-01-0831.
001640     MOVE    S06-FESTPREIS                TO M004-01-1131.
001650     MOVE    S06-MENGEN-KENN              TO M004-01-1431.
001660     MOVE    S06-MIN-BESTAND              TO M004-01-1531.
001670     MOVE    S06-BESTAND                  TO M004-00-1631.
001680     MOVE    S06-BEST-TAG                 TO M004-00-1731.
001690     MOVE    S06-BEST-MONAT               TO M004-00-1734.
001700     MOVE    S06-BEST-JAHR                TO M004-00-1737.
001710     MOVE    S06-VERBRAUCH                TO M004-00-1831.
001720     MOVE    K-DIESER-DIALOG              TO M004-01-2306.
001730
001740*    Die einzelnen Masken verarbeiten
001750     MOVE    "N"                TO    S-OK
001760     PERFORM BEG-MASKE-2-EINZEL UNTIL SB-FERTIG OR SB-OK.
001770
001780*-----------------------------------------------------------
001790* Die Maske ausgeben und die Eingabe lesen.
001800* Es wird geprüft, ob die Hilfe oder ein anderer
001810* als dieser Dialog gewählt wurde.
001820*-----------------------------------------------------------
001830 BEG-MASKE-2-EINZEL.
001840*    Maske anzeigen und lesen
001850     MOVE    H-STATUSZEILE   IN   PAR-HIER TO M004-00-2401.
001860     DISPLAY M004-00         UPON CRT.
001870     ACCEPT  M004-01         FROM CRT.
001880     MOVE    SPACE           TO   H-STATUSZEILE IN PAR-HIER,
001885                                  H-STATUSZEILE IN PAR-ALLE.
001890
001900*    Steuerungskennzeichen prüfen und auswerten
001910     IF M004-01-2306 = "???" THEN
001920*       Hilfe gewählt
001930        MOVE    K-DIESER-DIALOG TO DIALOG-ALT IN PAR-HIER
001940        MOVE    K-HILFE-2       TO HILFE-NR   IN PAR-HIER
001950        CALL    "P12-3-2"       USING PAR-HIER
001960        MOVE    K-DIESER-DIALOG TO    M004-01-2306
001970        DISPLAY SPACE           UPON  CRT
001980     ELSE
001990        IF M004-01-2306 NOT = K-DIESER-DIALOG THEN
002000*          Einen anderen Dialog gewählt
002010           MOVE M004-01-2306 TO DIALOG-NEU IN PAR-ALLE
002020           MOVE "J"          TO S-FERTIG
002030        ELSE
002040*          gleicher Dialog; Eingabe prüfen
002050           PERFORM BEG-PLAUSI-2.
002060
002070*-----------------------------------------------------------
002080* Die Eingabe auf ihre Richtigkeit prüfen
002090*-----------------------------------------------------------
002100 BEG-PLAUSI-2.
002110*    alles OK annehmen
002120     MOVE 2         TO    H-STATUSNUMMER IN PAR-HIER.
002130     CALL "P12-3-4" USING PAR-HIER.
002140     MOVE "J"       TO    S-OK.
002150     MOVE 1         TO    H-MASKE-NR.
002160
002170*    Datensatz Ändern
002180     MOVE    M004-00-0731 TO S06-ARTIKEL-KENN.
002190     MOVE    M004-01-0831 TO S06-ARTIKEL-BEZ.
002200     MOVE    M004-01-1131 TO S06-FESTPREIS.
002210     MOVE    M004-01-1431 TO S06-MENGEN-KENN.
002220     MOVE    M004-01-1531 TO S06-MIN-BESTAND.
002230     MOVE    M004-00-1631 TO S06-BESTAND.
002240     MOVE    M004-00-1731 TO S06-BEST-TAG.
002250     MOVE    M004-00-1734 TO S06-BEST-MONAT.
002260     MOVE    M004-00-1737 TO S06-BEST-JAHR.
002270     MOVE    M004-00-1831 TO S06-VERBRAUCH.
002280     REWRITE S06-SATZ INVALID KEY
002290*                     Schreibfehler
002300                      MOVE 5 TO H-STATUSNUMMER IN PAR-HIER
002310                      CALL "P12-3-3" USING PAR-HIER
002320                      MOVE "N"       TO    S-OK
002330                      MOVE  1        TO    H-MASKE-NR.
