      * Dateibeschreibung für ARTIKELSTAMM
      * COPY-Element: D-Art.CBL      

           select artikel  assign to "ARTIKEL.DAT"
                  organization is indexed
                  access mode  is dynamic
                  record key   is Artikel-Nr.
                  alternate record key is Lieferant-Nr
                                       with duplicates.
