000010 IDENTIFICATION DIVISION.
000020 PROGRAM-ID. P12-3-9.
000030*
000040* Bestellung von einzelnen Lagerartikeln
000050* korrigieren.
000060* Entspricht Steuerungskennzeichen: 232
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
000310     COPY "M007.DDS".
000320     COPY "M008.DDS".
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
000460 01  K-DIESER-DIALOG         PIC X(03) VALUE "232".
000470 01  K-HILFE-1               PIC X(04) VALUE "2321".
000480 01  K-HILFE-2               PIC X(04) VALUE "2322".
000490
000500*    Maskenfolgenummer
000510 01  H-MASKE-NR              PIC 9.
000520
000530 LINKAGE SECTION.
000540     COPY PAR-ALLE.
000550
000560************************************************************
000570* Dialog: Bestellung von Lagerartikeln korrigieren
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
000950     MOVE    H-DATUM-AKTUELL  IN PAR-ALLE TO M007-00-0173.
000960     MOVE    DIALOG-ALT       IN PAR-ALLE TO M007-00-0205.
000970     MOVE    H-UNTERTITEL     IN PAR-ALLE TO M007-00-0213.
000980     MOVE    SPACE                        TO M007-01-0729.
000990     MOVE    K-DIESER-DIALOG              TO M007-01-2306.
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
001120     MOVE    H-STATUSZEILE   IN   PAR-HIER TO M007-00-2401.
001130     DISPLAY M007-00         UPON CRT.
001140     ACCEPT  M007-01         FROM CRT.
001150     MOVE    SPACE           TO   H-STATUSZEILE IN PAR-HIER,
001155                                  H-STATUSZEILE IN PAR-ALLE.
001160
001170*    Steuerungskennzeichen prüfen und auswerten
001180     IF M007-01-2306 = "???" THEN
001190*       Hilfe gewählt
001200        MOVE    K-DIESER-DIALOG TO DIALOG-ALT IN PAR-HIER
001210        MOVE    K-HILFE-1       TO HILFE-NR   IN PAR-HIER
001220        CALL    "P12-3-2"       USING PAR-HIER
001230        MOVE    K-DIESER-DIALOG TO    M007-01-2306
001240        DISPLAY SPACE           UPON  CRT
001250     ELSE
001260        IF M007-01-2306 NOT = K-DIESER-DIALOG THEN
001270*          Einen anderen Dialog gewählt
001280           MOVE M007-01-2306 TO DIALOG-NEU IN PAR-ALLE
001290           MOVE "J"          TO S-FERTIG
001300        ELSE
001310*          gleicher Dialog; Eingabe prüfen
001320           PERFORM BEG-PLAUSI-1 THRU BEG-PLAUSI-1-END.
001330
001340*-----------------------------------------------------------
001350* Die Eingabe auf ihre Richtigkeit prüfen
001360*-----------------------------------------------------------
001370 BEG-PLAUSI-1.
001380*    alles als falsch annehmen
001390     MOVE "N" TO S-OK.
001400     MOVE  1  TO H-MASKE-NR.
001410
001420     IF M007-01-0729 = SPACE THEN
001430*       Schlüsselfeld ist leer; Fehler
001440        MOVE 9         TO    H-STATUSNUMMER IN PAR-HIER
001450        CALL "P12-3-3" USING PAR-HIER
001460        GO TO BEG-PLAUSI-1-END.
001470
001480*    Datensatz füllen und lesen
001490     MOVE M007-01-0729 TO S04-ZUGANGS-KENN.
001500     READ D04-ZUGANG INVALID KEY
001510*                    Satz nicht vorhanden; Fehler
001520                     MOVE 13 TO H-STATUSNUMMER IN PAR-HIER
001530                     CALL "P12-3-3" USING PAR-HIER
001540                     GO TO BEG-PLAUSI-1-END.
001550
001560     IF S04-REALER-ZUGANG = "J" THEN
001570*       Bereits als Zugang verbucht. Bestellung
001580*       ist erledigt; Fehler
001590        MOVE 14        TO    H-STATUSNUMMER IN PAR-HIER
001600        CALL "P12-3-3" USING PAR-HIER
001610        GO TO BEG-PLAUSI-1-END.
001620
001630*    Entsprechende Artikeldaten lesen
001640     MOVE S04-ARTIKEL-KENN TO S06-ARTIKEL-KENN.
001650     READ D06-ARTIKEL INVALID KEY
001660*                     Satz nicht vorhanden; Fehler
001670                      MOVE 4 TO H-STATUSNUMMER IN PAR-HIER
001680                      CALL "P12-3-3" USING PAR-HIER
001690                      GO TO BEG-PLAUSI-1-END.
001700
001710*    alles OK
001720     MOVE "J" TO S-OK.
001730     MOVE  2  TO H-MASKE-NR.
001740 BEG-PLAUSI-1-END.
001750     EXIT.
001760
001770*-----------------------------------------------------------
001780* Die Maskenfelder initialisieren und die Maske
001790* so lange ausgeben, bis die Eingaben OK sind.
001800*-----------------------------------------------------------
001810 BEG-VERARB-2.
001820*    Maskenfelder initialisieren
001830     DISPLAY SPACE            UPON CRT.
001840     MOVE    H-DATUM-AKTUELL  IN PAR-ALLE TO M008-00-0173.
001850     MOVE    DIALOG-ALT       IN PAR-ALLE TO M008-00-0205.
001860     MOVE    H-UNTERTITEL     IN PAR-ALLE TO M008-00-0213.
001870     MOVE    S06-ARTIKEL-KENN             TO M008-00-0733.
001880     MOVE    S06-ARTIKEL-BEZ              TO M008-00-0833.
001890     MOVE    S06-MENGEN-KENN              TO M008-00-1033.
001900     MOVE    S06-MIN-BESTAND              TO M008-00-1233.
001910     MOVE    S06-BESTAND                  TO M008-00-1133.
001920     MOVE    S04-ZUGANG                   TO M008-01-1433.
001930     MOVE    S04-LIEFERANT                TO M008-01-1533.
001940     MOVE    S04-ZUGANG-TAG               TO M008-01-1633.
001950     MOVE    S04-ZUGANG-MONAT             TO M008-01-1636.
001960     MOVE    S04-ZUGANG-JAHR              TO M008-01-1639.
001970     MOVE    S04-ZUGANGS-KENN             TO M008-00-1733.
001980     MOVE    K-DIESER-DIALOG              TO M008-01-2306.
001990
002000*    Die einzelnen Masken verarbeiten
002010     MOVE    "N"                TO    S-OK
002020     PERFORM BEG-MASKE-2-EINZEL UNTIL SB-FERTIG OR SB-OK.
002030
002040*-----------------------------------------------------------
002050* Die Maske ausgeben und die Eingabe lesen.
002060* Es wird geprüft, ob die Hilfe oder ein anderer
002070* als dieser Dialog gewählt wurde.
002080*-----------------------------------------------------------
002090 BEG-MASKE-2-EINZEL.
002100*    Maske anzeigen und lesen
002110     MOVE    H-STATUSZEILE   IN   PAR-HIER TO M008-00-2401.
002120     DISPLAY M008-00         UPON CRT.
002130     ACCEPT  M008-01         FROM CRT.
002140     MOVE    SPACE           TO   H-STATUSZEILE IN PAR-HIER,
002145                                  H-STATUSZEILE IN PAR-ALLE.
002150
002160*    Steuerungskennzeichen prüfen und auswerten
002170     IF M008-01-2306 = "???" THEN
002180*       Hilfe gewählt
002190        MOVE    K-DIESER-DIALOG TO DIALOG-ALT IN PAR-HIER
002200        MOVE    K-HILFE-2       TO HILFE-NR   IN PAR-HIER
002210        CALL    "P12-3-2"       USING PAR-HIER
002220        MOVE    K-DIESER-DIALOG TO    M008-01-2306
002230        DISPLAY SPACE           UPON  CRT
002240     ELSE
002250        IF M008-01-2306 NOT = K-DIESER-DIALOG THEN
002260*          Einen anderen Dialog gewählt
002270           MOVE M008-01-2306 TO DIALOG-NEU IN PAR-ALLE
002280           MOVE "J"          TO S-FERTIG
002290        ELSE
002300*          gleicher Dialog; Eingabe prüfen
002310           PERFORM BEG-PLAUSI-2 THRU BEG-PLAUSI-2-END.
002320
002330*-----------------------------------------------------------
002340* Die Eingabe auf ihre Richtigkeit prüfen
002350*-----------------------------------------------------------
002360 BEG-PLAUSI-2.
002370*    alles als falsch annehmen
002380     MOVE "N" TO S-OK.
002390     MOVE  2  TO H-MASKE-NR.
002400
002410     MOVE M008-01-1433 TO S04-ZUGANG.
002420     MOVE M008-01-1633 TO S04-ZUGANG-TAG.
002430     MOVE M008-01-1636 TO S04-ZUGANG-MONAT.
002440     MOVE M008-01-1639 TO S04-ZUGANG-JAHR.
002450     IF S04-ZUGANG-DATUM < DATUM IN PAR-ALLE THEN
002460*       Bestelldatum in der Vergangenheit; Fehler
002470        MOVE 11        TO    H-STATUSNUMMER IN PAR-HIER
002480        CALL "P12-3-3" USING PAR-HIER
002490        GO TO BEG-PLAUSI-2-END.
002500
002510*    Datensatz Zugang schreiben
002520     MOVE    M008-00-0733 TO S04-ARTIKEL-KENN.
002530     MOVE    M008-01-1533 TO S04-LIEFERANT.
002540     MOVE    M008-00-1733 TO S04-ZUGANGS-KENN.
002550     MOVE    "N"          TO S04-REALER-ZUGANG.
002560     MOVE    ZEROS        TO S04-ORT.
002570     REWRITE S04-SATZ INVALID KEY
002580*                     Schreibfehler
002590                      MOVE 5 TO H-STATUSNUMMER IN PAR-HIER
002600                      CALL "P12-3-3" USING PAR-HIER
002610                      GO TO BEG-PLAUSI-2-END.
002620
002630*    alles OK
002640     MOVE 2         TO    H-STATUSNUMMER IN PAR-HIER.
002650     CALL "P12-3-4" USING PAR-HIER.
002660     MOVE "J"       TO    S-OK.
002670     MOVE 1         TO    H-MASKE-NR.
002680 BEG-PLAUSI-2-END.
002690     EXIT.
