000100 IDENTIFICATION DIVISION.
000110 PROGRAM-ID. P6-3-1.
000120*----------------------------------------------------------------
000130*    LÖSUNG ZU KORREKTURAUFGABE 3 P6-3-1
000140*    1.VORSCHLAG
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
000240 77  ANFANG              PIC 99.
000250 01  Einlesen-Status     PIC 9 Value is 0.
000260     88  Einlesen-Ende   VALUE IS 1.
000270 01  Sortieren-Status    PIC 9 VALUE IS 0.
000280     88  Sortieren-Ende  VALUE IS 1.
000290*-----------------------------------------------------------------
000300 PROCEDURE DIVISION.
000310 STEUERUNG SECTION.
000320     PERFORM VORLAUF.
000330     PERFORM EINLESEN    VARYING I-ZEIGER1
000340                         FROM 1 BY 1
000350                         UNTIL Einlesen-Ende.
000360     PERFORM SORTIEREN   VARYING I-ZEIGER1
000370                         FROM 1 BY 1
000380                         UNTIL Sortieren-Ende.
000390     PERFORM AUSGEBEN    VARYING I-ZEIGER1
000400                         FROM 1 BY 1
000410                         UNTIL Wort (I-ZEIGER1)="*".
000420     DISPLAY "Programmende".
000430     STOP RUN.
000440 ENDE-STEUERUNG.
000450*-----------------------------------------------------------------
000460 VORLAUF SECTION.
000470*    ACCEPT HILF.
000480     DISPLAY "Bitte Namen eingeben (Max. 10 Stellen)".
000490     DISPLAY "Maximal 29 Namen, Ende = *".
000500 ENDE-VORLAUF.
000510*-----------------------------------------------------------------
000520 EINLESEN SECTION.
000530     ACCEPT Wort(I-ZEIGER1).
000540     IF Wort (I-ZEIGER1)="*"
000550         THEN MOVE 1 TO Einlesen-Status.
000560 ENDE-EINLESEN.
000570*-----------------------------------------------------------------
000580 SORTIEREN SECTION.
000590     IF Wort (I-ZEIGER1)="*"
000600         THEN MOVE 1 TO Sortieren-Status
000610     ELSE
000620         COMPUTE ANFANG=I-ZEIGER1 + 1
000630         PERFORM SCHLEIFE    VARYING I-Zeiger2
000640                             FROM ANFANG BY 1
000650                             UNTIL Wort (I-Zeiger2)="*".
000660 ENDE-SORTIEREN.
000670*-----------------------------------------------------------------
000680 AUSGEBEN SECTION.
000690     DISPLAY Wort (I-Zeiger1).
000700 ENDE-AUSGEBEN.
000710*-----------------------------------------------------------------
000720 SCHLEIFE SECTION.
000730     IF Wort (I-ZEIGER1) NOT > Wort (I-ZEIGER2)
000740         THEN NEXT SENTENCE
000750     ELSE
000760         MOVE Wort (I-ZEIGER1) TO Hilf
000770         MOVE Wort (I-ZEIGER2) TO Wort (I-ZEIGER1)
000780         MOVE Hilf TO Wort (I-ZEIGER2).
000790 ENDE-SCHLEIFE.
