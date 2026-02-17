000010*****************************************************
000020* Hilfsfelder zur Umwandlung und Speicherung des
000030* aktuellen Tagesdatum.
000040*
000050* Datei: WK-DATUM.CBL
000060*****************************************************
000070
000080 01  SYS-DATUM.
000090     05 SYS-JJ              PIC 99.
000100     05 SYS-MM              PIC 99.
000110     05 SYS-TT              PIC 99.
000120
000130 01  AKT-DATUM.
000140     05 AKT-TT              PIC 99.
000150     05 FILLER              PIC X VALUE '.'.
000160     05 AKT-MM              PIC 99.
000170     05 FILLER              PIC X VALUE '.'.
000180     05 AKT-JJ              PIC 99.
000190
000200*****************************************************
