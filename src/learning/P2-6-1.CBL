000010*----------------------------------------------
000020* DATENSATZBESCHREIBUNG FUER  "FAHRZEUGE".
000030* Programmteil P2-6-1
000040*
000050     05  FAHRGESTELLNUMMER       PIC 9(12).
000060     05  FAHRER.
000070         10  AUSDRUCK            PIC A(15).
000080         10  B                   PIC A(15).
000090     05  STANDORT.
000100         10  STRASSE             PIC X(25).
000110         10  ORT                 PIC X(25).
000120     05  BAUJAHR.
000130         10  C                   PIC 99.
000140         10  JAHR                PIC 9(4).
000150     05  BETRIEBSSTUNDEN.
000160         10  WERKSVERKEHR        PIC 99.
000170         10  INSTANDSETZUNG      PIC 99.
000180     05  MARKE                   PIC X(10).
000190     05  RELIGION                PIC A(10).
000200     05  BESONDERES              PIC X(100).
000210*----------------------------------------------
