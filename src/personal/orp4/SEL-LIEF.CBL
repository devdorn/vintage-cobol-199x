      * Dateibeschreibung für LIEFERANTENSTAMM
      * COPY-Element: Sel-Lief.CBL      

           select Liefer assign to "LIEFER.DAT"
                  organization is indexed
                  access mode  is dynamic
                  record key   is Lief-Nr
                  file status is Lieferant-Status
                  alternate record key is Name-1
                                       with duplicates.
