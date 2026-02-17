000010 IDENTIFICATION DIVISION.
000020 PROGRAM-ID. P12-3-14.
000030*
000040* Artikelauskunft
000050* Entspricht Steuerungskennzeichen: 410
000060*
000070 ENVIRONMENT DIVISION.
000080 CONFIGURATION SECTION.
000090 SOURCE-COMPUTER. IBM-PC.
000100 OBJECT-COMPUTER. IBM-PC.
000110 SPECIAL-NAMES.
000120     DECIMAL-POINT IS COMMA.
000130 INPUT-OUTPUT SECTION.
000140 FILE-CONTROL.
000150     COPY D06.
000160
000170 DATA DIVISION.
000180 FILE SECTION.
000190*    Datei D06-ARTIKEL
000200     COPY FD-D06.
000210     COPY S06.
000220
000230 WORKING-STORAGE SECTION.
000240*    Maskenbeschreibungen
000250     COPY "M003.DDS".
000260     COPY "M015.DDS".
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
000400 01  K-DIESER-DIALOG         PIC X(03) VALUE "410".
000410 01  K-HILFE-1               PIC X(04) VALUE "4101".
000420 01  K-HILFE-2               PIC X(04) VALUE "4102".
000430
000440*    Maskenfolgenummer
000450 01  H-MASKE-NR              PIC 9.
000460
000470 LINKAGE SECTION.
000480     COPY PAR-ALLE.
000490
000500************************************************************
000510* Dialog: Artikelauskunft
000520************************************************************
000530 PROCEDURE DIVISION USING PAR-ALLE.
000540 BEGINN SECTION.
000550 BEG-ANFANG.
000560     OPEN    INPUT           D06-ARTIKEL.
000570     MOVE    PAR-ALLE        TO    PAR-HIER.
000580     MOVE    1               TO    H-MASKE-NR.
000590     MOVE    "N"             TO    S-FERTIG.
000600     PERFORM BEG-VERARBEITEN THRU BEG-VERARB-END
000610             UNTIL SB-FERTIG.
000620     CLOSE   D06-ARTIKEL.
000630 BEG-AUSGANG.
000640     EXIT PROGRAM.
000650
000660*-----------------------------------------------------------
000670* Die einzelnen Masken auswählen.
000680*-----------------------------------------------------------
000690 BEG-VERARBEITEN.
000700     GO TO BEG-MASKE-1, BEG-MASKE-2
000710           DEPENDING H-MASKE-NR.
000720 BEG-MASKE-1.
000730     PERFORM BEG-VERARB-1.
000740     GO TO   BEG-VERARB-END.
000750 BEG-MASKE-2.
000760     PERFORM BEG-VERARB-2.
000770     GO TO   BEG-VERARB-END.
000780 BEG-VERARB-END.
000790     EXIT.
000800
000810*-----------------------------------------------------------
000820* Die Maskenfelder initialisieren und die Maske
000830* so lange ausgeben, bis die Eingaben OK sind.
000840*-----------------------------------------------------------
000850 BEG-VERARB-1.
000860*    Maskenfelder initialisieren
000870     DISPLAY SPACE            UPON CRT.
000880     MOVE    H-DATUM-AKTUELL  IN PAR-ALLE TO M003-00-0173.
000890     MOVE    DIALOG-ALT       IN PAR-ALLE TO M003-00-0205.
000900     MOVE    H-UNTERTITEL     IN PAR-ALLE TO M003-00-0213.
000910     MOVE    SPACE                        TO M003-01-0731.
000920     MOVE    K-DIESER-DIALOG              TO M003-01-2306.
000930
000940*    Die einzelnen Masken verarbeiten
000950     MOVE    "N"                TO    S-OK
000960     PERFORM BEG-MASKE-1-EINZEL UNTIL SB-FERTIG OR SB-OK.
000970
000980*-----------------------------------------------------------
000990* Die Maske ausgeben und die Eingabe lesen.
001000* Es wird geprüft, ob die Hilfe oder ein anderer
001010* als dieser Dialog gewählt wurde.
001020*-----------------------------------------------------------
001030 BEG-MASKE-1-EINZEL.
001040*    Maske anzeigen und lesen
001050     MOVE    H-STATUSZEILE IN   PAR-HIER TO M003-00-2401.
001060     DISPLAY M003-00       UPON CRT.
001070     ACCEPT  M003-01       FROM CRT.
001080     MOVE    SPACE         TO   H-STATUSZEILE IN PAR-HIER,
001085                                H-STATUSZEILE IN PAR-ALLE.
001090
001100*    Steuerungskennzeichen prüfen und auswerten
001110     IF M003-01-2306 = "???" THEN
001120*       Hilfe gewählt
001130        MOVE    K-DIESER-DIALOG TO DIALOG-ALT IN PAR-HIER
001140        MOVE    K-HILFE-1       TO HILFE-NR   IN PAR-HIER
001150        CALL    "P12-3-2"       USING PAR-HIER
001160        MOVE    K-DIESER-DIALOG TO    M003-01-2306
001170        DISPLAY SPACE           UPON  CRT
001180     ELSE
001190        IF M003-01-2306 NOT = K-DIESER-DIALOG THEN
001200*          Einen anderen Dialog gewählt
001210           MOVE M003-01-2306 TO DIALOG-NEU IN PAR-ALLE
001220           MOVE "J"          TO S-FERTIG
001230        ELSE
001240*          gleicher Dialog; Eingabe prüfen
001250           PERFORM BEG-PLAUSI-1.
001260
001270*-----------------------------------------------------------
001280* Die Eingabe auf ihre Richtigkeit prüfen
001290*-----------------------------------------------------------
001300 BEG-PLAUSI-1.
001310*    alles OK annehmen
001320     MOVE "J" TO S-OK.
001330     MOVE  2  TO H-MASKE-NR.
001340
001350     IF M003-01-0731 = SPACE THEN
001360*       Schlüsselfeld ist leer; Fehler
001370        MOVE 2         TO    H-STATUSNUMMER IN PAR-HIER
001380        CALL "P12-3-3" USING PAR-HIER
001390        MOVE "N"       TO    S-OK
001400        MOVE 1         TO    H-MASKE-NR
001410     ELSE
001420*       Datensatz füllen und lesen
001430        MOVE  M003-01-0731 TO S06-ARTIKEL-KENN
001440        READ  D06-ARTIKEL INVALID KEY
001450*                      Satz nicht vorhanden; Fehler
001460                       MOVE 4 TO H-STATUSNUMMER IN PAR-HIER
001470                       CALL "P12-3-3" USING PAR-HIER
001480                       MOVE "N"       TO    S-OK
001490                       MOVE  1        TO    H-MASKE-NR.
001500
001510*-----------------------------------------------------------
001520* Die Maskenfelder initialisieren und die Maske
001530* so lange ausgeben, bis die Eingaben OK sind.
001540*-----------------------------------------------------------
001550 BEG-VERARB-2.
001560*    Maskenfelder initialisieren
001570     DISPLAY SPACE            UPON CRT.
001580     MOVE    H-DATUM-AKTUELL  IN PAR-ALLE TO M015-00-0173.
001590     MOVE    DIALOG-ALT       IN PAR-ALLE TO M015-00-0205.
001600     MOVE    H-UNTERTITEL     IN PAR-ALLE TO M015-00-0213.
001610     MOVE    S06-ARTIKEL-KENN             TO M015-00-0731.
001620     MOVE    S06-ARTIKEL-BEZ              TO M015-00-0831.
001630     MOVE    S06-FESTPREIS                TO M015-00-1131.
001640     MOVE    S06-MENGEN-KENN              TO M015-00-1431.
001650     MOVE    S06-MIN-BESTAND              TO M015-00-1531.
001660     MOVE    S06-BESTAND                  TO M015-00-1631.
001670     MOVE    S06-BEST-TAG                 TO M015-00-1731.
001680     MOVE    S06-BEST-MONAT               TO M015-00-1734.
001690     MOVE    S06-BEST-JAHR                TO M015-00-1737.
001700     MOVE    S06-VERBRAUCH                TO M015-00-1831.
001710     MOVE    K-DIESER-DIALOG              TO M015-01-2306.
001720
001730*    Die einzelnen Masken verarbeiten
001740     MOVE    "N"                TO    S-OK
001750     PERFORM BEG-MASKE-2-EINZEL UNTIL SB-FERTIG OR SB-OK.
001760
001770*-----------------------------------------------------------
001780* Die Maske ausgeben und die Eingabe lesen.
001790* Es wird geprüft, ob die Hilfe oder ein anderer
001800* als dieser Dialog gewählt wurde.
001810*-----------------------------------------------------------
001820 BEG-MASKE-2-EINZEL.
001830*    Maske anzeigen und lesen
001840     MOVE    H-STATUSZEILE   IN   PAR-HIER TO M015-00-2401.
001850     DISPLAY M015-00         UPON CRT.
001860     ACCEPT  M015-01         FROM CRT.
001870     MOVE    SPACE           TO   H-STATUSZEILE IN PAR-HIER,
001875                                  H-STATUSZEILE IN PAR-ALLE.
001880
001890*    Steuerungskennzeichen prüfen und auswerten
001900     IF M015-01-2306 = "???" THEN
001910*       Hilfe gewählt
001920        MOVE    K-DIESER-DIALOG TO DIALOG-ALT IN PAR-HIER
001930        MOVE    K-HILFE-2       TO HILFE-NR   IN PAR-HIER
001940        CALL    "P12-3-2"       USING PAR-HIER
001950        MOVE    K-DIESER-DIALOG TO    M015-01-2306
001960        DISPLAY SPACE           UPON  CRT
001970     ELSE
001980        IF M015-01-2306 NOT = K-DIESER-DIALOG THEN
001990*          Einen anderen Dialog gewählt
002000           MOVE M015-01-2306 TO DIALOG-NEU IN PAR-ALLE
002010           MOVE "J"          TO S-FERTIG
002020        ELSE
002030*          gleicher Dialog; Eingabe prüfen
002040           PERFORM BEG-PLAUSI-2.
002050
002060*-----------------------------------------------------------
002070* Die Eingabe auf ihre Richtigkeit prüfen
002080*-----------------------------------------------------------
002090 BEG-PLAUSI-2.
002100*    alles OK
002110     MOVE "J" TO S-OK.
002120     MOVE  1  TO H-MASKE-NR.
