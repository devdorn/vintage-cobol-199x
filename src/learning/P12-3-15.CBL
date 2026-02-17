000010 IDENTIFICATION DIVISION.
000020 PROGRAM-ID. P12-3-15.
000030*
000040* Entnahmeliste drucken
000050* Entspricht Steuerungskennzeichen: 420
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
000160
000170     SELECT L001-LISTE   ASSIGN "PRN:"
000180            ORGANIZATION IS LINE SEQUENTIAL
000190            ACCESS MODE  IS      SEQUENTIAL.
000200
000210 DATA DIVISION.
000220 FILE SECTION.
000230*    Datei D05-ABGANG
000240     COPY FD-D05.
000250     COPY S05.
000260
000270 FD  L001-LISTE
000280     LABEL RECORD IS OMITTED
000290     DATA  RECORD IS S07-SATZ
000300*    12 Zoll Endlospapier = 72 Zeilen
000310     LINAGE  IS        62 LINES
000320     FOOTING AT        62
000330     LINES   AT TOP     5
000340     LINES   AT BOTTOM  5.
000350 01  S07-SATZ                PIC X(80).
000360
000370 WORKING-STORAGE SECTION.
000380*    Maskenbeschreibung
000390     COPY "M016.DDS".
000400
000410*    Bereich zum Aufruf weiterer Unterprogramme
000420     COPY PAR-ALLE REPLACING PAR-ALLE BY PAR-HIER.
000430
000440*    Schalter ob Dialog fertig
000450 01  S-FERTIG                PIC X     VALUE "N".
000460     88 SB-FERTIG                      VALUE "J".
000470
000480*    Schalter ob Eingabe in der Maske OK
000490 01  S-OK                    PIC X     VALUE "N".
000500     88 SB-OK                          VALUE "J".
000510
000520*    Dialog- und Hilfebereichskennung
000530 01  K-DIESER-DIALOG         PIC X(03) VALUE "420".
000540 01  K-HILFE-1               PIC X(04) VALUE "4201".
000550
000560*    Zum Datumsvergleich
000570 01  VON-DATUM.
000580     05 VON-DATUM-JAHR       PIC 9(02).
000590     05 VON-DATUM-MONAT      PIC 9(02).
000600     05 VON-DATUM-TAG        PIC 9(02).
000610
000620 01  BIS-DATUM.
000630     05 BIS-DATUM-JAHR       PIC 9(02).
000640     05 BIS-DATUM-MONAT      PIC 9(02).
000650     05 BIS-DATUM-TAG        PIC 9(02).
000660
000670*    Seitenzähler
000680 01  Z-SEITE                 PIC 9(03).
000690
000700*    Schalter für Dateiende
000710 01  S-D05-ENDE              PIC X VALUE "N".
000720     88 SB-D05-ENDE                VALUE "J".
000730
000740*    Schalter für Seitenende
000750 01  S-SEITEN-ENDE           PIC X VALUE "N".
000760     88 SB-SEITEN-ENDE             VALUE "J".
000770
000780*    LISTENBESCHREIBUNG
000790 01  UEBERSCHRIFT-1.
000800     05 FILLER               PIC X(03) VALUE SPACE.
000810     05 FILLER               PIC X(56) VALUE
000820     "L001                E N T N A H M E L I S T E".
000830     05 UEB-DATUM            PIC X(08).
000840     05 FILLER               PIC X(09) VALUE "  Seite: ".
000850     05 UEB-SEITE            PIC ZZ9.
000860
000870 01  UEBERSCHRIFT-2.
000880     05 FILLER               PIC X(03) VALUE SPACE.
000890     05 FILLER               PIC X(77) VALUE
000900     "┌─────────┬────────┬──────────────────┬──────────┬───────┬──
000910-    "───────────────┐".
000920
000930 01  UEBERSCHRIFT-3.
000940     05 FILLER               PIC X(03) VALUE SPACE.
000950     05 FILLER               PIC X(77) VALUE
000960     "│         │Artikel-│                  │          │       │ E
000970-    "ntnahmedatum   │".
000980
000990 01  UEBERSCHRIFT-4.
001000     05 FILLER               PIC X(03) VALUE SPACE.
001010     05 FILLER               PIC X(77) VALUE
001020     "│Empfänger│Kennung │ Entnahmenummer   │ Lagerort │ Menge │ S
001030-    "oll   │ Ist    │".
001040
001050 01  UEBERSCHRIFT-5.
001060     05 FILLER               PIC X(03) VALUE SPACE.
001070     05 FILLER               PIC X(77) VALUE
001080     "├─────────┼────────┼──────────────────┼──────────┼───────┼──
001090-    "──────┼────────┤".
001100
001110 01  EINZELZEILE.
001120     05 FILLER               PIC X(04) VALUE SPACE.
001130     05 H-KUNDE              PIC X(08).
001140     05 FILLER               PIC X(03) VALUE SPACE.
001150     05 H-ARTIKEL            PIC X(06).
001160     05 FILLER               PIC X(03) VALUE SPACE.
001170     05 H-NUMMER             PIC X(15).
001180     05 FILLER               PIC X(04) VALUE SPACE.
001190     05 H-REGAL              PIC ZZ9.
001200     05 FILLER               PIC X     VALUE "/".
001210     05 H-EBENE              PIC Z9.
001220     05 FILLER               PIC X     VALUE "/".
001230     05 H-FACH               PIC Z9.
001240     05 FILLER               PIC XX    VALUE SPACE.
001250     05 H-MENGE              PIC ZZZZZ9.
001260     05 FILLER               PIC X     VALUE SPACE.
001270     05 H-TAG                PIC 99.
001280     05 FILLER               PIC X     VALUE ".".
001290     05 H-MONAT              PIC 99.
001300     05 FILLER               PIC X     VALUE ".".
001310     05 H-JAHR               PIC 99.
001320     05 FILLER               PIC X(07) VALUE "   .  .".
001330
001340 01  LISTE-ENDE              PIC X(18) VALUE
001350     "    Ende der Liste".
001360
001370 LINKAGE SECTION.
001380     COPY PAR-ALLE.
001390
001400************************************************************
001410* Dialog: Entnahmeliste drucken
001420************************************************************
001430 PROCEDURE DIVISION USING PAR-ALLE.
001440 BEGINN SECTION.
001450 BEG-ANFANG.
001460     OPEN    INPUT           D05-ABGANG.
001470     MOVE    PAR-ALLE        TO    PAR-HIER.
001480     MOVE    "N"             TO    S-FERTIG.
001490     PERFORM BEG-VERARBEITEN UNTIL SB-FERTIG.
001500     CLOSE   D05-ABGANG.
001510 BEG-AUSGANG.
001520     EXIT PROGRAM.
001530
001540*-----------------------------------------------------------
001550* Die Maskenfelder initialisieren und die Maske
001560* so lange ausgeben, bis die Eingaben OK sind.
001570*-----------------------------------------------------------
001580 BEG-VERARBEITEN.
001590*    Maskenfelder initialisieren
001600     DISPLAY SPACE            UPON CRT.
001610     MOVE    H-DATUM-AKTUELL  IN PAR-ALLE TO M016-00-0173.
001620     MOVE    DIALOG-ALT       IN PAR-ALLE TO M016-00-0205.
001630     MOVE    H-UNTERTITEL     IN PAR-ALLE TO M016-00-0213.
001640     MOVE    H-AKTUELL-TAG    IN PAR-ALLE TO M016-01-1125.
001650     MOVE    H-AKTUELL-MONAT  IN PAR-ALLE TO M016-01-1128.
001660     MOVE    H-AKTUELL-JAHR   IN PAR-ALLE TO M016-01-1131.
001670     MOVE    H-AKTUELL-TAG    IN PAR-ALLE TO M016-01-1325.
001680     MOVE    H-AKTUELL-MONAT  IN PAR-ALLE TO M016-01-1328.
001690     MOVE    H-AKTUELL-JAHR   IN PAR-ALLE TO M016-01-1331.
001700     MOVE    K-DIESER-DIALOG              TO M016-01-2306.
001710
001720*    Die einzelnen Masken verarbeiten
001730     MOVE    "N"              TO    S-OK
001740     PERFORM BEG-MASKE-EINZEL UNTIL SB-FERTIG OR SB-OK.
001750
001760*-----------------------------------------------------------
001770* Die Maske ausgeben und die Eingabe lesen.
001780* Es wird geprüft, ob die Hilfe oder ein anderer
001790* als dieser Dialog gewählt wurde.
001800*-----------------------------------------------------------
001810 BEG-MASKE-EINZEL.
001820*    Maske anzeigen und lesen
001830     MOVE    H-STATUSZEILE IN   PAR-HIER TO M016-00-2401.
001840     DISPLAY M016-00       UPON CRT.
001850     ACCEPT  M016-01       FROM CRT.
001860     MOVE    SPACE         TO   H-STATUSZEILE IN PAR-HIER,
001865                                H-STATUSZEILE IN PAR-ALLE.
001870
001880*    Steuerungskennzeichen prüfen und auswerten
001890     IF M016-01-2306 = "???" THEN
001900*       Hilfe gewählt
001910        MOVE    K-DIESER-DIALOG TO DIALOG-ALT IN PAR-HIER
001920        MOVE    K-HILFE-1       TO HILFE-NR   IN PAR-HIER
001930        CALL    "P12-3-2"       USING PAR-HIER
001940        MOVE    K-DIESER-DIALOG TO    M016-01-2306
001950        DISPLAY SPACE           UPON  CRT
001960     ELSE
001970        IF M016-01-2306 NOT = K-DIESER-DIALOG THEN
001980*          Einen anderen Dialog gewählt
001990           MOVE M016-01-2306 TO DIALOG-NEU IN PAR-ALLE
002000           MOVE "J"          TO S-FERTIG
002010        ELSE
002020*          gleicher Dialog; Eingabe prüfen
002030           PERFORM BEG-PLAUSI.
002040
002050*-----------------------------------------------------------
002060* Die Eingabe auf ihre Richtigkeit prüfen
002070*-----------------------------------------------------------
002080 BEG-PLAUSI.
002090*    alles OK annehmen
002100     MOVE 6         TO    H-STATUSNUMMER IN PAR-HIER.
002110     CALL "P12-3-4" USING PAR-HIER.
002120     MOVE "J"       TO    S-OK.
002130
002140     MOVE M016-01-1125 TO VON-DATUM-TAG.
002150     MOVE M016-01-1128 TO VON-DATUM-MONAT.
002160     MOVE M016-01-1131 TO VON-DATUM-JAHR.
002170     MOVE M016-01-1325 TO BIS-DATUM-TAG.
002180     MOVE M016-01-1328 TO BIS-DATUM-MONAT.
002190     MOVE M016-01-1331 TO BIS-DATUM-JAHR.
002200     IF VON-DATUM > BIS-DATUM THEN
002210*       Datumsangaben überschneiden sich; Fehler
002220        MOVE 24        TO H-STATUSNUMMER IN PAR-HIER
002230        CALL "P12-3-3" USING PAR-HIER
002240        MOVE "N"       TO    S-OK
002250     ELSE
002260        PERFORM BEG-LISTE-DRUCKEN.
002270
002280*-----------------------------------------------------------
002290* Liste L001 drucken
002300*-----------------------------------------------------------
002310 BEG-LISTE-DRUCKEN.
002320     OPEN  OUTPUT L001-LISTE.
002330     MOVE   1                          TO Z-SEITE.
002340     MOVE  "N"                         TO S-D05-ENDE.
002350     MOVE  H-DATUM-AKTUELL IN PAR-ALLE TO UEB-DATUM.
002360     MOVE  SPACE                       TO S05-KUNDE.
002370     START D05-ABGANG KEY IS NOT < S05-KUNDE
002380                      INVALID KEY MOVE "J" TO S-D05-ENDE.
002390     READ  D05-ABGANG NEXT
002400                      AT END MOVE "J" TO S-D05-ENDE.
002410     PERFORM BEG-LISTE-SEITE UNTIL SB-D05-ENDE.
002420     WRITE   S07-SATZ        FROM  LISTE-ENDE BEFORE 1.
002430     CLOSE   L001-LISTE.
002440
002450*-----------------------------------------------------------
002460* Die einzelne Seite der Liste drucken
002470*-----------------------------------------------------------
002480 BEG-LISTE-SEITE.
002490     MOVE    Z-SEITE    TO    UEB-SEITE.
002500     IF Z-SEITE NOT = 1 THEN
002510        MOVE  SPACE     TO     S07-SATZ
002520        WRITE S07-SATZ  BEFORE PAGE.
002530     WRITE   S07-SATZ   FROM  UEBERSCHRIFT-1 BEFORE 1.
002540     WRITE   S07-SATZ   FROM  UEBERSCHRIFT-2 BEFORE 1.
002550     WRITE   S07-SATZ   FROM  UEBERSCHRIFT-3 BEFORE 1.
002560     WRITE   S07-SATZ   FROM  UEBERSCHRIFT-4 BEFORE 1.
002570     WRITE   S07-SATZ   FROM  UEBERSCHRIFT-5 BEFORE 1.
002580     ADD     1          TO    Z-SEITE.
002590     MOVE    "N"        TO    S-SEITEN-ENDE.
002600     PERFORM BEG-EINZEL UNTIL SB-D05-ENDE OR SB-SEITEN-ENDE.
002610
002620*-----------------------------------------------------------
002630* Die einzelne Zeile der Liste drucken
002640*-----------------------------------------------------------
002650 BEG-EINZEL.
002660     IF S05-REALER-ABGANG     = "N" AND
002670        S05-ABGANG-DATUM  NOT < VON-DATUM AND
002680        S05-ABGANG-DATUM  NOT > BIS-DATUM THEN
002690         MOVE  S05-ABGANGS-KENN TO H-NUMMER
002700         MOVE  S05-ARTIKEL-KENN TO H-ARTIKEL
002710         MOVE  S05-ABGANG       TO H-MENGE
002720         MOVE  S05-ABGANG-JAHR  TO H-JAHR
002730         MOVE  S05-ABGANG-MONAT TO H-MONAT
002740         MOVE  S05-ABGANG-TAG   TO H-TAG
002750         MOVE  S05-REGAL        TO H-REGAL
002760         MOVE  S05-EBENE        TO H-EBENE
002770         MOVE  S05-FACH         TO H-FACH
002780         MOVE  S05-KUNDE        TO H-KUNDE
002790         WRITE S07-SATZ   FROM EINZELZEILE BEFORE 2
002800                          AT EOP MOVE "J" TO S-SEITEN-ENDE.
002810     READ D05-ABGANG NEXT AT END MOVE "J" TO S-D05-ENDE.
