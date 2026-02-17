000010 IDENTIFICATION DIVISION.
000020 PROGRAM-ID. P2-6-2.
000030*----------------------------------------------
000040 ENVIRONMENT DIVISION.
000050 CONFIGURATION SECTION.
000060 SOURCE-COMPUTER. IBM-PC.
000070 OBJECT-COMPUTER. IBM-PC.
000080*------------------------------------------------------------
000090*Erläuterungen: Beispiel für die Verwendung des
000100*COPY-Befehls und des COPY-Befehls mit Ergänzung REPLACING
000110*------------------------------------------------------------
000120 DATA DIVISION.
000130 WORKING-STORAGE SECTION.
000140*----------------------------------------------
000150 01  FIRMA.
000160     05  NAME-X   PIC  X(35).
000170     05  SITZ     PIC  X(35).
000180     05  FILLER   PIC  X(35).
000190*
000200* Einfügen des Fahrzeugsatzes mit Veränderung
000210*
000220 01  FAHRZEUGE.
000230     COPY P2-6-1 REPLACING AUSDRUCK BY FAMNAME.
000240*
000250* Einfügen des Personalsatzes.
000260*
000270     COPY P2-4-0.
000280*----------------------------------------------
000290 PROCEDURE DIVISION.
000300     DISPLAY "Programm: P-2-6-2".
000310     STOP RUN.
