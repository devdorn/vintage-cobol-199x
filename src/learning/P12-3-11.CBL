000010 IDENTIFICATION DIVISION.
000020 PROGRAM-ID. P12-3-11.
000030*
000040* Entnahme von einzelnen Lagerartikeln
000050* durchführen.
000060* Entspricht Steuerungskennzeichen: 210
000070*
000080 ENVIRONMENT DIVISION.
000090 CONFIGURATION SECTION.
000100 SOURCE-COMPUTER. IBM-PC.
000110 OBJECT-COMPUTER. IBM-PC.
000120 SPECIAL-NAMES.
000130     DECIMAL-POINT IS COMMA.
000140 INPUT-OUTPUT SECTION.
000150 FILE-CONTROL.
000160     COPY D03.
000170     COPY D05.
000180     COPY D06.
000190
000200 DATA DIVISION.
000210 FILE SECTION.
000220*    Datei D03-LAGERORT
000230     COPY FD-D03.
000240     COPY S03.
000250
000260*    Datei D05-ABGANG
000270     COPY FD-D05.
000280     COPY S05.
000290
000300*    Datei D06-ARTIKEL
000310     COPY FD-D06.
000320     COPY S06.
000330
000340 WORKING-STORAGE SECTION.
000350*    Maskenbeschreibungen
000360     COPY "M003.DDS".
000370     COPY "M010.DDS".
000380     COPY "M011.DDS".
000390
000400*    Bereich zum Aufruf weiterer Unterprogramme
000410     COPY PAR-ALLE REPLACING PAR-ALLE BY PAR-HIER.
000420
000430*    Schalter ob Dialog fertig
000440 01  S-FERTIG                PIC X     VALUE "N".
000450     88 SB-FERTIG                      VALUE "J".
000460
000470*    Schalter ob Eingabe in der Maske OK
000480 01  S-OK                    PIC X     VALUE "N".
000490     88 SB-OK                          VALUE "J".
000500
000510*    Dialog- und Hilfebereichskennung
000520 01  K-DIESER-DIALOG         PIC X(03) VALUE "210".
000530 01  K-HILFE-1               PIC X(04) VALUE "2101".
000540 01  K-HILFE-2               PIC X(04) VALUE "2102".
000550 01  K-HILFE-3               PIC X(04) VALUE "2103".
000560
000570*    Maskenfolgenummer
000580 01  H-MASKE-NR              PIC 9.
000590
000600*    Schalter ob Ende von D03 erreicht
000610 01  S-D03-EOF               PIC X     VALUE "N".
000620     88 SB-D03-EOF                     VALUE "J".
000630
000640*    zum Rechnen
000650 01  H-MENGE                 PIC 9(6).
000660
000670 LINKAGE SECTION.
000680     COPY PAR-ALLE.
000690
000700************************************************************
000710* Dialog: Entnahme von Lagerartikeln
000720************************************************************
000730 PROCEDURE DIVISION USING PAR-ALLE.
000740 BEGINN SECTION.
000750 BEG-ANFANG.
000760     OPEN    I-O             D06-ARTIKEL.
000770     OPEN    I-O             D05-ABGANG.
000780     OPEN    I-O             D03-LAGERORT.
000790     MOVE    PAR-ALLE        TO    PAR-HIER.
000800     MOVE    1               TO    H-MASKE-NR.
000810     MOVE    "N"             TO    S-FERTIG.
000820     PERFORM BEG-VERARBEITEN THRU BEG-VERARB-END
000830             UNTIL SB-FERTIG.
000840     CLOSE   D06-ARTIKEL, D05-ABGANG, D03-LAGERORT.
000850 BEG-AUSGANG.
000860     EXIT PROGRAM.
000870
000880*-----------------------------------------------------------
000890* Die einzelnen Masken auswählen.
000900*-----------------------------------------------------------
000910 BEG-VERARBEITEN.
000920     GO TO BEG-MASKE-1, BEG-MASKE-2, BEG-MASKE-3
000930           DEPENDING H-MASKE-NR.
000940 BEG-MASKE-1.
000950     PERFORM BEG-VERARB-1.
000960     GO TO   BEG-VERARB-END.
000970 BEG-MASKE-2.
000980     PERFORM BEG-VERARB-2.
000990     GO TO   BEG-VERARB-END.
001000 BEG-MASKE-3.
001010     PERFORM BEG-VERARB-3.
001020     GO TO   BEG-VERARB-END.
001030 BEG-VERARB-END.
001040     EXIT.
001050
001060*-----------------------------------------------------------
001070* Die Maskenfelder initialisieren und die Maske
001080* so lange ausgeben, bis die Eingaben OK sind.
001090*-----------------------------------------------------------
001100 BEG-VERARB-1.
001110*    Maskenfelder initialisieren
001120     DISPLAY SPACE            UPON CRT.
001130     MOVE    H-DATUM-AKTUELL  IN PAR-ALLE TO M003-00-0173.
001140     MOVE    DIALOG-ALT       IN PAR-ALLE TO M003-00-0205.
001150     MOVE    H-UNTERTITEL     IN PAR-ALLE TO M003-00-0213.
001160     MOVE    SPACE                        TO M003-01-0731.
001170     MOVE    K-DIESER-DIALOG              TO M003-01-2306.
001180
001190*    Die einzelnen Masken verarbeiten
001200     MOVE    "N"                TO    S-OK
001210     PERFORM BEG-MASKE-1-EINZEL UNTIL SB-FERTIG OR SB-OK.
001220
001230*-----------------------------------------------------------
001240* Die Maske ausgeben und die Eingabe lesen.
001250* Es wird geprüft, ob die Hilfe oder ein anderer
001260* als dieser Dialog gewählt wurde.
001270*-----------------------------------------------------------
001280 BEG-MASKE-1-EINZEL.
001290*    Maske anzeigen und lesen
001300     MOVE    H-STATUSZEILE   IN   PAR-HIER TO M003-00-2401.
001310     DISPLAY M003-00         UPON CRT.
001320     ACCEPT  M003-01         FROM CRT.
001330     MOVE    SPACE           TO   H-STATUSZEILE IN PAR-HIER,
001335                                  H-STATUSZEILE IN PAR-ALLE.
001340
001350*    Steuerungskennzeichen prüfen und auswerten
001360     IF M003-01-2306 = "???" THEN
001370*       Hilfe gewählt
001380        MOVE    K-DIESER-DIALOG TO DIALOG-ALT IN PAR-HIER
001390        MOVE    K-HILFE-1       TO HILFE-NR   IN PAR-HIER
001400        CALL    "P12-3-2"       USING PAR-HIER
001410        MOVE    K-DIESER-DIALOG TO    M003-01-2306
001420        DISPLAY SPACE           UPON  CRT
001430     ELSE
001440        IF M003-01-2306 NOT = K-DIESER-DIALOG THEN
001450*          Einen anderen Dialog gewählt
001460           MOVE M003-01-2306 TO DIALOG-NEU IN PAR-ALLE
001470           MOVE "J"          TO S-FERTIG
001480        ELSE
001490*          gleicher Dialog; Eingabe prüfen
001500           PERFORM BEG-PLAUSI-1.
001510
001520*-----------------------------------------------------------
001530* Die Eingabe auf ihre Richtigkeit prüfen
001540*-----------------------------------------------------------
001550 BEG-PLAUSI-1.
001560*    alles OK annehmen
001570     MOVE "J" TO S-OK.
001580     MOVE  2  TO H-MASKE-NR.
001590
001600     IF M003-01-0731 = SPACE THEN
001610*       Schlüsselfeld ist leer; Fehler
001620        MOVE 2         TO    H-STATUSNUMMER IN PAR-HIER
001630        CALL "P12-3-3" USING PAR-HIER
001640        MOVE "N"       TO    S-OK
001650        MOVE 1         TO    H-MASKE-NR
001660     ELSE
001670*       Datensatz füllen und lesen
001680        MOVE  M003-01-0731 TO S06-ARTIKEL-KENN
001690        READ  D06-ARTIKEL INVALID KEY
001700*                      Satz nicht vorhanden; Fehler
001710                       MOVE 4 TO H-STATUSNUMMER IN PAR-HIER
001720                       CALL "P12-3-3" USING PAR-HIER
001730                       MOVE "N"       TO    S-OK
001740                       MOVE  1        TO    H-MASKE-NR.
001750
001760*-----------------------------------------------------------
001770* Die Maskenfelder initialisieren und die Maske
001780* so lange ausgeben, bis die Eingaben OK sind.
001790*-----------------------------------------------------------
001800 BEG-VERARB-2.
001810*    Maskenfelder initialisieren
001820     DISPLAY SPACE            UPON CRT.
001830     MOVE    H-DATUM-AKTUELL  IN PAR-ALLE TO M010-00-0173.
001840     MOVE    DIALOG-ALT       IN PAR-ALLE TO M010-00-0205.
001850     MOVE    H-UNTERTITEL     IN PAR-ALLE TO M010-00-0213.
001860     MOVE    S06-ARTIKEL-KENN             TO M010-00-0521.
001870     MOVE    S06-ARTIKEL-BEZ              TO M010-00-0549.
001880     MOVE    S06-MENGEN-KENN              TO M010-00-0621.
001890     MOVE    S06-BESTAND                  TO M010-00-0649.
001900     MOVE    ZEROS                        TO M010-01-0821.
001910     MOVE    SPACE                        TO M010-01-0849.
001920     MOVE    SPACE                        TO M010-01-0921.
001930     MOVE    H-AKTUELL-TAG    IN PAR-ALLE TO M010-01-0949.
001940     MOVE    H-AKTUELL-MONAT  IN PAR-ALLE TO M010-01-0952.
001950     MOVE    H-AKTUELL-JAHR   IN PAR-ALLE TO M010-01-0955.
001960     MOVE    K-DIESER-DIALOG              TO M010-01-2306.
001970
001980*    Die ersten M010-MAX-INDEX Lagerorte suchen und
001990*    in die Maskenfelder übertragen
002000     MOVE S06-ARTIKEL-KENN TO S03-ARTIKEL-KENN.
002010     MOVE 1                TO M010-I-INDEX.
002020     MOVE "N"              TO S-D03-EOF.
002030     MOVE SPACE            TO M010-TAB-ZEILEN.
002040     READ D03-LAGERORT KEY IS S03-ARTIKEL-KENN
002050              INVALID  KEY
002060              MOVE 17        TO    H-STATUSNUMMER IN PAR-HIER
002070              CALL "P12-3-3" USING PAR-HIER
002080              MOVE "J"       TO    S-D03-EOF.
002090
002100     PERFORM BEG-TAB-FUELLEN UNTIL SB-D03-EOF        OR
002110             S06-ARTIKEL-KENN NOT = S03-ARTIKEL-KENN OR
002120             M010-I-INDEX         > M010-MAX-INDEX.
002130
002140*    Lfd.Nr. Lagerort vorbesetzen
002150     IF M010-I-INDEX = 1 THEN
002160        MOVE 0 TO M010-01-1021
002170     ELSE
002180        MOVE 1 TO M010-01-1021.
002190
002200*    Die einzelnen Masken verarbeiten
002210     MOVE    "N"                TO    S-OK
002220     PERFORM BEG-MASKE-2-EINZEL UNTIL SB-FERTIG OR SB-OK.
002230
002240*-----------------------------------------------------------
002250* Die einzelnen Zeilen der Tabelle mit den Lagerorten
002260* füllen.
002270*-----------------------------------------------------------
002280 BEG-TAB-FUELLEN.
002290     MOVE M010-I-INDEX TO M010-00-NR (M010-I-INDEX).
002300     MOVE S03-REGAL    TO M010-00-R  (M010-I-INDEX).
002310     MOVE "/"          TO M010-00-S1 (M010-I-INDEX).
002320     MOVE S03-EBENE    TO M010-00-E  (M010-I-INDEX).
002330     MOVE "/"          TO M010-00-S2 (M010-I-INDEX).
002340     MOVE S03-FACH     TO M010-00-F  (M010-I-INDEX).
002350     MOVE S03-MENGE    TO M010-00-B  (M010-I-INDEX).
002360     ADD  1            TO M010-I-INDEX.
002370     READ D03-LAGERORT NEXT AT END
002380                       MOVE "J" TO S-D03-EOF.
002390
002400*-----------------------------------------------------------
002410* Die Maske ausgeben und die Eingabe lesen.
002420* Es wird geprüft, ob die Hilfe oder ein anderer
002430* als dieser Dialog gewählt wurde.
002440*-----------------------------------------------------------
002450 BEG-MASKE-2-EINZEL.
002460*    Maske anzeigen und lesen
002470     MOVE    H-STATUSZEILE   IN   PAR-HIER TO M010-00-2401.
002480     DISPLAY M010-00         UPON CRT.
002490     ACCEPT  M010-01         FROM CRT.
002500     MOVE    SPACE           TO   H-STATUSZEILE IN PAR-HIER,
002505                                  H-STATUSZEILE IN PAR-ALLE.
002510
002520*    Steuerungskennzeichen prüfen und auswerten
002530     IF M010-01-2306 = "???" THEN
002540*       Hilfe gewählt
002550        MOVE    K-DIESER-DIALOG TO DIALOG-ALT IN PAR-HIER
002560        MOVE    K-HILFE-2       TO HILFE-NR   IN PAR-HIER
002570        CALL    "P12-3-2"       USING PAR-HIER
002580        MOVE    K-DIESER-DIALOG TO    M010-01-2306
002590        DISPLAY SPACE           UPON  CRT
002600     ELSE
002610        IF M010-01-2306 NOT = K-DIESER-DIALOG THEN
002620*          Einen anderen Dialog gewählt
002630           MOVE M010-01-2306 TO DIALOG-NEU IN PAR-ALLE
002640           MOVE "J"          TO S-FERTIG
002650        ELSE
002660*          gleicher Dialog; Eingabe prüfen
002670           PERFORM BEG-PLAUSI-2 THRU BEG-PLAUSI-2-END.
002680
002690*-----------------------------------------------------------
002700* Die Eingabe auf ihre Richtigkeit prüfen
002710*-----------------------------------------------------------
002720 BEG-PLAUSI-2.
002730*    alles als falsch annehmen
002740     MOVE "N" TO S-OK.
002750     MOVE  2  TO H-MASKE-NR.
002760
002770     IF M010-01-0849 = SPACE THEN
002780*       Schlüsselfeld ist leer; Fehler
002790        MOVE 21        TO    H-STATUSNUMMER IN PAR-HIER
002800        CALL "P12-3-3" USING PAR-HIER
002810        GO TO BEG-PLAUSI-2-END.
002820
002830     MOVE M010-01-0821 TO S05-ABGANG.
002840     IF S05-ABGANG = ZERO THEN
002850*       Entnahmemenge = 0; Fehler
002860        MOVE 18        TO    H-STATUSNUMMER IN PAR-HIER
002870        CALL "P12-3-3" USING PAR-HIER
002880        GO TO BEG-PLAUSI-2-END.
002890
002900     MOVE M010-01-0949 TO S05-ABGANG-TAG.
002910     MOVE M010-01-0952 TO S05-ABGANG-MONAT.
002920     MOVE M010-01-0955 TO S05-ABGANG-JAHR.
002930     IF S05-ABGANG-DATUM < DATUM IN PAR-ALLE THEN
002940*       Entnahmedatum in der Vergangenheit; Fehler
002950        MOVE 11        TO    H-STATUSNUMMER IN PAR-HIER
002960        CALL "P12-3-3" USING PAR-HIER
002970        GO TO BEG-PLAUSI-2-END.
002980
002990     IF M010-01-1021 < 1 OR M010-01-1021 NOT < M010-I-INDEX THEN
003000*       Lfd.Nr. Lagerort nicht richtig; Fehler
003010        MOVE 19        TO    H-STATUSNUMMER IN PAR-HIER
003020        CALL "P12-3-3" USING PAR-HIER
003030        GO TO BEG-PLAUSI-2-END.
003040
003050     MOVE M010-00-B (M010-01-1021) TO H-MENGE.
003060     IF H-MENGE < S05-ABGANG THEN
003070*       Entnahmemenge ist größer als Lagerortmenge
003080        MOVE 20        TO    H-STATUSNUMMER IN PAR-HIER
003090        CALL "P12-3-3" USING PAR-HIER
003100        GO TO BEG-PLAUSI-2-END.
003110
003120*    Datensatz Abgang schreiben
003130     MOVE  M010-00-0521             TO S05-ARTIKEL-KENN.
003140     MOVE  M010-01-0921             TO S05-KUNDE.
003150     MOVE  M010-01-0849             TO S05-ABGANGS-KENN.
003160     MOVE  "N"                      TO S05-REALER-ABGANG.
003170     MOVE  M010-00-R (M010-01-1021) TO S05-REGAL.
003180     MOVE  M010-00-E (M010-01-1021) TO S05-EBENE.
003190     MOVE  M010-00-F (M010-01-1021) TO S05-FACH.
003200     WRITE S05-SATZ INVALID KEY
003210*                   Schreibfehler
003220                    MOVE 26 TO H-STATUSNUMMER IN PAR-HIER
003230                    CALL "P12-3-3" USING PAR-HIER
003240                    GO TO BEG-PLAUSI-2-END.
003250
003260*    Datensatz Lagerort zurückschreiben
003270     MOVE S05-ORT TO S03-ORT.
003280     READ D03-LAGERORT INVALID KEY
003290*                      Lesefehler
003300                       MOVE 17 TO H-STATUSNUMMER IN PAR-HIER
003310                       CALL "P12-3-3" USING PAR-HIER
003320                       GO TO BEG-PLAUSI-2-END.
003330     SUBTRACT S05-ABGANG FROM S03-MENGE.
003340     IF S03-MENGE = ZERO THEN
003350*       Lagerort ist leer
003360        MOVE  SPACE TO S03-ARTIKEL-KENN.
003370     REWRITE  S03-SATZ INVALID KEY
003380*                      Schreibfehler
003390                       MOVE 25 TO H-STATUSNUMMER IN PAR-HIER
003400                       CALL "P12-3-3" USING PAR-HIER
003410                       GO TO BEG-PLAUSI-2-END.
003420
003430*    Datensatz des Artikels zurückschreiben
003440     SUBTRACT S05-ABGANG        FROM S06-BESTAND.
003450     ADD      S05-ABGANG        TO   S06-VERBRAUCH.
003460     MOVE     DATUM IN PAR-ALLE TO   S06-BESTAND-DATUM.
003470     REWRITE  S06-SATZ INVALID KEY
003480*                      Schreibfehler
003490                       MOVE 25 TO H-STATUSNUMMER IN PAR-HIER
003500                       CALL "P12-3-3" USING PAR-HIER
003510                       GO TO BEG-PLAUSI-2-END.
003520
003530     MOVE 1 TO H-MASKE-NR.
003540     IF S06-BESTAND < S06-MIN-BESTAND THEN
003550*       Mindestbestand ist unterschritten
003560        MOVE 3 TO H-MASKE-NR.
003570
003580*    alles OK
003590     MOVE 1         TO    H-STATUSNUMMER IN PAR-HIER.
003600     CALL "P12-3-4" USING PAR-HIER.
003610     MOVE "J"       TO    S-OK.
003620 BEG-PLAUSI-2-END.
003630     EXIT.
003640
003650*-----------------------------------------------------------
003660* Die Maskenfelder initialisieren und die Maske
003670* so lange ausgeben, bis die Eingaben OK sind.
003680*-----------------------------------------------------------
003690 BEG-VERARB-3.
003700*    Maskenfelder initialisieren
003710     DISPLAY SPACE            UPON CRT.
003720     MOVE    H-DATUM-AKTUELL  IN PAR-ALLE TO M011-00-0173.
003730     MOVE    DIALOG-ALT       IN PAR-ALLE TO M011-00-0205.
003740     MOVE    H-UNTERTITEL     IN PAR-ALLE TO M011-00-0213.
003750     MOVE    S06-ARTIKEL-KENN             TO M011-00-1236.
003760     MOVE    S06-ARTIKEL-BEZ              TO M011-00-1336.
003770     MOVE    K-DIESER-DIALOG              TO M011-01-2306.
003780
003790*    Die einzelnen Masken verarbeiten
003800     MOVE    "N"                TO    S-OK
003810     PERFORM BEG-MASKE-3-EINZEL UNTIL SB-FERTIG OR SB-OK.
003820
003830*-----------------------------------------------------------
003840* Die Maske ausgeben und die Eingabe lesen.
003850* Es wird geprüft, ob die Hilfe oder ein anderer
003860* als dieser Dialog gewählt wurde.
003870*-----------------------------------------------------------
003880 BEG-MASKE-3-EINZEL.
003890*    Maske anzeigen und lesen
003900     MOVE    H-STATUSZEILE   IN   PAR-HIER TO M011-00-2401.
003910     DISPLAY M011-00         UPON CRT.
003920     ACCEPT  M011-01         FROM CRT.
003930     MOVE    SPACE           TO   H-STATUSZEILE IN PAR-HIER,
003935                                  H-STATUSZEILE IN PAR-ALLE.
003940
003950*    Steuerungskennzeichen prüfen und auswerten
003960     IF M011-01-2306 = "???" THEN
003970*       Hilfe gewählt
003980        MOVE    K-DIESER-DIALOG TO DIALOG-ALT IN PAR-HIER
003990        MOVE    K-HILFE-3       TO HILFE-NR   IN PAR-HIER
004000        CALL    "P12-3-2"       USING PAR-HIER
004010        MOVE    K-DIESER-DIALOG TO    M011-01-2306
004020        DISPLAY SPACE           UPON  CRT
004030     ELSE
004040        IF M011-01-2306 NOT = K-DIESER-DIALOG THEN
004050*          Einen anderen Dialog gewählt
004060           MOVE M011-01-2306 TO DIALOG-NEU IN PAR-ALLE
004070           MOVE "J"          TO S-FERTIG
004080        ELSE
004090*          gleicher Dialog; Eingabe prüfen
004100           PERFORM BEG-PLAUSI-3.
004110
004120*-----------------------------------------------------------
004130* Die Eingabe auf ihre Richtigkeit prüfen
004140*-----------------------------------------------------------
004150 BEG-PLAUSI-3.
004160*    alles OK
004170     MOVE "J" TO S-OK.
004180     MOVE  1  TO H-MASKE-NR.
