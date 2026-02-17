000010 IDENTIFICATION DIVISION.
000020 PROGRAM-ID. P12-3-12.
000030*
000040* Entnahme von einzelnen Lagerartikeln
000050* korrigieren.
000060* Entspricht Steuerungskennzeichen: 231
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
000360     COPY "M011.DDS".
000370     COPY "M012.DDS".
000380     COPY "M013.DDS".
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
000520 01  K-DIESER-DIALOG         PIC X(03) VALUE "231".
000530 01  K-HILFE-1               PIC X(04) VALUE "2311".
000540 01  K-HILFE-2               PIC X(04) VALUE "2312".
000550 01  K-HILFE-3               PIC X(04) VALUE "2313".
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
000670*    Lagerort alt
000680 01  H-LAGERORT.
000690     05 H-REGAL              PIC 9(3).
000700     05 H-EBENE              PIC 9(2).
000710     05 H-FACH               PIC 9(2).
000720
000730*    Menge alt
000740 01  H-MENGE-ALT             PIC 9(6).
000750
000760 LINKAGE SECTION.
000770     COPY PAR-ALLE.
000780
000790************************************************************
000800* Dialog: Entnahme von Lagerartikeln korrigieren
000810************************************************************
000820 PROCEDURE DIVISION USING PAR-ALLE.
000830 BEGINN SECTION.
000840 BEG-ANFANG.
000850     OPEN    I-O             D06-ARTIKEL.
000860     OPEN    I-O             D05-ABGANG.
000870     OPEN    I-O             D03-LAGERORT.
000880     MOVE    PAR-ALLE        TO    PAR-HIER.
000890     MOVE    1               TO    H-MASKE-NR.
000900     MOVE    "N"             TO    S-FERTIG.
000910     PERFORM BEG-VERARBEITEN THRU BEG-VERARB-END
000920             UNTIL SB-FERTIG.
000930     CLOSE   D06-ARTIKEL, D05-ABGANG, D03-LAGERORT.
000940 BEG-AUSGANG.
000950     EXIT PROGRAM.
000960
000970*-----------------------------------------------------------
000980* Die einzelnen Masken auswählen.
000990*-----------------------------------------------------------
001000 BEG-VERARBEITEN.
001010     GO TO BEG-MASKE-1, BEG-MASKE-2, BEG-MASKE-3
001020           DEPENDING H-MASKE-NR.
001030 BEG-MASKE-1.
001040     PERFORM BEG-VERARB-1.
001050     GO TO   BEG-VERARB-END.
001060 BEG-MASKE-2.
001070     PERFORM BEG-VERARB-2.
001080     GO TO   BEG-VERARB-END.
001090 BEG-MASKE-3.
001100     PERFORM BEG-VERARB-3.
001110     GO TO   BEG-VERARB-END.
001120 BEG-VERARB-END.
001130     EXIT.
001140
001150*-----------------------------------------------------------
001160* Die Maskenfelder initialisieren und die Maske
001170* so lange ausgeben, bis die Eingaben OK sind.
001180*-----------------------------------------------------------
001190 BEG-VERARB-1.
001200*    Maskenfelder initialisieren
001210     DISPLAY SPACE            UPON CRT.
001220     MOVE    H-DATUM-AKTUELL  IN PAR-ALLE TO M012-00-0173.
001230     MOVE    DIALOG-ALT       IN PAR-ALLE TO M012-00-0205.
001240     MOVE    H-UNTERTITEL     IN PAR-ALLE TO M012-00-0213.
001250     MOVE    SPACE                        TO M012-01-0730.
001260     MOVE    K-DIESER-DIALOG              TO M012-01-2306.
001270
001280*    Die einzelnen Masken verarbeiten
001290     MOVE    "N"                TO    S-OK
001300     PERFORM BEG-MASKE-1-EINZEL UNTIL SB-FERTIG OR SB-OK.
001310
001320*-----------------------------------------------------------
001330* Die Maske ausgeben und die Eingabe lesen.
001340* Es wird geprüft, ob die Hilfe oder ein anderer
001350* als dieser Dialog gewählt wurde.
001360*-----------------------------------------------------------
001370 BEG-MASKE-1-EINZEL.
001380*    Maske anzeigen und lesen
001390     MOVE    H-STATUSZEILE   IN   PAR-HIER TO M012-00-2401.
001400     DISPLAY M012-00         UPON CRT.
001410     ACCEPT  M012-01         FROM CRT.
001420     MOVE    SPACE           TO   H-STATUSZEILE IN PAR-HIER,
001425                                  H-STATUSZEILE IN PAR-ALLE.
001430
001440*    Steuerungskennzeichen prüfen und auswerten
001450     IF M012-01-2306 = "???" THEN
001460*       Hilfe gewählt
001470        MOVE    K-DIESER-DIALOG TO DIALOG-ALT IN PAR-HIER
001480        MOVE    K-HILFE-1       TO HILFE-NR   IN PAR-HIER
001490        CALL    "P12-3-2"       USING PAR-HIER
001500        MOVE    K-DIESER-DIALOG TO    M012-01-2306
001510        DISPLAY SPACE           UPON  CRT
001520     ELSE
001530        IF M012-01-2306 NOT = K-DIESER-DIALOG THEN
001540*          Einen anderen Dialog gewählt
001550           MOVE M012-01-2306 TO DIALOG-NEU IN PAR-ALLE
001560           MOVE "J"          TO S-FERTIG
001570        ELSE
001580*          gleicher Dialog; Eingabe prüfen
001590           PERFORM BEG-PLAUSI-1 THRU BEG-PLAUSI-1-END.
001600
001610*-----------------------------------------------------------
001620* Die Eingabe auf ihre Richtigkeit prüfen
001630*-----------------------------------------------------------
001640 BEG-PLAUSI-1.
001650*    alles als falsch annehmen
001660     MOVE "N" TO S-OK.
001670     MOVE  1  TO H-MASKE-NR.
001680
001690     IF M012-01-0730 = SPACE THEN
001700*       Schlüsselfeld ist leer; Fehler
001710        MOVE 21        TO    H-STATUSNUMMER IN PAR-HIER
001720        CALL "P12-3-3" USING PAR-HIER
001730        GO TO BEG-PLAUSI-1-END.
001740
001750*    Datensatz füllen und lesen
001760     MOVE M012-01-0730 TO S05-ABGANGS-KENN.
001770     READ D05-ABGANG INVALID KEY
001780*                    Satz nicht vorhanden; Fehler
001790                     MOVE 22 TO H-STATUSNUMMER IN PAR-HIER
001800                     CALL "P12-3-3" USING PAR-HIER
001810                     GO TO BEG-PLAUSI-1-END.
001820
001830     IF S05-REALER-ABGANG = "J" THEN
001840*       Bereits als Abgang verbucht;
001850*       Entnahme ist erledigt; Fehler
001860        MOVE 23        TO    H-STATUSNUMMER IN PAR-HIER
001870        CALL "P12-3-3" USING PAR-HIER
001880        GO TO BEG-PLAUSI-1-END.
001890
001900*    Alten Lagerort und alte Menge merken
001910     MOVE S05-ORT    TO H-LAGERORT.
001920     MOVE S05-ABGANG TO H-MENGE-ALT.
001930
001940*    Artikeldaten lesen
001950     MOVE S05-ARTIKEL-KENN TO S06-ARTIKEL-KENN.
001960     READ D06-ARTIKEL INVALID KEY
001970*                     Satz nicht vorhanden; Fehler
001980                      MOVE 4 TO H-STATUSNUMMER IN PAR-HIER
001990                      CALL "P12-3-3" USING PAR-HIER
002000                      GO TO BEG-PLAUSI-1-END.
002010
002020*    alles OK
002030     MOVE "J" TO S-OK.
002040     MOVE  2  TO H-MASKE-NR.
002050 BEG-PLAUSI-1-END.
002060     EXIT.
002070
002080*-----------------------------------------------------------
002090* Die Maskenfelder initialisieren und die Maske
002100* so lange ausgeben, bis die Eingaben OK sind.
002110*-----------------------------------------------------------
002120 BEG-VERARB-2.
002130*    Maskenfelder initialisieren
002140     DISPLAY SPACE            UPON CRT.
002150     MOVE    H-DATUM-AKTUELL  IN PAR-ALLE TO M013-00-0173.
002160     MOVE    DIALOG-ALT       IN PAR-ALLE TO M013-00-0205.
002170     MOVE    H-UNTERTITEL     IN PAR-ALLE TO M013-00-0213.
002180     MOVE    S06-ARTIKEL-KENN             TO M013-00-0521.
002190     MOVE    S06-ARTIKEL-BEZ              TO M013-00-0549.
002200     MOVE    S06-MENGEN-KENN              TO M013-00-0621.
002210     MOVE    S06-BESTAND                  TO M013-00-0649.
002220     MOVE    S05-ABGANG                   TO M013-01-0821.
002230     MOVE    S05-ABGANGS-KENN             TO M013-00-0849.
002240     MOVE    S05-KUNDE                    TO M013-01-0921.
002250     MOVE    S05-ABGANG-TAG               TO M013-01-0949.
002260     MOVE    S05-ABGANG-MONAT             TO M013-01-0952.
002270     MOVE    S05-ABGANG-JAHR              TO M013-01-0955.
002280     MOVE    S05-REGAL                    TO M013-00-1049.
002290     MOVE    S05-EBENE                    TO M013-00-1053.
002300     MOVE    S05-FACH                     TO M013-00-1056.
002310     MOVE    K-DIESER-DIALOG              TO M013-01-2306.
002320
002330*    Die ersten M013-MAX-INDEX Lagerorte suchen und
002340*    in die Maskenfelder übertragen
002350     MOVE S06-ARTIKEL-KENN TO S03-ARTIKEL-KENN.
002360     MOVE 1                TO M013-I-INDEX.
002370     MOVE "N"              TO S-D03-EOF.
002380     MOVE SPACE            TO M013-TAB-ZEILEN.
002390     READ D03-LAGERORT KEY IS S03-ARTIKEL-KENN
002400              INVALID  KEY
002410              MOVE 17        TO    H-STATUSNUMMER IN PAR-HIER
002420              CALL "P12-3-3" USING PAR-HIER
002430              MOVE "J"       TO    S-D03-EOF.
002440
002450*    Lfd.Nr. Lagerort vorbesetzen
002460     MOVE 0 TO M013-01-1021.
002470
002480     PERFORM BEG-TAB-FUELLEN UNTIL SB-D03-EOF        OR
002490             S06-ARTIKEL-KENN NOT = S03-ARTIKEL-KENN OR
002500             M013-I-INDEX         > M013-MAX-INDEX.
002510
002520*    Die einzelnen Masken verarbeiten
002530     MOVE    "N"                TO    S-OK
002540     PERFORM BEG-MASKE-2-EINZEL UNTIL SB-FERTIG OR SB-OK.
002550
002560*-----------------------------------------------------------
002570* Die einzelnen Zeilen der Tabelle mit den Lagerorten
002580* füllen.
002590*-----------------------------------------------------------
002600 BEG-TAB-FUELLEN.
002610*    Lfd.Nr. Lagerort vorbesetzen
002620     IF S03-ORT = H-LAGERORT THEN
002630        MOVE M013-I-INDEX TO M013-01-1021.
002640*    Tabelle füllen
002650     MOVE M013-I-INDEX TO M013-00-NR (M013-I-INDEX).
002660     MOVE S03-REGAL    TO M013-00-R  (M013-I-INDEX).
002670     MOVE "/"          TO M013-00-S1 (M013-I-INDEX).
002680     MOVE S03-EBENE    TO M013-00-E  (M013-I-INDEX).
002690     MOVE "/"          TO M013-00-S2 (M013-I-INDEX).
002700     MOVE S03-FACH     TO M013-00-F  (M013-I-INDEX).
002710     MOVE S03-MENGE    TO M013-00-B  (M013-I-INDEX).
002720     ADD  1            TO M013-I-INDEX.
002730     READ D03-LAGERORT NEXT AT END
002740                       MOVE "J" TO S-D03-EOF.
002750
002760*-----------------------------------------------------------
002770* Die Maske ausgeben und die Eingabe lesen.
002780* Es wird geprüft, ob die Hilfe oder ein anderer
002790* als dieser Dialog gewählt wurde.
002800*-----------------------------------------------------------
002810 BEG-MASKE-2-EINZEL.
002820*    Maske anzeigen und lesen
002830     MOVE    H-STATUSZEILE   IN   PAR-HIER TO M013-00-2401.
002840     DISPLAY M013-00         UPON CRT.
002850     ACCEPT  M013-01         FROM CRT.
002860     MOVE    SPACE           TO   H-STATUSZEILE IN PAR-HIER,
002865                                  H-STATUSZEILE IN PAR-ALLE.
002870
002880*    Steuerungskennzeichen prüfen und auswerten
002890     IF M013-01-2306 = "???" THEN
002900*       Hilfe gewählt
002910        MOVE    K-DIESER-DIALOG TO DIALOG-ALT IN PAR-HIER
002920        MOVE    K-HILFE-2       TO HILFE-NR   IN PAR-HIER
002930        CALL    "P12-3-2"       USING PAR-HIER
002940        MOVE    K-DIESER-DIALOG TO    M013-01-2306
002950        DISPLAY SPACE           UPON  CRT
002960     ELSE
002970        IF M013-01-2306 NOT = K-DIESER-DIALOG THEN
002980*          Einen anderen Dialog gewählt
002990           MOVE M013-01-2306 TO DIALOG-NEU IN PAR-ALLE
003000           MOVE "J"          TO S-FERTIG
003010        ELSE
003020*          gleicher Dialog; Eingabe prüfen
003030           PERFORM BEG-PLAUSI-2 THRU BEG-PLAUSI-2-END.
003040
003050*-----------------------------------------------------------
003060* Die Eingabe auf ihre Richtigkeit prüfen
003070*-----------------------------------------------------------
003080 BEG-PLAUSI-2.
003090*    alles als falsch annehmen
003100     MOVE "N" TO S-OK.
003110     MOVE  2  TO H-MASKE-NR.
003120
003130     MOVE M013-01-0949 TO S05-ABGANG-TAG.
003140     MOVE M013-01-0952 TO S05-ABGANG-MONAT.
003150     MOVE M013-01-0955 TO S05-ABGANG-JAHR.
003160     IF S05-ABGANG-DATUM < DATUM IN PAR-ALLE THEN
003170*       Entnahmedatum in der Vergangenheit; Fehler
003180        MOVE 11        TO    H-STATUSNUMMER IN PAR-HIER
003190        CALL "P12-3-3" USING PAR-HIER
003200        GO TO BEG-PLAUSI-2-END.
003210
003220     IF M013-01-1021 < 1 OR M013-01-1021 NOT < M013-I-INDEX THEN
003230*       Lfd.Nr. Lagerort nicht richtig; Fehler
003240        MOVE 19        TO    H-STATUSNUMMER IN PAR-HIER
003250        CALL "P12-3-3" USING PAR-HIER
003260        GO TO BEG-PLAUSI-2-END.
003270
003280     MOVE M013-01-0821             TO S05-ABGANG.
003290     MOVE M013-00-B (M013-01-1021) TO H-MENGE.
003300     IF H-MENGE < S05-ABGANG THEN
003310*       Entnahmemenge ist größer als Lagerortmenge
003320        MOVE 20        TO    H-STATUSNUMMER IN PAR-HIER
003330        CALL "P12-3-3" USING PAR-HIER
003340        GO TO BEG-PLAUSI-2-END.
003350
003360*    Datensatz für alten Lagerort bearbeiten
003370     MOVE H-LAGERORT TO S03-ORT.
003380     READ D03-LAGERORT INVALID KEY
003390*                      Lesefehler
003400                       MOVE 17 TO H-STATUSNUMMER IN PAR-HIER
003410                       CALL "P12-3-3" USING PAR-HIER
003420                       GO TO BEG-PLAUSI-2-END.
003430     IF S03-ARTIKEL-KENN NOT = M013-00-0521 THEN
003440*       Lagerort bereits durch einen anderen Artikel belegt
003450        MOVE 16 TO H-STATUSNUMMER IN PAR-HIER
003460        CALL "P12-3-3" USING PAR-HIER
003470        GO TO BEG-PLAUSI-2-END.
003480     ADD H-MENGE-ALT TO S03-MENGE.
003490     REWRITE S03-SATZ INVALID KEY
003500*                     Schreibfehler
003510                      MOVE 25 TO H-STATUSNUMMER IN PAR-HIER
003520                      CALL "P12-3-3" USING PAR-HIER
003530                      GO TO BEG-PLAUSI-2-END.
003540
003550*    Datensatz Abgang schreiben
003560     MOVE    M013-00-0521             TO S05-ARTIKEL-KENN.
003570     MOVE    M013-01-0921             TO S05-KUNDE.
003580     MOVE    M013-00-0849             TO S05-ABGANGS-KENN.
003590     MOVE    "N"                      TO S05-REALER-ABGANG.
003600     MOVE    M013-00-R (M013-01-1021) TO S05-REGAL.
003610     MOVE    M013-00-E (M013-01-1021) TO S05-EBENE.
003620     MOVE    M013-00-F (M013-01-1021) TO S05-FACH.
003630     REWRITE S05-SATZ INVALID KEY
003640*                     Schreibfehler
003650                      MOVE 25 TO H-STATUSNUMMER IN PAR-HIER
003660                      CALL "P12-3-3" USING PAR-HIER
003670                      GO TO BEG-PLAUSI-2-END.
003680
003690*    Datensatz Lagerort (neu) zurückschreiben
003700     MOVE S05-ORT TO S03-ORT.
003710     READ D03-LAGERORT INVALID KEY
003720*                      Lesefehler
003730                       MOVE 17 TO H-STATUSNUMMER IN PAR-HIER
003740                       CALL "P12-3-3" USING PAR-HIER
003750                       GO TO BEG-PLAUSI-2-END.
003760     SUBTRACT S05-ABGANG FROM S03-MENGE.
003770     IF S03-MENGE = ZERO THEN
003780*       Lagerort ist leer
003790        MOVE SPACE TO S03-ARTIKEL-KENN.
003800     REWRITE S03-SATZ INVALID KEY
003810*                     Schreibfehler
003820                      MOVE 25 TO H-STATUSNUMMER IN PAR-HIER
003830                      CALL "P12-3-3" USING PAR-HIER
003840                      GO TO BEG-PLAUSI-2-END.
003850
003860*    Datensatz des Artikels zurückschreiben
003870     ADD      H-MENGE-ALT       TO   S06-BESTAND.
003880     SUBTRACT S05-ABGANG        FROM S06-BESTAND.
003890     SUBTRACT H-MENGE-ALT       FROM S06-VERBRAUCH.
003900     ADD      S05-ABGANG        TO   S06-VERBRAUCH.
003910     MOVE     DATUM IN PAR-ALLE TO   S06-BESTAND-DATUM.
003920     REWRITE  S06-SATZ INVALID KEY
003930*                      Schreibfehler
003940                       MOVE 25 TO H-STATUSNUMMER IN PAR-HIER
003950                       CALL "P12-3-3" USING PAR-HIER
003960                       GO TO BEG-PLAUSI-2-END.
003970
003980     MOVE 1 TO H-MASKE-NR.
003990     IF S06-BESTAND < S06-MIN-BESTAND THEN
004000*       Mindesbestand ist unterschritten
004010        MOVE 3 TO H-MASKE-NR.
004020
004030*    alles OK
004040     MOVE 2         TO    H-STATUSNUMMER IN PAR-HIER.
004050     CALL "P12-3-4" USING PAR-HIER.
004060     MOVE "J"       TO    S-OK.
004070 BEG-PLAUSI-2-END.
004080     EXIT.
004090
004100*-----------------------------------------------------------
004110* Die Maskenfelder initialisieren und die Maske
004120* so lange ausgeben, bis die Eingaben OK sind.
004130*-----------------------------------------------------------
004140 BEG-VERARB-3.
004150*    Maskenfelder initialisieren
004160     DISPLAY SPACE            UPON CRT.
004170     MOVE    H-DATUM-AKTUELL  IN PAR-ALLE TO M011-00-0173.
004180     MOVE    DIALOG-ALT       IN PAR-ALLE TO M011-00-0205.
004190     MOVE    H-UNTERTITEL     IN PAR-ALLE TO M011-00-0213.
004200     MOVE    S06-ARTIKEL-KENN             TO M011-00-1236.
004210     MOVE    S06-ARTIKEL-BEZ              TO M011-00-1336.
004220     MOVE    K-DIESER-DIALOG              TO M011-01-2306.
004230
004240*    Die einzelnen Masken verarbeiten
004250     MOVE    "N"                TO    S-OK
004260     PERFORM BEG-MASKE-3-EINZEL UNTIL SB-FERTIG OR SB-OK.
004270
004280*-----------------------------------------------------------
004290* Die Maske ausgeben und die Eingabe lesen.
004300* Es wird geprüft, ob die Hilfe oder ein anderer
004310* als dieser Dialog gewählt wurde.
004320*-----------------------------------------------------------
004330 BEG-MASKE-3-EINZEL.
004340*    Maske anzeigen und lesen
004350     MOVE    H-STATUSZEILE   IN   PAR-HIER TO M011-00-2401.
004360     DISPLAY M011-00         UPON CRT.
004370     ACCEPT  M011-01         FROM CRT.
004380     MOVE    SPACE           TO   H-STATUSZEILE IN PAR-HIER,
004385                                  H-STATUSZEILE IN PAR-ALLE.
004390
004400*    Steuerungskennzeichen prüfen und auswerten
004410     IF M011-01-2306 = "???" THEN
004420*       Hilfe gewählt
004430        MOVE    K-DIESER-DIALOG TO DIALOG-ALT IN PAR-HIER
004440        MOVE    K-HILFE-3       TO HILFE-NR   IN PAR-HIER
004450        CALL    "P12-3-2"       USING PAR-HIER
004460        MOVE    K-DIESER-DIALOG TO    M011-01-2306
004470        DISPLAY SPACE           UPON  CRT
004480     ELSE
004490        IF M011-01-2306 NOT = K-DIESER-DIALOG THEN
004500*          Einen anderen Dialog gewählt
004510           MOVE M011-01-2306 TO DIALOG-NEU IN PAR-ALLE
004520           MOVE "J"          TO S-FERTIG
004530        ELSE
004540*          gleicher Dialog; Eingabe prüfen
004550           PERFORM BEG-PLAUSI-3.
004560
004570*-----------------------------------------------------------
004580* Die Eingabe auf ihre Richtigkeit prüfen
004590*-----------------------------------------------------------
004600 BEG-PLAUSI-3.
004610*    alles OK
004620     MOVE "J" TO S-OK.
004630     MOVE  1  TO H-MASKE-NR.
