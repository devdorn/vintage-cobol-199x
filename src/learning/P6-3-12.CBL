000100 IDENTIFICATION DIVISION.
000110 PROGRAM-ID. P6-3-1.
000120*----------------------------------------------------------------
000130*    LÖSUNG ZU KORREKTURAUFGABE 3 P6-3-1
000140*    2.VORSCHLAG
000150*----------------------------------------------------------------
000160 ENVIRONMENT DIVISION.
000140 CONFIGURATION SECTION.
000150 SOURCE-COMPUTER. IBM-PC.
000160 OBJECT-COMPUTER. IBM-PC.
000170 DATA DIVISION.
000180 WORKING-STORAGE SECTION.
000190 77  I-ZEIGER1           PIC 99.
000200 77  I-ZEIGER2           PIC 99.
000210 77  HILF                PIC X(10).
000220 01  TABELLE.
000230     02 Wort             PIC X(10) OCCURS 30 TIMES.
000240 01  Eingabe-Status      PIC 9 Value is 0.
000250     88  Eingabe-Ende    VALUE IS 1.
000260*-----------------------------------------------------------------
000270 PROCEDURE DIVISION.
000280 STEUERUNG SECTION.
000290     PERFORM EINGABE.
000300     PERFORM SORTIEREN.
000310     PERFORM AUSGEBEN    VARYING I-ZEIGER1
000320                         FROM 1 BY 1
000330                         UNTIL Wort (I-ZEIGER1)="*".
000340     STOP RUN.
000350 ENDE-STEUERUNG.
000360*-----------------------------------------------------------------
000370 EINGABE SECTION.
000380*    ACCEPT HILF.
000390     DISPLAY "Bitte Namen eingeben (Max. 10 Stellen)".
000400     DISPLAY "Maximal 29 Namen, Ende = *".
000410     PERFORM EINLESEN    VARYING I-ZEIGER1
000420                         FROM 1 BY 1
000430                         UNTIL Eingabe-Ende.
000440 ENDE-EINGABE.
000450*-----------------------------------------------------------------
000460 EINLESEN SECTION.
000470     ACCEPT Wort(I-ZEIGER1).
000480     IF Wort (I-ZEIGER1)="*"
000490         THEN MOVE 1 TO Eingabe-Status.
000500 ENDE-EINLESEN.
000510*-----------------------------------------------------------------
000520 SORTIEREN SECTION.
000530     SET I-ZEIGER1 TO 1.
000540         PERFORM A-SCHLEIFE UNTIL Wort (I-ZEIGER1) ="*".
000550 ENDE-SORTIEREN.
000560*-----------------------------------------------------------------
000570 A-SCHLEIFE SECTION.
000580     COMPUTE I-ZEIGER2 = I-ZEIGER1 + 1.
000590     PERFORM B-SCHLEIFE UNTIL Wort (I-Zeiger2)="*".
000600     SET I-ZEIGER1 UP BY 1.
000610 ENDE-A-SCHLEIFE.
000620*-----------------------------------------------------------------
000630 B-SCHLEIFE SECTION.
000640     IF Wort (I-Zeiger1) NOT > Wort (I-Zeiger2) THEN
000650         SET I-ZEIGER2 UP BY 1
000660     ELSE
000670         MOVE Wort (I-Zeiger1) TO Hilf
000680         MOVE Wort (I-Zeiger2) TO Wort (I-Zeiger1)
000690         MOVE Hilf TO Wort (I-Zeiger2).
000700 ENDE-B-SCHLEIFE.
000710*-----------------------------------------------------------------
000720 AUSGEBEN SECTION.
000730     DISPLAY Wort (I-Zeiger1).
000740 ENDE-AUSGEBEN.
