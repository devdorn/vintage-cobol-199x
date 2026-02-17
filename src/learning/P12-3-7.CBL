000010 IDENTIFICATION DIVISION.
000020 PROGRAM-ID. P12-3-7.
000030*
000040* Löschung von Lagerartikeln
000050* durchführen.
000060* Entspricht Steuerungskennzeichen: 130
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
000270     COPY "M005.DDS".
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
000410 01  K-DIESER-DIALOG         PIC X(03) VALUE "130".
000420 01  K-HILFE-1               PIC X(04) VALUE "1301".
000430 01  K-HILFE-2               PIC X(04) VALUE "1302".
000440
000450*    Maskenfolgenummer
000460 01  H-MASKE-NR              PIC 9.
000470
000480 LINKAGE SECTION.
000490     COPY PAR-ALLE.
000500
000510************************************************************
000520* Dialog: Löschung von Lagerartikeln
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
001590     MOVE    H-DATUM-AKTUELL  IN PAR-ALLE TO M005-00-0173.
001600     MOVE    DIALOG-ALT       IN PAR-ALLE TO M005-00-0205.
001610     MOVE    H-UNTERTITEL     IN PAR-ALLE TO M005-00-0213.
001620     MOVE    S06-ARTIKEL-KENN             TO M005-00-0731.
001630     MOVE    S06-ARTIKEL-BEZ              TO M005-00-0831.
001640     MOVE    S06-FESTPREIS                TO M005-00-1131.
001650     MOVE    S06-MENGEN-KENN              TO M005-00-1431.
001660     MOVE    S06-MIN-BESTAND              TO M005-00-1531.
001670     MOVE    S06-BESTAND                  TO M005-00-1631.
001680     MOVE    S06-BEST-TAG                 TO M005-00-1731.
001690     MOVE    S06-BEST-MONAT               TO M005-00-1734.
001700     MOVE    S06-BEST-JAHR                TO M005-00-1737.
001710     MOVE    S06-VERBRAUCH                TO M005-00-1831.
001720     MOVE    "J"                          TO M005-01-2062.
001730     MOVE    K-DIESER-DIALOG              TO M005-01-2306.
001740
001750*    Die einzelnen Masken verarbeiten
001760     MOVE    "N"                TO    S-OK
001770     PERFORM BEG-MASKE-2-EINZEL UNTIL SB-FERTIG OR SB-OK.
001780
001790*-----------------------------------------------------------
001800* Die Maske ausgeben und die Eingabe lesen.
001810* Es wird geprüft, ob die Hilfe oder ein anderer
001820* als dieser Dialog gewählt wurde.
001830*-----------------------------------------------------------
001840 BEG-MASKE-2-EINZEL.
001850*    Maske anzeigen und lesen
001860     MOVE    H-STATUSZEILE   IN   PAR-HIER TO M005-00-2401.
001870     DISPLAY M005-00         UPON CRT.
001880     ACCEPT  M005-01         FROM CRT.
001890     MOVE    SPACE           TO   H-STATUSZEILE IN PAR-HIER,
001895                                  H-STATUSZEILE IN PAR-ALLE.
001900
001910*    Steuerungskennzeichen prüfen und auswerten
001920     IF M005-01-2306 = "???" THEN
001930*       Hilfe gewählt
001940        MOVE    K-DIESER-DIALOG TO DIALOG-ALT IN PAR-HIER
001950        MOVE    K-HILFE-2       TO HILFE-NR   IN PAR-HIER
001960        CALL    "P12-3-2"       USING PAR-HIER
001970        MOVE    K-DIESER-DIALOG TO    M005-01-2306
001980        DISPLAY SPACE           UPON  CRT
001990     ELSE
002000        IF M005-01-2306 NOT = K-DIESER-DIALOG THEN
002010*          Einen anderen Dialog gewählt
002020           MOVE M005-01-2306 TO DIALOG-NEU IN PAR-ALLE
002030           MOVE "J"          TO S-FERTIG
002040        ELSE
002050*          gleicher Dialog; Eingabe prüfen
002060           PERFORM BEG-PLAUSI-2 THRU BEG-PLAUSI-2-END.
002070
002080*-----------------------------------------------------------
002090* Die Eingabe auf ihre Richtigkeit prüfen
002100*-----------------------------------------------------------
002110 BEG-PLAUSI-2.
002120*    alles als falsch annehmen
002130     MOVE "N" TO S-OK.
002140     MOVE  2  TO H-MASKE-NR.
002150
002160     IF M005-01-2062 NOT = "J" AND
002170        M005-01-2062 NOT = "N" THEN
002180*         Eingabe nicht "J" und nicht "N"
002190          MOVE 8         TO    H-STATUSNUMMER IN PAR-HIER
002200          CALL "P12-3-3" USING PAR-HIER
002210          GO TO BEG-PLAUSI-2-END.
002220
002230     IF M005-01-2062 = "N" THEN
002240*       Daten werden nicht gelöscht
002250        MOVE SPACE TO H-STATUSZEILE IN PAR-HIER
002260        MOVE "J"   TO S-OK
002270        MOVE  1    TO H-MASKE-NR
002280        GO TO BEG-PLAUSI-2-END.
002290
002300     IF S06-BESTAND > ZERO THEN
002310*       Bestand ist > 0; Fehler
002320        MOVE 6         TO    H-STATUSNUMMER IN PAR-HIER
002330        CALL "P12-3-3" USING PAR-HIER
002340        GO TO BEG-PLAUSI-2-END.
002350
002360*    Datensatz löschen
002370     MOVE   M005-00-0731 TO S06-ARTIKEL-KENN
002380     DELETE D06-ARTIKEL  RECORD INVALID KEY
002390*           Schreibfehler
002400            MOVE 7         TO    H-STATUSNUMMER IN PAR-HIER
002410            CALL "P12-3-3" USING PAR-HIER
002420            GO TO BEG-PLAUSI-2-END.
002430
002440*    alles OK
002450     MOVE 3         TO    H-STATUSNUMMER IN PAR-HIER.
002460     CALL "P12-3-4" USING PAR-HIER.
002470     MOVE "J"       TO    S-OK.
002480     MOVE 1         TO    H-MASKE-NR.
002490 BEG-PLAUSI-2-END.
002500     EXIT.
