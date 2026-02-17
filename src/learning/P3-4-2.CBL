000010 IDENTIFICATION DIVISION.
000020 PROGRAM-ID. P3-4-2.
000030* Erläuterung: Beispiel zur DISPLAY-Anweisung
000040 ENVIRONMENT DIVISION.
000050 SOURCE-COMPUTER.  IBM-PC.
000060 OBJECT-COMPUTER.  IBM-PC.
000070 DATA DIVISION.
000080 WORKING-STORAGE SECTION.
000090 77  ZAHL               PIC 9(5).
000100 77  DR-ZAHL            PIC ZZZZ9.
000110 77  TEXTZEILE          PIC X(19) VALUE
000120                        "Eingegebene Zahl: ".
000130*-----------------------------------------------
000140 PROCEDURE DIVISION.
000150 ANFANG.
000160     DISPLAY "Programm P3-4-2".
000170     DISPLAY "Eingabe der Zahl (fünfstellig):"
000180* Eingabewerte aus Aufrufzeile lesen
000190* Ist Aufrufzeile leer, weiteres ACCEPT
000200* (Besonderheit des MicroFocus Compilers auf PC,
000210* daß 1. ACCEPT die Aufrufzeile liest.)
000220*
000230     ACCEPT ZAHL.
000240     ACCEPT ZAHL.
000250     MOVE ZAHL TO DR-ZAHL.
000260     DISPLAY TEXTZEILE DR-ZAHL.
000270     STOP RUN.
000280*-----------------------------------------------
