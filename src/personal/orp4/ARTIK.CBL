
      *********************************************
      *  Copy-Element für Testartikel (ARTIK.CBL) *
      *********************************************

       01  ARTTAB.
           05  FILLER      PIC X(7)  VALUE "E000001".
           05  FILLER      PIC X(35) VALUE
               "BOSCH SMS Geschirrspüler".
           05  FILLER      PIC X(7)  VALUE "E000210".
           05  FILLER      PIC X(35) VALUE
               "BOSCH BODENSTAUBSAUGER electronic".
           05  FILLER      PIC X(7)  VALUE "E002345".
           05  FILLER      PIC X(35) VALUE
               "BOSCH Luftbefeuchter".
           05  FILLER      PIC X(7)  VALUE "E342304".
           05  FILLER      PIC X(35) VALUE
               "BRAUN Mundhygiene-Center".
           05  FILLER      PIC X(7)  VALUE "E068905".
           05  FILLER      PIC X(35) VALUE
               "BRAUN COMFORT Dampfbügler".
           05  FILLER      PIC X(7)  VALUE "B001001".
           05  FILLER      PIC X(35) VALUE
               "ALLIBERT Badmöbelblock weiß".
           05  FILLER      PIC X(7)  VALUE "B001002".
           05  FILLER      PIC X(35) VALUE
               "ALLIBERT Badmöbelblock corall".
           05  FILLER      PIC X(7)  VALUE "B001003".
           05  FILLER      PIC X(35) VALUE
               "ALLIBERT Badmöbelblock capri".
           05  FILLER      PIC X(7)  VALUE "B001004".
           05  FILLER      PIC X(35) VALUE
               "ALLIBERT Badmöbelblock jade".
           05  FILLER      PIC X(7)  VALUE "B020005".
           05  FILLER      PIC X(35) VALUE
               "ALLIBERT Badwaschtisch weiß, 70 cm".
           05  FILLER      PIC X(7)  VALUE "B020006".
           05  FILLER      PIC X(35) VALUE
               "ALLIBERT Badwaschtisch weiß, 90 cm".
           05  FILLER      PIC X(7)  VALUE "B432101".
           05  FILLER      PIC X(35) VALUE
               "ALLIBERT WC-Sitz Komfort, weiß".
           05  FILLER      PIC X(7)  VALUE "B432102".
           05  FILLER      PIC X(35) VALUE
               "ALLIBERT WC-Sitz Komfort, reseda".
           05  FILLER      PIC X(7)  VALUE "B778801".
           05  FILLER      PIC X(35) VALUE
               "HÜPPE Runddusche, 90 X 90 cm".
           05  FILLER      PIC X(7)  VALUE "G345601".
           05  FILLER      PIC X(35) VALUE
               "B & D Elektroheckenschere".
           05  FILLER      PIC X(7)  VALUE "G345602".
           05  FILLER      PIC X(35) VALUE
               "B & D Elektrokettensäge".
           05  FILLER      PIC X(7)  VALUE "G122436".
           05  FILLER      PIC X(35) VALUE
               "B & D Tauchpumpe SM 90, 200 Watt".
           05  FILLER      PIC X(7)  VALUE "G132401".
           05  FILLER      PIC X(35) VALUE
               "B & D Laubsauger GW 150".
           05  FILLER      PIC X(7)  VALUE "G782341".
           05  FILLER      PIC X(35) VALUE
               "100 Blumenzwiebel aus Holland".
           05  FILLER      PIC X(7)  VALUE "G450001".
           05  FILLER      PIC X(35) VALUE
               "KETTLER Gartenstuhl Bistro".
           05  FILLER      PIC X(7)  VALUE "G450021".
           05  FILLER      PIC X(35) VALUE
               "KETTLER Gartenbank Holz zweisitzig".
           05  FILLER      PIC X(7)  VALUE "G450345".
           05  FILLER      PIC X(35) VALUE
               "KETTLER Gartenbank Holz dreisitzig".
           05  FILLER      PIC X(7)  VALUE "G460981".
           05  FILLER      PIC X(35) VALUE
               "KETTLER Gartentisch rund, 120 cm".
           05  FILLER      PIC X(7)  VALUE "H239861".
           05  FILLER      PIC X(35) VALUE
               "WMF Kochtopfset, 6-teilig".
           05  FILLER      PIC X(7)  VALUE "H239873".
           05  FILLER      PIC X(35) VALUE
               "WMF Kochtopfset, 12-teilig".
           05  FILLER      PIC X(7)  VALUE "H240111".
           05  FILLER      PIC X(35) VALUE
               "Warmhaltekanne, 1,5 Liter".
           05  FILLER      PIC X(7)  VALUE "H240112".
           05  FILLER      PIC X(35) VALUE
               "Warmhaltekanne, 3,0 Liter".
           05  FILLER      PIC X(7)  VALUE "H253401".
           05  FILLER      PIC X(35) VALUE
               "Kaffe-Service weiß, 12-teilig".
           05  FILLER      PIC X(7)  VALUE "H253412".
           05  FILLER      PIC X(35) VALUE
               "Kaffe-Service weiß, 24-teilig".
      *    Redefinition als Tabelle
       01  TARTIKELR REDEFINES ARTTAB.
           05  TARTIKELA OCCURS 29 INDEXED BY ART-INDEX1.
               10 TARTNUM  PIC X(7).
               10 TARTBEZ  PIC X(35).
