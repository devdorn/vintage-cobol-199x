      * Dateibeschreibung für LIEFERANTENSTAMM
      * COPY-Element: D-Lief.CBL      

           select Liefer  assign to "LIEFER.DAT"
                  organization is indexed
                  access mode  is dynamic
                  record key   is Lieferant-Nr.
                  alternate record key is Name-1
                                       with duplicates.
