       01 G-LIEFMEN.
         02 LINE 1 COL 1 VALUE "╔═══════════════════════════════════════
      -"═══════════════════════════════════════╗".
         02 LINE 2 COL 1 VALUE "║ ** Einkauf **               Müller & M
      -"aier GmbH                              ║".
         02 LINE 3 COL 1 VALUE "║ ** Lieferantenstamm **
      -"                                       ║".
         02 LINE 4 COL 1 VALUE "Ã───────────────────────────────────────
      -"───────────────────────────────────────Â".
         02 LINE 5 COL 1 VALUE "║
      -"                                       ║".
         02 LINE 6 COL 1 VALUE "║ Lieferanten-Nummer :                 L
      -"ieferant-Kurzname :                    ║".
         02 LINE 7 COL 1 VALUE "Ã───────────────────────────────────────
      -"────┬──────────────────────────────────Â".
         02 LINE 8 COL 1 VALUE "║
      -"    │                                  ║".
         02 LINE 9 COL 1 VALUE "║ Name-1   :
      -"    │ Vst.-Abzug         :      (J/N)  ║".
         02 LINE 10 COL 1 VALUE "║ Name-2   :
      -"     │ Ust.-Ident.-Nr.    :             ║".
         02 LINE 11 COL 1 VALUE "║ Name-3   :
      -"     │ Bestellsperre      :      (J/N)  ║".
         02 LINE 12 COL 1 VALUE "║ Anrede   :
      -"     │ Kreditlimit        :      (TDM)  ║".
         02 LINE 13 COL 1 VALUE "║
      -"     │                                  ║".
         02 LINE 14 COL 1 VALUE "║ Straße   :
      -"     │ Generalrabatt      :      (%)    ║".
         02 LINE 15 COL 1 VALUE "║ LKZ, PLZ :
      -"     │ Zahl.-Kondit.      :      (01-50)║".
         02 LINE 16 COL 1 VALUE "║ Ort      :
      -"     │ Abw. Zahl.-Empf.   :             ║".
         02 LINE 17 COL 1 VALUE "║ Telefon  :
      -"     │                                  ║".
         02 LINE 18 COL 1 VALUE "║ Telefax  :
      -"     │ Währung            :      (1-4)  ║".
         02 LINE 19 COL 1 VALUE "Ã
      -"     │ Sprache            :      (1-4)  ║".
         02 LINE 20 COL 1 VALUE "║
      -"     │                                  ║".
         02 LINE 21 COL 1 VALUE "║ Lieferant löschen (J/N) :
      -"     │ Unsere Kd.-Nr.     :             ║".
         02 LINE 22 COL 1 VALUE "Ã──────────────────────────────────────
      -"─────┴──────────────────────────────────Â".
         02 LINE 23 COL 1 VALUE "║
      -"                                        ║".
         02 LINE 24 COL 1 VALUE "╚══════════════════════════════════════
      -"════════════════════════════════════════╝".
         02 LINE 6 COL 24 PIC 9(6) USING Lief-Nr REQUIRED.
         02 LINE 6 COL 61 PIC X(15) USING Lief-Match.
         02 LINE 9 COL 14 PIC X(30) USING Name-1.
         02 LINE 10 COL 14 PIC X(30) USING Name-2.
         02 LINE 11 COL 14 PIC X(30) USING Name-3.
         02 LINE 12 COL 14 PIC X(21) USING Anrede.
         02 LINE 14 COL 14 PIC X(30) USING Straße.
         02 LINE 15 COL 14 PIC XXX USING LKZ.
         02 LINE 15 COL 18 PIC 9(5) USING PLZ.
         02 LINE 16 COL 14 PIC X(30) USING Ort.
         02 LINE 17 COL 14 PIC X(26) USING Telefon.
         02 LINE 18 COL 14 PIC X(26) USING Telefon.
         02 LINE 2 COL 70 PIC X(8) FROM Tagesdatum.
         02 LINE 3 COL 57 PIC X(21) FROM Funktion.
         02 LINE 9 COL 68 PIC X USING Vst-Abzug.
         02 LINE 10 COL 68 PIC X(11) USING Ust-I-Nr.
         02 LINE 11 COL 68 PIC X USING Best-Sperre.
         02 LINE 12 COL 68 PIC 9(4) USING Kred-Limit.
         02 LINE 14 COL 68 PIC 9(4) USING Rabatt.
         02 LINE 15 COL 68 PIC 99 USING Kondit.
         02 LINE 16 COL 68 PIC 9(6) USING Abw-Zahl-Empf.
         02 LINE 18 COL 68 PIC 9 USING Waehrung.
         02 LINE 19 COL 68 PIC 9 USING Sprache.
         02 LINE 21 COL 29 PIC X USING Lösch-Kz.
         02 LINE 21 COL 68 PIC X(10) USING Kd-Nr.
