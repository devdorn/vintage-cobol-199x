000010 IDENTIFICATION DIVISION.
000020 PROGRAM-ID. P12-3-10.
000030*
000040* Zugang von einzelnen Lagerartikeln.
000050* Entspricht Steuerungskennzeichen: 310
000060*
000070 ENVIRONMENT DIVISION.
000080 CONFIGURATION SECTION.
000090 SOURCE-COMPUTER. IBM-PC.
000100 OBJECT-COMPUTER. IBM-PC.
000110 SPECIAL-NAMES.
000120     DECIMAL-POINT IS COMMA.
000130 INPUT-OUTPUT SECTION.
000140 FILE-CONTROL.
000150     COPY D03.
000160     COPY D04.
000170     COPY D06.
000180
000190 DATA DIVISION.
000200 FILE SECTION.
000210*    Datei D03-LAGERORT
000220     COPY FD-D03.
000230     COPY S03.
000240
000250*    Datei D04-ZUGANG
000260     COPY FD-D04.
000270     COPY S04.
000280
000290*    Datei D06-ARTIKEL
000300     COPY FD-D06.
000310     COPY S06.
000320
000330 WORKING-STORAGE SECTION.
000340*    Maskenbeschreibungen
000350     COPY "M007.DDS".
000360     COPY "M009.DDS".
000370
000380*    Bereich zum Aufruf weiterer Unterprogramme
000390     COPY PAR-ALLE REPLACING PAR-ALLE BY PAR-HIER.
000400
000410*    Schalter ob Dialog fertig
000420 01  S-FERTIG                PIC X     VALUE "N".
000430     88 SB-FERTIG                      VALUE "J".
000440
000450*    Schalter ob Eingabe in der Maske OK
000460 01  S-OK                    PIC X     VALUE "N".
000470     88 SB-OK                          VALUE "J".
000480
000490*    Dialog- und Hilfebereichskennung
000500 01  K-DIESER-DIALOG         PIC X(03) VALUE "310".
000510 01  K-HILFE-1               PIC X(04) VALUE "3101".
000520 01  K-HILFE-2               PIC X(04) VALUE "3102".
000530
000540*    Maskenfolgenummer
000550 01  H-MASKE-NR              PIC 9.
000560
000570*    zum Rechnen
000580 01  H-MENGE                 PIC 9(6).
000590
000600 LINKAGE SECTION.
000610     COPY PAR-ALLE.
000620
000630************************************************************
000640* Dialog: Zugang von Lagerartikeln
000650************************************************************
000660 PROCEDURE DIVISION USING PAR-ALLE.
000670 BEGINN SECTION.
000680 BEG-ANFANG.
000690     OPEN    I-O             D03-LAGERORT.
000700     OPEN    I-O             D04-ZUGANG.
000710     OPEN    I-O             D06-ARTIKEL.
000720     MOVE    PAR-ALLE        TO    PAR-HIER.
000730     MOVE    1               TO    H-MASKE-NR.
000740     MOVE    "N"             TO    S-FERTIG.
000750     PERFORM BEG-VERARBEITEN THRU BEG-VERARB-END
000760             UNTIL SB-FERTIG.
000770     CLOSE   D06-ARTIKEL, D04-ZUGANG, D03-LAGERORT.
000780 BEG-AUSGANG.
000790     EXIT PROGRAM.
000800
000810*-----------------------------------------------------------
000820* Die einzelnen Masken auswählen.
000830*-----------------------------------------------------------
000840 BEG-VERARBEITEN.
000850     GO TO BEG-MASKE-1, BEG-MASKE-2
000860           DEPENDING H-MASKE-NR.
000870 BEG-MASKE-1.
000880     PERFORM BEG-VERARB-1.
000890     GO TO   BEG-VERARB-END.
000900 BEG-MASKE-2.
000910     PERFORM BEG-VERARB-2.
000920     GO TO   BEG-VERARB-END.
000930 BEG-VERARB-END.
000940     EXIT.
000950
000960*-----------------------------------------------------------
000970* Die Maskenfelder initialisieren und die Maske
000980* so lange ausgeben, bis die Eingaben OK sind.
000990*-----------------------------------------------------------
001000 BEG-VERARB-1.
001010*    Maskenfelder initialisieren
001020     DISPLAY SPACE            UPON CRT.
001030     MOVE    H-DATUM-AKTUELL  IN PAR-ALLE TO M007-00-0173.
001040     MOVE    DIALOG-ALT       IN PAR-ALLE TO M007-00-0205.
001050     MOVE    H-UNTERTITEL     IN PAR-ALLE TO M007-00-0213.
001060     MOVE    SPACE                        TO M007-01-0729.
001070     MOVE    K-DIESER-DIALOG              TO M007-01-2306.
001080
001090*    Die einzelnen Masken verarbeiten
001100     MOVE    "N"                TO    S-OK
001110     PERFORM BEG-MASKE-1-EINZEL UNTIL SB-FERTIG OR SB-OK.
001120
001130*-----------------------------------------------------------
001140* Die Maske ausgeben und die Eingabe lesen.
001150* Es wird geprüft, ob die Hilfe oder ein anderer
001160* als dieser Dialog gewählt wurde.
001170*-----------------------------------------------------------
001180 BEG-MASKE-1-EINZEL.
001190*    Maske anzeigen und lesen
001200     MOVE    H-STATUSZEILE   IN   PAR-HIER TO M007-00-2401.
001210     DISPLAY M007-00         UPON CRT.
001220     ACCEPT  M007-01         FROM CRT.
001230     MOVE    SPACE           TO   H-STATUSZEILE IN PAR-HIER,
001235                                  H-STATUSZEILE IN PAR-ALLE.
001240
001250*    Steuerungskennzeichen prüfen und auswerten
001260     IF M007-01-2306 = "???" THEN
001270*       Hilfe gewählt
001280        MOVE    K-DIESER-DIALOG TO DIALOG-ALT IN PAR-HIER
001290        MOVE    K-HILFE-1       TO HILFE-NR   IN PAR-HIER
001300        CALL    "P12-3-2"       USING PAR-HIER
001310        MOVE    K-DIESER-DIALOG TO    M007-01-2306
001320        DISPLAY SPACE           UPON  CRT
001330     ELSE
001340        IF M007-01-2306 NOT = K-DIESER-DIALOG THEN
001350*          Einen anderen Dialog gewählt
001360           MOVE M007-01-2306 TO DIALOG-NEU IN PAR-ALLE
001370           MOVE "J"          TO S-FERTIG
001380        ELSE
001390*          gleicher Dialog; Eingabe prüfen
001400           PERFORM BEG-PLAUSI-1 THRU BEG-PLAUSI-1-END.
001410
001420*-----------------------------------------------------------
001430* Die Eingabe auf ihre Richtigkeit prüfen
001440*-----------------------------------------------------------
001450 BEG-PLAUSI-1.
001460*    alles als falsch annehmen
001470     MOVE "N" TO S-OK.
001480     MOVE  1  TO H-MASKE-NR.
001490
001500     IF M007-01-0729 = SPACE THEN
001510*       Schlüsselfeld ist leer; Fehler
001520        MOVE 9         TO    H-STATUSNUMMER IN PAR-HIER
001530        CALL "P12-3-3" USING PAR-HIER
001540        GO TO BEG-PLAUSI-1-END.
001550
001560*    Datensatz füllen und lesen
001570     MOVE  M007-01-0729 TO S04-ZUGANGS-KENN.
001580     READ  D04-ZUGANG INVALID KEY
001590*                     Satz nicht vorhanden; Fehler
001600                      MOVE 13 TO H-STATUSNUMMER IN PAR-HIER
001610                      CALL "P12-3-3" USING PAR-HIER
001620                      GO TO BEG-PLAUSI-1-END.
001630
001640     IF S04-REALER-ZUGANG = "J" THEN
001650*       Bereits als Zugang verbucht. Bestellung
001660*       ist erledigt; Fehler
001670        MOVE 14        TO    H-STATUSNUMMER IN PAR-HIER
001680        CALL "P12-3-3" USING PAR-HIER
001690        GO TO BEG-PLAUSI-1-END.
001700
001710*    Entsprechende Artikeldaten lesen
001720     MOVE  S04-ARTIKEL-KENN TO S06-ARTIKEL-KENN.
001730     READ  D06-ARTIKEL INVALID KEY
001740*                      Satz nicht vorhanden; Fehler
001750                       MOVE 4 TO H-STATUSNUMMER IN PAR-HIER
001760                       CALL "P12-3-3" USING PAR-HIER
001770                       GO TO BEG-PLAUSI-1-END.
001780
001790*    alles OK
001800     MOVE "J" TO S-OK.
001810     MOVE  2  TO H-MASKE-NR.
001820 BEG-PLAUSI-1-END.
001830     EXIT.
001840
001850*-----------------------------------------------------------
001860* Die Maskenfelder initialisieren und die Maske
001870* so lange ausgeben, bis die Eingaben OK sind.
001880*-----------------------------------------------------------
001890 BEG-VERARB-2.
001900*    Maskenfelder initialisieren
001910     DISPLAY SPACE            UPON CRT.
001920     MOVE    H-DATUM-AKTUELL  IN PAR-ALLE TO M009-00-0173.
001930     MOVE    DIALOG-ALT       IN PAR-ALLE TO M009-00-0205.
001940     MOVE    H-UNTERTITEL     IN PAR-ALLE TO M009-00-0213.
001950     MOVE    S06-ARTIKEL-KENN             TO M009-00-0733.
001960     MOVE    S06-ARTIKEL-BEZ              TO M009-00-0833.
001970     MOVE    S06-MENGEN-KENN              TO M009-00-1033.
001980     MOVE    S06-MIN-BESTAND              TO M009-00-1233.
001990     MOVE    S06-BESTAND                  TO M009-00-1133.
002000     MOVE    S04-ZUGANG                   TO M009-01-1433.
002010     MOVE    S04-LIEFERANT                TO M009-01-1533.
002020     MOVE    S04-ZUGANG-TAG               TO M009-01-1633.
002030     MOVE    S04-ZUGANG-MONAT             TO M009-01-1636.
002040     MOVE    S04-ZUGANG-JAHR              TO M009-01-1639.
002050     MOVE    S04-ZUGANGS-KENN             TO M009-00-1733.
002060     MOVE    ZERO                         TO M009-01-1921.
002070     MOVE    ZERO                         TO M009-01-1935.
002080     MOVE    ZERO                         TO M009-01-1947.
002090     MOVE    K-DIESER-DIALOG              TO M009-01-2306.
002100
002110*    Die einzelnen Masken verarbeiten
002120     MOVE    "N"                TO    S-OK
002130     PERFORM BEG-MASKE-2-EINZEL UNTIL SB-FERTIG OR SB-OK.
002140
002150*-----------------------------------------------------------
002160* Die Maske ausgeben und die Eingabe lesen.
002170* Es wird geprüft, ob die Hilfe oder ein anderer
002180* als dieser Dialog gewählt wurde.
002190*-----------------------------------------------------------
002200 BEG-MASKE-2-EINZEL.
002210*    Maske anzeigen und lesen
002220     MOVE    H-STATUSZEILE IN   PAR-HIER TO M009-00-2401.
002230     DISPLAY M009-00       UPON CRT.
002240     ACCEPT  M009-01       FROM CRT.
002250     MOVE    SPACE         TO   H-STATUSZEILE IN PAR-HIER,
002255                                H-STATUSZEILE IN PAR-ALLE.
002260
002270*    Steuerungskennzeichen prüfen und auswerten
002280     IF M009-01-2306 = "???" THEN
002290*       Hilfe gewählt
002300        MOVE    K-DIESER-DIALOG TO DIALOG-ALT IN PAR-HIER
002310        MOVE    K-HILFE-2       TO HILFE-NR   IN PAR-HIER
002320        CALL    "P12-3-2"       USING PAR-HIER
002330        MOVE    K-DIESER-DIALOG TO    M009-01-2306
002340        DISPLAY SPACE           UPON  CRT
002350     ELSE
002360        IF M009-01-2306 NOT = K-DIESER-DIALOG THEN
002370*          Einen anderen Dialog gewählt
002380           MOVE M009-01-2306 TO DIALOG-NEU IN PAR-ALLE
002390           MOVE "J"          TO S-FERTIG
002400        ELSE
002410*          gleicher Dialog; Eingabe prüfen
002420           PERFORM BEG-PLAUSI-2 THRU BEG-PLAUSI-2-END.
002430
002440*-----------------------------------------------------------
002450* Die Eingabe auf ihre Richtigkeit prüfen
002460*-----------------------------------------------------------
002470 BEG-PLAUSI-2.
002480*    alles als falsch annehmen
002490     MOVE "N"       TO    S-OK.
002500     MOVE  2        TO    H-MASKE-NR.
002510
002520     MOVE M009-01-1921 TO S03-REGAL.
002530     MOVE M009-01-1935 TO S03-EBENE.
002540     MOVE M009-01-1947 TO S03-FACH.
002550     IF S03-ORT = ZEROS THEN
002560*       gesamter Lagerort = 0; Fehler
002570        MOVE 15        TO    H-STATUSNUMMER IN PAR-HIER
002580        CALL "P12-3-3" USING PAR-HIER
002590        GO TO BEG-PLAUSI-2-END.
002600
002610     READ D03-LAGERORT INVALID KEY
002620*                      Lagerort noch nicht gespeichert
002630*                      wird daher neu angelegt
002640                       GO TO BEG-ORT-NEU.
002650 BEG-ORT-ALT.
002660*    Lagerort bereits in Datei gespeichert
002670     IF S03-ARTIKEL-KENN NOT = M009-00-0733 AND
002680        S03-ARTIKEL-KENN NOT = SPACE        THEN
002690*       Im Lagerort ist nicht dieser Artikel abgelegt; Fehler
002700        MOVE 16        TO    H-STATUSNUMMER IN PAR-HIER
002710        CALL "P12-3-3" USING PAR-HIER
002720        GO TO BEG-PLAUSI-2-END.
002730
002740     MOVE M009-00-0733 TO S03-ARTIKEL-KENN.
002750     MOVE M009-01-1433 TO H-MENGE.
002760     ADD  H-MENGE      TO S03-MENGE.
002770*    Datensatz zurückschreiben
002780     REWRITE S03-SATZ INVALID KEY
002790*                     Schreibfehler
002800                      MOVE 25 TO H-STATUSNUMMER IN PAR-HIER
002810                      CALL "P12-3-3" USING PAR-HIER
002820                      GO TO BEG-PLAUSI-2-END.
002830     GO TO BEG-WEITER.
002840
002850 BEG-ORT-NEU.
002860*    Lagerort noch nicht in Datei gespeichert
002870*    ACHTUNG! Es wird nicht geprüft, ob der
002880*             Lagerort zulässig ist.
002890     MOVE  M009-01-1433 TO S03-MENGE.
002900     MOVE  M009-00-0733 TO S03-ARTIKEL-KENN.
002910     WRITE S03-SATZ INVALID KEY
002920*                   Schreibfehler
002930                    MOVE 25 TO H-STATUSNUMMER IN PAR-HIER
002940                    CALL "P12-3-3" USING PAR-HIER
002950                    GO TO BEG-PLAUSI-2-END.
002960 BEG-WEITER.
002970*    Datensatz Zugang zurückschreiben
002980     MOVE    M009-00-0733 TO S04-ARTIKEL-KENN.
002990     MOVE    M009-01-1433 TO S04-ZUGANG.
003000     MOVE    M009-01-1533 TO S04-LIEFERANT.
003010     MOVE    M009-01-1633 TO S04-ZUGANG-TAG.
003020     MOVE    M009-01-1636 TO S04-ZUGANG-MONAT.
003030     MOVE    M009-01-1639 TO S04-ZUGANG-JAHR.
003040     MOVE    M009-00-1733 TO S04-ZUGANGS-KENN.
003050     MOVE    "J"          TO S04-REALER-ZUGANG.
003060     MOVE    M009-01-1921 TO S04-REGAL.
003070     MOVE    M009-01-1935 TO S04-EBENE.
003080     MOVE    M009-01-1947 TO S04-FACH.
003090     REWRITE S04-SATZ INVALID KEY
003100*                     Schreibfehler
003110                      MOVE 25 TO H-STATUSNUMMER IN PAR-HIER
003120                      CALL "P12-3-3" USING PAR-HIER
003130                      GO TO BEG-PLAUSI-2-END.
003140
003150*    Datensatz Artikel zurückschreiben
003160     ADD     S04-ZUGANG        TO S06-BESTAND.
003170     MOVE    DATUM IN PAR-ALLE TO S06-BESTAND-DATUM.
003180     REWRITE S06-SATZ INVALID KEY
003190*                     Schreibfehler
003200                      MOVE 25 TO H-STATUSNUMMER IN PAR-HIER
003210                      CALL "P12-3-3" USING PAR-HIER
003220                      GO TO BEG-PLAUSI-2-END.
003230
003240*    alles OK
003250     MOVE 4         TO    H-STATUSNUMMER IN PAR-HIER.
003260     CALL "P12-3-4" USING PAR-HIER.
003270     MOVE "J"       TO    S-OK.
003280     MOVE 1         TO    H-MASKE-NR.
003290 BEG-PLAUSI-2-END.
003300     EXIT.
