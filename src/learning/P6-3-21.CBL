000100 IDENTIFICATION DIVISION.
000110 PROGRAM-ID. P6-3-2.
000120*----------------------------------------------------------------
000130*    LÖSUNG ZU KORREKTURAUFGABE 3 P6-3-2
000140*    1.VORSCHLAG
000150*----------------------------------------------------------------
000160 ENVIRONMENT DIVISION.
000140 CONFIGURATION SECTION.
000150 SOURCE-COMPUTER. IBM-PC.
000160 OBJECT-COMPUTER. IBM-PC.
000170 DATA DIVISION.
000180 WORKING-STORAGE SECTION.
000190 77  ANZAHL              PIC 999.
000200 77  SCHALTER            PIC AAA.
000210     88  EIN             VALUE "EIN".
000220     88  AUS             VALUE "AUS".
000230 77  Eingabe-Status      PIC 9 VALUE IS 0.
000240     88  Eingabe-Ende    VALUE IS 1.
000250 77  HILF                PIC X(37).
000260 01  TABELLE.
000270     02  SATZ    OCCURS 100 TIMES
000280                 INDEXED BY I-ZEIGER1, I-ZEIGER2.
000290         03  WORT        PIC A(15).
000300         03  NUMMER      PIC X(12).
000310*-----------------------------------------------------------------
000320 PROCEDURE DIVISION.
000330 STEUERUNG SECTION.
000340     PERFORM EINGABE.
000350     PERFORM SORTIERUNG.
000360     PERFORM AUSGABE    VARYING I-ZEIGER1
000370                         FROM 1 BY 1
000380                         UNTIL I-ZEIGER1 > ANZAHL.
000390     STOP RUN.
000400 ENDE-STEUERUNG.EXIT.
000410*-----------------------------------------------------------------
000420 EINGABE SECTION.
000430*    ACCEPT HILF.
000440     MOVE ZEROS TO ANZAHL.
000450     PERFORM LESEN       VARYING I-ZEIGER1
000460                         FROM 1 BY 1
000470                         UNTIL Eingabe-Ende.
000480 ENDE-EINGABE.
000490*-----------------------------------------------------------------
000500 LESEN SECTION.
000510     DISPLAY "Name: "
000520     ACCEPT WORT (I-ZEIGER1).
000530     IF WORT (I-ZEIGER1) NOT = "*" THEN
000540         DISPLAY "Telefon: "
000550         ACCEPT NUMMER (I-ZEIGER1)
000560         ADD 1 TO ANZAHL
000570     ELSE
000580         MOVE 1 TO Eingabe-Status.
000590 ENDE-LESEN.
000600*-----------------------------------------------------------------
000610 SORTIERUNG SECTION.
000620     PERFORM SCHLEIFE    VARYING I-ZEIGER1
000630                         FROM 1 BY 1
000640                         UNTIL I-ZEIGER1 > ANZAHL.
000650     DISPLAY "Tabelle sortiert".
000660 ENDE-SORTIERUNG.
000670*-----------------------------------------------------------------
000680 SCHLEIFE SECTION.
000690     MOVE "AUS" TO SCHALTER.
000700     PERFORM TESTEN      VARYING I-ZEIGER2
000710                         FROM ANZAHL BY -1
000720                         UNTIL I-ZEIGER2 = I-ZEIGER1.
000730 ENDE-SCHLEIFE.
000740*-----------------------------------------------------------------
000750 TESTEN SECTION.
000760     IF WORT (I-ZEIGER2) < WORT (I-ZEIGER2 - 1) THEN
000770         MOVE SATZ (I-ZEIGER2) TO HILF
000780         MOVE SATZ (I-ZEIGER2) TO SATZ (I-ZEIGER2)
000790         MOVE HILF TO SATZ (I-ZEIGER2 - 1)
000800         MOVE "EIN" TO SCHALTER.
000810 ENDE-TESTEN.
000820*-----------------------------------------------------------------
000830 AUSGABE SECTION.
000840     DISPLAY SATZ (I-ZEIGER1).
000850 ENDE-AUSGABE.
