       Identification Division.
       Program-Id. Einhmen.
      ******************************************************************
      *   Einkauf-Hauptmenü der Firma Müller & Maier
      ******************************************************************

       Environment Division.
       Configuration Section.
       Source-Computer. IBM-PC.
       Object-Computer. IBM-PC.

        special-names.
               decimal-point is comma.

      *-----------------------------------------------------------------

       Working-Storage Section.

       77  Auswahl         Pic XX      Value Space.
       77  Meldung         Pic X(65)   Value Space.

       01  Tagesdatum.
           05  ttag        Pic 99.
           05  filler      Pic x value ".".
           05  tmon        Pic 99.
           05  filler      pic x value ".".
           05  tjah        pic 99.

       01  Sdatum.
           05  sjah        pic 99.
           05  smon        Pic 99.
           05  stag        Pic 99.

       Screen Section.
       COPY "EINHMEN.ss".

       Procedure Division.

       Perform Vorlauf.
       Perform Verarbeitung until Auswahl="E".
       Perform Nachlauf.
       Stop Run.
      *-----------------------------------------------------------------

       Vorlauf Section.
       display space upon crt.
       accept Sdatum from date.

       move stag   to ttag.
       move smon   to tmon.
       move sjah   to tjah.

      *-----------------------------------------------------------------

       Verarbeitung Section.
       Ver-1000.

           display G-Einhmen.
           accept G-Einhmen.
           move function upper-case (Auswahl) to Auswahl.

           Evaluate Auswahl

               when "E " continue
               when "L " call "eklfst" using Tagesdatum
               when "A " perform ekar-lfst
               when "DL" perform ekdl-lst
               when "DA" perform ekda-lst
               when other Perform Fehler

          End-Evaluate.
      *-----------------------------------------------------------------

       Fehler Section.
       F-1000.
       move "Bitte richtige Auswahl: L A DL DA oder E" to Meldung.

      *-----------------------------------------------------------------

       ekar-lfst.
       move "Artikel eines Lieferanten" to Meldung.
       ekar-lfst-Ende.

       ekdl-lst.
       move "Drucken Lieferant pro Artikel" to Meldung.
       ekdl-lst-Ende.

       ekda-lst.
       move "Drucken Artikel pro Lieferant" to Meldung.
       ekda-lst-Ende.


       Nachlauf Section.
       Nach-1000.

       move space to Meldung.
       display space upon crt.
