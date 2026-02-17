
      *********************************************
      *  Copy-Element für Testlieferanten (lieferan.CBL) *
      *********************************************

       01  LIEFTAB.
           05  FILLER      PIC X(6)  VALUE "100001".
           05  FILLER      PIC X(30) VALUE
               "ALLIBERT GmbH".
           05  FILLER      PIC X(6)  VALUE "100002".
           05  FILLER      PIC X(30) VALUE
               "BLACK & DECKER GmbH".
           05  FILLER      PIC X(6)  VALUE "100003".
           05  FILLER      PIC X(30) VALUE
               "BOSCH AG - Konsumgüter".
           05  FILLER      PIC X(6)  VALUE "100004".
           05  FILLER      PIC X(30) VALUE
               "BRAUN AG Elektro-Geräter".
           05  FILLER      PIC X(6)  VALUE "100005".
           05  FILLER      PIC X(30) VALUE
               "HOLLAND IMPORT GmbH".
           05  FILLER      PIC X(6)  VALUE "100006".
           05  FILLER      PIC X(30) VALUE
               "HÜPPE Duschsysteme KG".
           05  FILLER      PIC X(6)  VALUE "100007".
           05  FILLER      PIC X(30) VALUE
               "Import-Haushaltswaren GmbH".
           05  FILLER      PIC X(6)  VALUE "100008".
           05  FILLER      PIC X(30) VALUE
               "Internationale Haushalt GmbH".
           05  FILLER      PIC X(6)  VALUE "100009".
           05  FILLER      PIC X(30) VALUE
               "Kettler GmbH".
           05  FILLER      PIC X(6)  VALUE "100010".
           05  FILLER      PIC X(30) VALUE
               "WMF AG Göppingen".
      *    Redefinition als Tabelle
       01  LIEF-TAB-R REDEFINES LIEFTAB.
           05  LIEFERANT OCCURS 10 INDEXED BY I-LIEF.
               10 LIEFNUM  PIC X(6).
               10 LIEFBEZ  PIC X(30).
