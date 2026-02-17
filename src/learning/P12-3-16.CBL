000010 IDENTIFICATION DIVISION.
000020 PROGRAM-ID. P12-3-16.
000030*
000040* Liste der Bestellungen drucken
000050* Entspricht Steuerungskennzeichen: 430
000060*
000070 ENVIRONMENT DIVISION.
000080 CONFIGURATION SECTION.
000090 SOURCE-COMPUTER. IBM-PC.
000100 OBJECT-COMPUTER. IBM-PC.
000110 SPECIAL-NAMES.
000120     DECIMAL-POINT IS COMMA.
000130 INPUT-OUTPUT SECTION.
000140 FILE-CONTROL.
000150     COPY D04.
000160
000170     SELECT L002-LISTE   ASSIGN "PRN:"
000180            ORGANIZATION IS LINE SEQUENTIAL
000190            ACCESS MODE  IS      SEQUENTIAL.
000200
000210 DATA DIVISION.
000220 FILE SECTION.
000230*    Datei D04-ZUGANG
000240     COPY FD-D04.
000250     COPY S04.
000260
000270 FD  L002-LISTE
000280     LABEL RECORD IS OMITTED
000290     DATA  RECORD IS S08-SATZ
000300*    12 Zoll Endlospapier = 72 Zeilen
000310     LINAGE  IS        62 LINES
000320     FOOTING AT        62
000330     LINES   AT TOP     5
000340     LINES   AT BOTTOM  5.
000350 01  S08-SATZ                PIC X(80).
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
000530 01  K-DIESER-DIALOG         PIC X(03) VALUE "430".
000540 01  K-HILFE-1               PIC X(04) VALUE "4301".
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
000710 01  S-D04-ENDE              PIC X VALUE "N".
000720     88 SB-D04-ENDE                VALUE "J".
000730
000740*    Schalter für Seitenende
000750 01  S-SEITEN-ENDE           PIC X VALUE "N".
000760     88 SB-SEITEN-ENDE             VALUE "J".
000770
000780*    LISTENBESCHREIBUNG
000790 01  UEBERSCHRIFT-1.
000800     05 FILLER               PIC X(01) VALUE SPACE.
000810     05 FILLER               PIC X(58) VALUE
000820     "L002                    B E S T E L L I S T E".
000830     05 UEB-DATUM            PIC X(08).
000840     05 FILLER               PIC X(09) VALUE "  Seite: ".
000850     05 UEB-SEITE            PIC ZZ9.
000860
000870 01  UEBERSCHRIFT-2.
000880     05 FILLER               PIC X(01) VALUE SPACE.
000890     05 FILLER               PIC X(78) VALUE
000900     "┌─────────┬────────┬───────────────┬─────────────┬──────────
000910-    "───────┬─────────┐".
000920
000930 01  UEBERSCHRIFT-3.
000940     05 FILLER               PIC X(01) VALUE SPACE.
000950     05 FILLER               PIC X(78) VALUE
000960     "│         │Artikel-│               │ Menge       │ Lieferdat
000970-    "um     │         │".
000980
000990 01  UEBERSCHRIFT-4.
001000     05 FILLER               PIC X(01) VALUE SPACE.
001010     05 FILLER               PIC X(78) VALUE
001020     "│Lieferant│Kennung │ Bestellnummer │ Soll │ Ist  │ Soll   │
001030-    "Ist    │Lagerort │".
001040
001050 01  UEBERSCHRIFT-5.
001060     05 FILLER               PIC X(01) VALUE SPACE.
001070     05 FILLER               PIC X(78) VALUE
001080     "├─────────┼────────┼───────────────┼──────┼──────┼────────┼─
001090-    "───────┼─────────┤".
001100
001110 01  EINZELZEILE.
001120     05 FILLER               PIC X(02) VALUE SPACE.
001130     05 H-LIEFERANT          PIC X(08).
001140     05 FILLER               PIC X(03) VALUE SPACE.
001150     05 H-ARTIKEL            PIC X(06).
001160     05 FILLER               PIC X(02) VALUE SPACE.
001170     05 H-NUMMER             PIC X(15).
001180     05 FILLER               PIC X(01) VALUE SPACE.
001190     05 H-ZUGANG             PIC ZZZZZ9.
001200     05 FILLER               PIC X(08) VALUE SPACE.
001210     05 H-TAG                PIC 99.
001220     05 FILLER               PIC X     VALUE ".".
001230     05 H-MONAT              PIC 99.
001240     05 FILLER               PIC X     VALUE ".".
001250     05 H-JAHR               PIC 99.
001260     05 FILLER               PIC X(17) VALUE
001270                                       "   .  .      /  /".
001280
001290 01  LISTE-ENDE              PIC X(16) VALUE
001300     "  Ende der Liste".
001310
001320 LINKAGE SECTION.
001330     COPY PAR-ALLE.
001340
001350************************************************************
001360* Dialog: Bestelliste drucken
001370************************************************************
001380 PROCEDURE DIVISION USING PAR-ALLE.
001390 BEGINN SECTION.
001400 BEG-ANFANG.
001410     OPEN    INPUT           D04-ZUGANG.
001420     MOVE    PAR-ALLE        TO    PAR-HIER.
001430     MOVE    "N"             TO    S-FERTIG.
001440     PERFORM BEG-VERARBEITEN UNTIL SB-FERTIG.
001450     CLOSE   D04-ZUGANG.
001460 BEG-AUSGANG.
001470     EXIT PROGRAM.
001480
001490*-----------------------------------------------------------
001500* Die Maskenfelder initialisieren und die Maske
001510* so lange ausgeben, bis die Eingaben OK sind.
001520*-----------------------------------------------------------
001530 BEG-VERARBEITEN.
001540*    Maskenfelder initialisieren
001550     DISPLAY SPACE            UPON CRT.
001560     MOVE    H-DATUM-AKTUELL  IN PAR-ALLE TO M016-00-0173.
001570     MOVE    DIALOG-ALT       IN PAR-ALLE TO M016-00-0205.
001580     MOVE    H-UNTERTITEL     IN PAR-ALLE TO M016-00-0213.
001590     MOVE    H-AKTUELL-TAG    IN PAR-ALLE TO M016-01-1125.
001600     MOVE    H-AKTUELL-MONAT  IN PAR-ALLE TO M016-01-1128.
001610     MOVE    H-AKTUELL-JAHR   IN PAR-ALLE TO M016-01-1131.
001620     MOVE    H-AKTUELL-TAG    IN PAR-ALLE TO M016-01-1325.
001630     MOVE    H-AKTUELL-MONAT  IN PAR-ALLE TO M016-01-1328.
001640     MOVE    H-AKTUELL-JAHR   IN PAR-ALLE TO M016-01-1331.
001650     MOVE    K-DIESER-DIALOG              TO M016-01-2306.
001660
001670*    Die einzelnen Masken verarbeiten
001680     MOVE    "N"              TO    S-OK
001690     PERFORM BEG-MASKE-EINZEL UNTIL SB-FERTIG OR SB-OK.
001700
001710*-----------------------------------------------------------
001720* Die Maske ausgeben und die Eingabe lesen.
001730* Es wird geprüft, ob die Hilfe oder ein anderer
001740* als dieser Dialog gewählt wurde.
001750*-----------------------------------------------------------
001760 BEG-MASKE-EINZEL.
001770*    Maske anzeigen und lesen
001780     MOVE    H-STATUSZEILE IN   PAR-HIER TO M016-00-2401.
001790     DISPLAY M016-00       UPON CRT.
001800     ACCEPT  M016-01       FROM CRT.
001810     MOVE    SPACE         TO   H-STATUSZEILE IN PAR-HIER,
001815                                H-STATUSZEILE IN PAR-ALLE.
001820
001830*    Steuerungskennzeichen prüfen und auswerten
001840     IF M016-01-2306 = "???" THEN
001850*       Hilfe gewählt
001860        MOVE    K-DIESER-DIALOG TO DIALOG-ALT IN PAR-HIER
001870        MOVE    K-HILFE-1       TO HILFE-NR   IN PAR-HIER
001880        CALL    "P12-3-2"       USING PAR-HIER
001890        MOVE    K-DIESER-DIALOG TO    M016-01-2306
001900        DISPLAY SPACE           UPON  CRT
001910     ELSE
001920        IF M016-01-2306 NOT = K-DIESER-DIALOG THEN
001930*          Einen anderen Dialog gewählt
001940           MOVE M016-01-2306 TO DIALOG-NEU IN PAR-ALLE
001950           MOVE "J"          TO S-FERTIG
001960        ELSE
001970*          gleicher Dialog; Eingabe prüfen
001980           PERFORM BEG-PLAUSI.
001990
002000*-----------------------------------------------------------
002010* Die Eingabe auf ihre Richtigkeit prüfen
002020*-----------------------------------------------------------
002030 BEG-PLAUSI.
002040*    alles OK annehmen
002050     MOVE 6         TO    H-STATUSNUMMER IN PAR-HIER.
002060     CALL "P12-3-4" USING PAR-HIER.
002070     MOVE "J"       TO    S-OK.
002080
002090     MOVE M016-01-1125 TO VON-DATUM-TAG.
002100     MOVE M016-01-1128 TO VON-DATUM-MONAT.
002110     MOVE M016-01-1131 TO VON-DATUM-JAHR.
002120     MOVE M016-01-1325 TO BIS-DATUM-TAG.
002130     MOVE M016-01-1328 TO BIS-DATUM-MONAT.
002140     MOVE M016-01-1331 TO BIS-DATUM-JAHR.
002150     IF VON-DATUM > BIS-DATUM THEN
002160*       Datumsangaben überschneiden sich; Fehler
002170        MOVE 24        TO H-STATUSNUMMER IN PAR-HIER
002180        CALL "P12-3-3" USING PAR-HIER
002190        MOVE "N"       TO    S-OK
002200     ELSE
002210        PERFORM BEG-LISTE-DRUCKEN.
002220
002230*-----------------------------------------------------------
002240* Liste L002 drucken
002250*-----------------------------------------------------------
002260 BEG-LISTE-DRUCKEN.
002270     OPEN  OUTPUT L002-LISTE.
002280     MOVE   1                          TO Z-SEITE.
002290     MOVE  "N"                         TO S-D04-ENDE.
002300     MOVE  H-DATUM-AKTUELL IN PAR-ALLE TO UEB-DATUM.
002310     MOVE  SPACE                       TO S04-LIEFERANT.
002320     START D04-ZUGANG KEY IS NOT < S04-LIEFERANT
002330                      INVALID KEY MOVE "J" TO S-D04-ENDE.
002340     READ  D04-ZUGANG NEXT
002350                      AT END MOVE "J" TO S-D04-ENDE.
002360     PERFORM BEG-LISTE-SEITE UNTIL SB-D04-ENDE.
002370     WRITE   S08-SATZ        FROM  LISTE-ENDE BEFORE 1.
002380     CLOSE   L002-LISTE.
002390
002400*-----------------------------------------------------------
002410* Die einzelne Seite der Liste drucken
002420*-----------------------------------------------------------
002430 BEG-LISTE-SEITE.
002440     MOVE    Z-SEITE    TO    UEB-SEITE.
002450     IF Z-SEITE NOT = 1 THEN
002460        MOVE  SPACE     TO     S08-SATZ
002470        WRITE S08-SATZ  BEFORE PAGE.
002480     WRITE   S08-SATZ   FROM  UEBERSCHRIFT-1 BEFORE 1.
002490     WRITE   S08-SATZ   FROM  UEBERSCHRIFT-2 BEFORE 1.
002500     WRITE   S08-SATZ   FROM  UEBERSCHRIFT-3 BEFORE 1.
002510     WRITE   S08-SATZ   FROM  UEBERSCHRIFT-4 BEFORE 1.
002520     WRITE   S08-SATZ   FROM  UEBERSCHRIFT-5 BEFORE 1.
002530     ADD     1          TO    Z-SEITE.
002540     MOVE    "N"        TO    S-SEITEN-ENDE.
002550     PERFORM BEG-EINZEL UNTIL SB-D04-ENDE OR SB-SEITEN-ENDE.
002560
002570*-----------------------------------------------------------
002580* Die einzelne Zeile der Liste drucken
002590*-----------------------------------------------------------
002600 BEG-EINZEL.
002610     IF S04-REALER-ZUGANG     = "N" AND
002620        S04-ZUGANG-DATUM  NOT < VON-DATUM AND
002630        S04-ZUGANG-DATUM  NOT > BIS-DATUM THEN
002640         MOVE  S04-ZUGANGS-KENN TO H-NUMMER
002650         MOVE  S04-ARTIKEL-KENN TO H-ARTIKEL
002660         MOVE  S04-ZUGANG       TO H-ZUGANG
002670         MOVE  S04-ZUGANG-JAHR  TO H-JAHR
002680         MOVE  S04-ZUGANG-MONAT TO H-MONAT
002690         MOVE  S04-ZUGANG-TAG   TO H-TAG
002700         MOVE  S04-LIEFERANT    TO H-LIEFERANT
002710         WRITE S08-SATZ   FROM EINZELZEILE BEFORE 2
002720                          AT EOP MOVE "J" TO S-SEITEN-ENDE.
002730     READ D04-ZUGANG NEXT AT END MOVE "J" TO S-D04-ENDE.
