000010 IDENTIFICATION DIVISION.
000020 PROGRAM-ID. P12-3-13.
000030*
000040* Abgang von einzelnen Lagerartikeln
000050* Entspricht Steuerungskennzeichen: 320
000060*
000070 ENVIRONMENT DIVISION.
000080 CONFIGURATION SECTION.
000090 SOURCE-COMPUTER. IBM-PC.
000100 OBJECT-COMPUTER. IBM-PC.
000110 SPECIAL-NAMES.
000120     DECIMAL-POINT IS COMMA.
000130 INPUT-OUTPUT SECTION.
000140 FILE-CONTROL.
000150     COPY D05.
000160     COPY D06.
000170
000180 DATA DIVISION.
000190 FILE SECTION.
000200*    Datei D05-ABGANG
000210     COPY FD-D05.
000220     COPY S05.
000230
000240*    Datei D06-ARTIKEL
000250     COPY FD-D06.
000260     COPY S06.
000270
000280 WORKING-STORAGE SECTION.
000290*    Maskenbeschreibungen
000300     COPY "M012.DDS".
000310     COPY "M014.DDS".
000320
000330*    Bereich zum Aufruf weiterer Unterprogramme
000340     COPY PAR-ALLE REPLACING PAR-ALLE BY PAR-HIER.
000350
000360*    Schalter ob Dialog fertig
000370 01  S-FERTIG                PIC X     VALUE "N".
000380     88 SB-FERTIG                      VALUE "J".
000390
000400*    Schalter ob Eingabe in der Maske OK
000410 01  S-OK                    PIC X     VALUE "N".
000420     88 SB-OK                          VALUE "J".
000430
000440*    Dialog- und Hilfebereichskennung
000450 01  K-DIESER-DIALOG         PIC X(03) VALUE "320".
000460 01  K-HILFE-1               PIC X(04) VALUE "3201".
000470 01  K-HILFE-2               PIC X(04) VALUE "3202".
000480
000490*    Maskenfolgenummer
000500 01  H-MASKE-NR              PIC 9.
000510
000520 LINKAGE SECTION.
000530     COPY PAR-ALLE.
000540
000550************************************************************
000560* Dialog: Abgang von Lagerartikeln
000570************************************************************
000580 PROCEDURE DIVISION USING PAR-ALLE.
000590 BEGINN SECTION.
000600 BEG-ANFANG.
000610     OPEN    I-O             D06-ARTIKEL.
000620     OPEN    I-O             D05-ABGANG.
000630     MOVE    PAR-ALLE        TO    PAR-HIER.
000640     MOVE    1               TO    H-MASKE-NR.
000650     MOVE    "N"             TO    S-FERTIG.
000660     PERFORM BEG-VERARBEITEN THRU BEG-VERARB-END
000670             UNTIL SB-FERTIG.
000680     CLOSE   D06-ARTIKEL, D05-ABGANG.
000690 BEG-AUSGANG.
000700     EXIT PROGRAM.
000710
000720*-----------------------------------------------------------
000730* Die einzelnen Masken auswählen.
000740*-----------------------------------------------------------
000750 BEG-VERARBEITEN.
000760     GO TO BEG-MASKE-1, BEG-MASKE-2
000770           DEPENDING H-MASKE-NR.
000780 BEG-MASKE-1.
000790     PERFORM BEG-VERARB-1.
000800     GO TO   BEG-VERARB-END.
000810 BEG-MASKE-2.
000820     PERFORM BEG-VERARB-2.
000830     GO TO   BEG-VERARB-END.
000840 BEG-VERARB-END.
000850     EXIT.
000860
000870*-----------------------------------------------------------
000880* Die Maskenfelder initialisieren und die Maske
000890* so lange ausgeben, bis die Eingaben OK sind.
000900*-----------------------------------------------------------
000910 BEG-VERARB-1.
000920*    Maskenfelder initialisieren
000930     DISPLAY SPACE            UPON CRT.
000940     MOVE    H-DATUM-AKTUELL  IN PAR-ALLE TO M012-00-0173.
000950     MOVE    DIALOG-ALT       IN PAR-ALLE TO M012-00-0205.
000960     MOVE    H-UNTERTITEL     IN PAR-ALLE TO M012-00-0213.
000970     MOVE    SPACE                        TO M012-01-0730.
000980     MOVE    K-DIESER-DIALOG              TO M012-01-2306.
000990
001000*    Die einzelnen Masken verarbeiten
001010     MOVE    "N"                TO    S-OK
001020     PERFORM BEG-MASKE-1-EINZEL UNTIL SB-FERTIG OR SB-OK.
001030
001040*-----------------------------------------------------------
001050* Die Maske ausgeben und die Eingabe lesen.
001060* Es wird geprüft, ob die Hilfe oder ein anderer
001070* als dieser Dialog gewählt wurde.
001080*-----------------------------------------------------------
001090 BEG-MASKE-1-EINZEL.
001100*    Maske anzeigen und lesen
001110     MOVE    H-STATUSZEILE   IN   PAR-HIER TO M012-00-2401.
001120     DISPLAY M012-00         UPON CRT.
001130     ACCEPT  M012-01         FROM CRT.
001140     MOVE    SPACE           TO   H-STATUSZEILE IN PAR-HIER,
001145                                  H-STATUSZEILE IN PAR-ALLE.
001150
001160*    Steuerungskennzeichen prüfen und auswerten
001170     IF M012-01-2306 = "???" THEN
001180*       Hilfe gewählt
001190        MOVE    K-DIESER-DIALOG TO DIALOG-ALT IN PAR-HIER
001200        MOVE    K-HILFE-1       TO HILFE-NR   IN PAR-HIER
001210        CALL    "P12-3-2"       USING PAR-HIER
001220        MOVE    K-DIESER-DIALOG TO    M012-01-2306
001230        DISPLAY SPACE           UPON  CRT
001240     ELSE
001250        IF M012-01-2306 NOT = K-DIESER-DIALOG THEN
001260*          Einen anderen Dialog gewählt
001270           MOVE M012-01-2306 TO DIALOG-NEU IN PAR-ALLE
001280           MOVE "J"          TO S-FERTIG
001290        ELSE
001300*          gleicher Dialog; Eingabe prüfen
001310           PERFORM BEG-PLAUSI-1 THRU BEG-PLAUSI-1-END.
001320
001330*-----------------------------------------------------------
001340* Die Eingabe auf ihre Richtigkeit prüfen
001350*-----------------------------------------------------------
001360 BEG-PLAUSI-1.
001370*    alles als falsch annehmen
001380     MOVE "N" TO S-OK.
001390     MOVE  1  TO H-MASKE-NR.
001400
001410     IF M012-01-0730 = SPACE THEN
001420*       Schlüsselfeld ist leer; Fehler
001430        MOVE 21        TO    H-STATUSNUMMER IN PAR-HIER
001440        CALL "P12-3-3" USING PAR-HIER
001450        GO TO BEG-PLAUSI-1-END.
001460
001470*    Datensatz füllen und lesen
001480     MOVE M012-01-0730 TO S05-ABGANGS-KENN.
001490     READ D05-ABGANG INVALID KEY
001500*                    Satz nicht vorhanden; Fehler
001510                     MOVE 22 TO H-STATUSNUMMER IN PAR-HIER
001520                     CALL "P12-3-3" USING PAR-HIER
001530                     GO TO BEG-PLAUSI-1-END.
001540
001550     IF S05-REALER-ABGANG = "J" THEN
001560*       Bereits als Abgang verbucht;
001570*       Entnahme ist erledigt; Fehler
001580        MOVE 23        TO    H-STATUSNUMMER IN PAR-HIER
001590        CALL "P12-3-3" USING PAR-HIER
001600        GO TO BEG-PLAUSI-1-END.
001610
001620*    Artikeldaten lesen
001630     MOVE S05-ARTIKEL-KENN TO S06-ARTIKEL-KENN.
001640     READ D06-ARTIKEL INVALID KEY
001650*                     Satz nicht vorhanden; Fehler
001660                      MOVE 4 TO H-STATUSNUMMER IN PAR-HIER
001670                      CALL "P12-3-3" USING PAR-HIER
001680                      GO TO BEG-PLAUSI-1-END.
001690
001700*    alles OK
001710     MOVE "J" TO S-OK.
001720     MOVE  2  TO H-MASKE-NR.
001730 BEG-PLAUSI-1-END.
001740     EXIT.
001750
001760*-----------------------------------------------------------
001770* Die Maskenfelder initialisieren und die Maske
001780* so lange ausgeben, bis die Eingaben OK sind.
001790*-----------------------------------------------------------
001800 BEG-VERARB-2.
001810*    Maskenfelder initialisieren
001820     DISPLAY SPACE            UPON CRT.
001830     MOVE    H-DATUM-AKTUELL  IN PAR-ALLE TO M014-00-0173.
001840     MOVE    DIALOG-ALT       IN PAR-ALLE TO M014-00-0205.
001850     MOVE    H-UNTERTITEL     IN PAR-ALLE TO M014-00-0213.
001860     MOVE    S06-ARTIKEL-KENN             TO M014-00-0731.
001870     MOVE    S06-ARTIKEL-BEZ              TO M014-00-0831.
001880     MOVE    S05-ABGANGS-KENN             TO M014-00-1031.
001890     MOVE    S05-KUNDE                    TO M014-00-1231.
001900     MOVE    S05-ABGANG                   TO M014-00-1331.
001910     MOVE    S05-ABGANG-TAG               TO M014-01-1431.
001920     MOVE    S05-ABGANG-MONAT             TO M014-01-1434.
001930     MOVE    S05-ABGANG-JAHR              TO M014-01-1437.
001940     MOVE    S05-REGAL                    TO M014-00-1631.
001950     MOVE    S05-EBENE                    TO M014-00-1635.
001960     MOVE    S05-FACH                     TO M014-00-1638.
001970     MOVE    K-DIESER-DIALOG              TO M014-01-2306.
001980
001990*    Die einzelnen Masken verarbeiten
002000     MOVE    "N"                TO    S-OK
002010     PERFORM BEG-MASKE-2-EINZEL UNTIL SB-FERTIG OR SB-OK.
002020
002030*-----------------------------------------------------------
002040* Die Maske ausgeben und die Eingabe lesen.
002050* Es wird geprüft, ob die Hilfe oder ein anderer
002060* als dieser Dialog gewählt wurde.
002070*-----------------------------------------------------------
002080 BEG-MASKE-2-EINZEL.
002090*    Maske anzeigen und lesen
002100     MOVE    H-STATUSZEILE   IN   PAR-HIER TO M014-00-2401.
002110     DISPLAY M014-00         UPON CRT.
002120     ACCEPT  M014-01         FROM CRT.
002130     MOVE    SPACE           TO   H-STATUSZEILE IN PAR-HIER,
002135                                  H-STATUSZEILE IN PAR-ALLE.
002140
002150*    Steuerungskennzeichen prüfen und auswerten
002160     IF M014-01-2306 = "???" THEN
002170*       Hilfe gewählt
002180        MOVE    K-DIESER-DIALOG TO DIALOG-ALT IN PAR-HIER
002190        MOVE    K-HILFE-2       TO HILFE-NR   IN PAR-HIER
002200        CALL    "P12-3-2"       USING PAR-HIER
002210        MOVE    K-DIESER-DIALOG TO    M014-01-2306
002220        DISPLAY SPACE           UPON  CRT
002230     ELSE
002240        IF M014-01-2306 NOT = K-DIESER-DIALOG THEN
002250*          Einen anderen Dialog gewählt
002260           MOVE M014-01-2306 TO DIALOG-NEU IN PAR-ALLE
002270           MOVE "J"          TO S-FERTIG
002280        ELSE
002290*          gleicher Dialog; Eingabe prüfen
002300           PERFORM BEG-PLAUSI-2 THRU BEG-PLAUSI-2-END.
002310
002320*-----------------------------------------------------------
002330* Die Eingabe auf ihre Richtigkeit prüfen
002340*-----------------------------------------------------------
002350 BEG-PLAUSI-2.
002360*    alles als falsch annehmen
002370     MOVE "N" TO S-OK.
002380     MOVE  2  TO H-MASKE-NR.
002390
002400*    Datensatz Abgang schreiben
002410     MOVE    "J"          TO  S05-REALER-ABGANG.
002420     MOVE    M014-01-1431 TO  S05-ABGANG-TAG.
002430     MOVE    M014-01-1434 TO  S05-ABGANG-MONAT.
002440     MOVE    M014-01-1437 TO  S05-ABGANG-JAHR.
002450     REWRITE S05-SATZ INVALID KEY
002460*                     Schreibfehler
002470                      MOVE 25 TO H-STATUSNUMMER IN PAR-HIER
002480                      CALL "P12-3-3" USING PAR-HIER
002490                      GO TO BEG-PLAUSI-2-END.
002500
002510*    Datensatz des Artikels zurückschreiben
002520     MOVE    DATUM    IN PAR-ALLE TO S06-BESTAND-DATUM.
002530     REWRITE S06-SATZ INVALID KEY
002540*                     Schreibfehler
002550                      MOVE 25 TO H-STATUSNUMMER IN PAR-HIER
002560                      CALL "P12-3-3" USING PAR-HIER
002570                      GO TO BEG-PLAUSI-2-END.
002580
002590*    alles OK
002600     MOVE 5         TO    H-STATUSNUMMER IN PAR-HIER.
002610     CALL "P12-3-4" USING PAR-HIER.
002620     MOVE "J"       TO    S-OK.
002630     MOVE  1        TO    H-MASKE-NR.
002640 BEG-PLAUSI-2-END.
002650     EXIT.
