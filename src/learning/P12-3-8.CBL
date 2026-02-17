000010 IDENTIFICATION DIVISION.
000020 PROGRAM-ID. P12-3-8.
000030*
000040* Bestellung von einzelnen Lagerartikeln
000050* durchführen.
000060* Entspricht Steuerungskennzeichen: 220
000070*
000080 ENVIRONMENT DIVISION.
000090 CONFIGURATION SECTION.
000100 SOURCE-COMPUTER. IBM-PC.
000110 OBJECT-COMPUTER. IBM-PC.
000120 SPECIAL-NAMES.
000130     DECIMAL-POINT IS COMMA.
000140 INPUT-OUTPUT SECTION.
000150 FILE-CONTROL.
000160     COPY D04.
000170     COPY D06.
000180
000190 DATA DIVISION.
000200 FILE SECTION.
000210*    Datei D04-ZUGANG
000220     COPY FD-D04.
000230     COPY S04.
000240
000250*    Datei D06-ARTIKEL
000260     COPY FD-D06.
000270     COPY S06.
000280
000290 WORKING-STORAGE SECTION.
000300*    Maskenbeschreibungen
000310     COPY "M003.DDS".
000320     COPY "M006.DDS".
000330
000340*    Bereich zum Aufruf weiterer Unterprogramme
000350     COPY PAR-ALLE REPLACING PAR-ALLE BY PAR-HIER.
000360
000370*    Schalter ob Dialog fertig
000380 01  S-FERTIG                PIC X     VALUE "N".
000390     88 SB-FERTIG                      VALUE "J".
000400
000410*    Schalter ob Eingabe in der Maske OK
000420 01  S-OK                    PIC X     VALUE "N".
000430     88 SB-OK                          VALUE "J".
000440
000450*    Dialog- und Hilfebereichskennung
000460 01  K-DIESER-DIALOG         PIC X(03) VALUE "220".
000470 01  K-HILFE-1               PIC X(04) VALUE "2201".
000480 01  K-HILFE-2               PIC X(04) VALUE "2202".
000490
000500*    Maskenfolgenummer
000510 01  H-MASKE-NR              PIC 9.
000520
000530 LINKAGE SECTION.
000540     COPY PAR-ALLE.
000550
000560************************************************************
000570* Dialog: Bestellung von Lagerartikeln
000580************************************************************
000590 PROCEDURE DIVISION USING PAR-ALLE.
000600 BEGINN SECTION.
000610 BEG-ANFANG.
000620     OPEN    INPUT           D06-ARTIKEL.
000630     OPEN    I-O             D04-ZUGANG.
000640     MOVE    PAR-ALLE        TO    PAR-HIER.
000650     MOVE    1               TO    H-MASKE-NR.
000660     MOVE    "N"             TO    S-FERTIG.
000670     PERFORM BEG-VERARBEITEN THRU BEG-VERARB-END
000680             UNTIL SB-FERTIG.
000690     CLOSE   D06-ARTIKEL, D04-ZUGANG.
000700 BEG-AUSGANG.
000710     EXIT PROGRAM.
000720
000730*-----------------------------------------------------------
000740* Die einzelnen Masken auswählen.
000750*-----------------------------------------------------------
000760 BEG-VERARBEITEN.
000770     GO TO BEG-MASKE-1, BEG-MASKE-2
000780           DEPENDING H-MASKE-NR.
000790 BEG-MASKE-1.
000800     PERFORM BEG-VERARB-1.
000810     GO TO   BEG-VERARB-END.
000820 BEG-MASKE-2.
000830     PERFORM BEG-VERARB-2.
000840     GO TO   BEG-VERARB-END.
000850 BEG-VERARB-END.
000860     EXIT.
000870
000880*-----------------------------------------------------------
000890* Die Maskenfelder initialisieren und die Maske
000900* so lange ausgeben, bis die Eingaben OK sind.
000910*-----------------------------------------------------------
000920 BEG-VERARB-1.
000930*    Maskenfelder initialisieren
000940     DISPLAY SPACE            UPON CRT.
000950     MOVE    H-DATUM-AKTUELL  IN PAR-ALLE TO M003-00-0173.
000960     MOVE    DIALOG-ALT       IN PAR-ALLE TO M003-00-0205.
000970     MOVE    H-UNTERTITEL     IN PAR-ALLE TO M003-00-0213.
000980     MOVE    SPACE                        TO M003-01-0731.
000990     MOVE    K-DIESER-DIALOG              TO M003-01-2306.
001000
001010*    Die einzelnen Masken verarbeiten
001020     MOVE    "N"                TO    S-OK
001030     PERFORM BEG-MASKE-1-EINZEL UNTIL SB-FERTIG OR SB-OK.
001040
001050*-----------------------------------------------------------
001060* Die Maske ausgeben und die Eingabe lesen.
001070* Es wird geprüft, ob die Hilfe oder ein anderer
001080* als dieser Dialog gewählt wurde.
001090*-----------------------------------------------------------
001100 BEG-MASKE-1-EINZEL.
001110*    Maske anzeigen und lesen
001120     MOVE    H-STATUSZEILE   IN   PAR-HIER TO M003-00-2401.
001130     DISPLAY M003-00         UPON CRT.
001140     ACCEPT  M003-01         FROM CRT.
001150     MOVE    SPACE           TO   H-STATUSZEILE IN PAR-HIER,
001155                                  H-STATUSZEILE IN PAR-ALLE.
001160
001170*    Steuerungskennzeichen prüfen und auswerten
001180     IF M003-01-2306 = "???" THEN
001190*       Hilfe gewählt
001200        MOVE    K-DIESER-DIALOG TO DIALOG-ALT IN PAR-HIER
001210        MOVE    K-HILFE-1       TO HILFE-NR   IN PAR-HIER
001220        CALL    "P12-3-2"       USING PAR-HIER
001230        MOVE    K-DIESER-DIALOG TO    M003-01-2306
001240        DISPLAY SPACE           UPON  CRT
001250     ELSE
001260        IF M003-01-2306 NOT = K-DIESER-DIALOG THEN
001270*          Einen anderen Dialog gewählt
001280           MOVE M003-01-2306 TO DIALOG-NEU IN PAR-ALLE
001290           MOVE "J"          TO S-FERTIG
001300        ELSE
001310*          gleicher Dialog; Eingabe prüfen
001320           PERFORM BEG-PLAUSI-1.
001330
001340*-----------------------------------------------------------
001350* Die Eingabe auf ihre Richtigkeit prüfen
001360*-----------------------------------------------------------
001370 BEG-PLAUSI-1.
001380*    alles OK annehmen
001390     MOVE "J" TO S-OK.
001400     MOVE  2  TO H-MASKE-NR.
001410
001420     IF M003-01-0731 = SPACE THEN
001430*       Schlüsselfeld ist leer; Fehler
001440        MOVE 2         TO    H-STATUSNUMMER IN PAR-HIER
001450        CALL "P12-3-3" USING PAR-HIER
001460        MOVE "N"       TO    S-OK
001470        MOVE 1         TO    H-MASKE-NR
001480     ELSE
001490*       Datensatz füllen und lesen
001500        MOVE  M003-01-0731 TO S06-ARTIKEL-KENN
001510        READ  D06-ARTIKEL INVALID KEY
001520*                      Satz nicht vorhanden; Fehler
001530                       MOVE 4 TO H-STATUSNUMMER IN PAR-HIER
001540                       CALL "P12-3-3" USING PAR-HIER
001550                       MOVE "N"       TO    S-OK
001560                       MOVE  1        TO    H-MASKE-NR.
001570
001580*-----------------------------------------------------------
001590* Die Maskenfelder initialisieren und die Maske
001600* so lange ausgeben, bis die Eingaben OK sind.
001610*-----------------------------------------------------------
001620 BEG-VERARB-2.
001630*    Maskenfelder initialisieren
001640     DISPLAY SPACE            UPON CRT.
001650     MOVE    H-DATUM-AKTUELL  IN PAR-ALLE TO M006-00-0173.
001660     MOVE    DIALOG-ALT       IN PAR-ALLE TO M006-00-0205.
001670     MOVE    H-UNTERTITEL     IN PAR-ALLE TO M006-00-0213.
001680     MOVE    S06-ARTIKEL-KENN             TO M006-00-0733.
001690     MOVE    S06-ARTIKEL-BEZ              TO M006-00-0833.
001700     MOVE    S06-MENGEN-KENN              TO M006-00-1033.
001710     MOVE    S06-MIN-BESTAND              TO M006-00-1233.
001720     MOVE    S06-BESTAND                  TO M006-00-1133.
001730     MOVE    ZEROS                        TO M006-01-1433.
001740     MOVE    SPACE                        TO M006-01-1533.
001750     MOVE    H-AKTUELL-TAG    IN PAR-ALLE TO M006-01-1633.
001760     MOVE    H-AKTUELL-MONAT  IN PAR-ALLE TO M006-01-1636.
001770     MOVE    H-AKTUELL-JAHR   IN PAR-ALLE TO M006-01-1639.
001780     MOVE    SPACE                        TO M006-01-1733.
001790     MOVE    K-DIESER-DIALOG              TO M006-01-2306.
001800
001810*    Die einzelnen Masken verarbeiten
001820     MOVE    "N"                TO    S-OK
001830     PERFORM BEG-MASKE-2-EINZEL UNTIL SB-FERTIG OR SB-OK.
001840
001850*-----------------------------------------------------------
001860* Die Maske ausgeben und die Eingabe lesen.
001870* Es wird geprüft, ob die Hilfe oder ein anderer
001880* als dieser Dialog gewählt wurde.
001890*-----------------------------------------------------------
001900 BEG-MASKE-2-EINZEL.
001910*    Maske anzeigen und lesen
001920     MOVE    H-STATUSZEILE   IN   PAR-HIER TO M006-00-2401.
001930     DISPLAY M006-00         UPON CRT.
001940     ACCEPT  M006-01         FROM CRT.
001950     MOVE    SPACE           TO   H-STATUSZEILE IN PAR-HIER,
001955                                  H-STATUSZEILE IN PAR-ALLE.
001960
001970*    Steuerungskennzeichen prüfen und auswerten
001980     IF M006-01-2306 = "???" THEN
001990*       Hilfe gewählt
002000        MOVE    K-DIESER-DIALOG TO DIALOG-ALT IN PAR-HIER
002010        MOVE    K-HILFE-2       TO HILFE-NR   IN PAR-HIER
002020        CALL    "P12-3-2"       USING PAR-HIER
002030        MOVE    K-DIESER-DIALOG TO    M006-01-2306
002040        DISPLAY SPACE           UPON  CRT
002050     ELSE
002060        IF M006-01-2306 NOT = K-DIESER-DIALOG THEN
002070*          Einen anderen Dialog gewählt
002080           MOVE M006-01-2306 TO DIALOG-NEU IN PAR-ALLE
002090           MOVE "J"          TO S-FERTIG
002100        ELSE
002110*          gleicher Dialog; Eingabe prüfen
002120           PERFORM BEG-PLAUSI-2 THRU BEG-PLAUSI-2-END.
002130
002140*-----------------------------------------------------------
002150* Die Eingabe auf ihre Richtigkeit prüfen
002160*-----------------------------------------------------------
002170 BEG-PLAUSI-2.
002180*    alles als falsch annehmen
002190     MOVE "N" TO S-OK.
002200     MOVE  2  TO H-MASKE-NR.
002210
002220     IF M006-01-1733 = SPACE THEN
002230*       Schlüsselfeld ist leer; Fehler
002240        MOVE 9         TO    H-STATUSNUMMER IN PAR-HIER
002250        CALL "P12-3-3" USING PAR-HIER
002260        MOVE "N"       TO    S-OK
002270        MOVE  2        TO    H-MASKE-NR
002280        GO TO BEG-PLAUSI-2-END.
002290
002300     MOVE M006-01-1433 TO S04-ZUGANG.
002310     IF S04-ZUGANG = ZERO THEN
002320*       Bestellmenge = 0; Fehler
002330        MOVE 10        TO    H-STATUSNUMMER IN PAR-HIER
002340        CALL "P12-3-3" USING PAR-HIER
002350        GO TO BEG-PLAUSI-2-END.
002360
002370     MOVE M006-01-1633 TO S04-ZUGANG-TAG.
002380     MOVE M006-01-1636 TO S04-ZUGANG-MONAT.
002390     MOVE M006-01-1639 TO S04-ZUGANG-JAHR.
002400     IF S04-ZUGANG-DATUM < DATUM IN PAR-ALLE THEN
002410*       Bestelldatum in der Vergangenheit; Fehler
002420        MOVE 11        TO    H-STATUSNUMMER IN PAR-HIER
002430        CALL "P12-3-3" USING PAR-HIER
002440        GO TO BEG-PLAUSI-2-END.
002450
002460*    Datensatz Zugang schreiben
002470     MOVE  M006-00-0733 TO S04-ARTIKEL-KENN.
002480     MOVE  M006-01-1533 TO S04-LIEFERANT.
002490     MOVE  M006-01-1733 TO S04-ZUGANGS-KENN.
002500     MOVE  "N"          TO S04-REALER-ZUGANG.
002510     MOVE  ZEROS        TO S04-ORT.
002520     WRITE S04-SATZ INVALID KEY
002530*                   Schreibfehler
002540                    MOVE 12 TO H-STATUSNUMMER IN PAR-HIER
002550                    CALL "P12-3-3" USING PAR-HIER
002560                    GO TO BEG-PLAUSI-2-END.
002570
002580*    alles OK
002590     MOVE 1         TO    H-STATUSNUMMER IN PAR-HIER.
002600     CALL "P12-3-4" USING PAR-HIER.
002610     MOVE "J"       TO    S-OK.
002620     MOVE 1         TO    H-MASKE-NR.
002630 BEG-PLAUSI-2-END.
002640     EXIT.
