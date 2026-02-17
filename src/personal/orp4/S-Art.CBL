      *    Datendsatz für die Datei S-ARTIKEL
      *    Copy-Element: S-ART.CBL
      
       01  Art-Satz.
           05 Artikel-Nr           Pic 9(6).
           05 Liefarant-Nr         Pic 9(6).
           05 Artikel-Bez          Pic X(35).
           05 Bestell-Nr           Pic X(20).
           05 Preis                Pic 9(6)V99.
           05 A-Preis              Pic 9(6)V99.
           05 Gueltig-ab.
              10  Ga-Tag           Pic 99.          
              10  Ga-Monat         Pic 99.
              10  Ga-Jahr          Pic 99.
           05 Gueltig-bis.
              10  Gb-Tag           Pic 99.          
              10  Gb-Monat         Pic 99.
              10  Gb-Jahr          Pic 99.
           05 Bestelltext  
              10  B1               Pic X(35).     
              10  B2               Pic X(35).     
              10  B3               Pic X(35).     
              10  B4               Pic X(35).     
           05 Min-Menge            Pic 9(6).
           05 Besch-Kw             Pic XX       Value 01.
           05 Mengen-Einh-1        Pic X(5)     Value "Stck."
           05 Preis-pro            Pic 9(6).
           05 Mengen-Einh-2        Pic X(5)     Value "Stck."
           05 Bezugsart            Pic 9        Value 1.
           05 Umpack               Pic X(6).     
