       Identification Division.
       Program-Id. Eklfst.
      *****************************************************************
      *    Unterprogramm Lieferantenstamm                             *
      *****************************************************************

       Environment Division.
       Configuration Section.
       Source-Computer. IBM-PC.
       Object-Computer. IBM-PC.

        special-names.
               decimal-point is comma.

       Input-Output Section.
       File-Control.

      ******************************************************************
      *       Copy-Element:  Select-Klausel für Lieferantenstamm
      ******************************************************************
       copy "Sel-Lief".

      *-----------------------------------------------------------------
       Data Division.
       File Section.

      ******************************************************************
      *       Copy-Element:  FD-Klausel für Lieferantenstamm
      ******************************************************************

       copy "FD-Lief".

      ******************************************************************
      *       Copy-Element:  Satzbeschreibung Lieferantenstamm
      ******************************************************************

       copy "S-Lief".

      *-----------------------------------------------------------------

       Working-Storage Section.

      ******************************************************************
      *       Copy-Element:  Tabellenbeschreibung für Lieferan.cbl
      ******************************************************************

       copy "Lieferan".

      *-----------------------------------------------------------------


       77  Auswahl                 Pic XX      Value Space.
       77  Funktion                Pic X(20)   Value Space.
       77  Lösch-Kz                Pic X       Value "N".
       77  Fehler-Kz               Pic X       Value space.
       77  Lief-Kz                 Pic X       Value space.
       77  Gesehen                 Pic XX      Value space.

       01  Lieferant-Status        Pic 99 Value zero.
           88  Open-ok             Value zero 05.
           88  Lief-da             Value zero.
           88  Lief-nicht-da       Value 23.


      ******************************************************************
      *               Übergabebereich
      ******************************************************************

       Linkage Section.

       01  Tagesdatum.
           05  ttag        Pic 99.
           05  filler      Pic x value ".".
           05  tmon        Pic 99.
           05  filler      pic x value ".".
           05  tjah        pic 99.

      ******************************************************************

       Screen Section.
       COPY "LIEFMEN.ss".
      *-----------------------------------------------------------------


       Procedure Division Using Tagesdatum.

       Perform Vorlauf.

       Perform Verarbeitung until Lief-Nr= 999999.

       Perform Nachlauf.

       Exit Program.
      *-----------------------------------------------------------------

       Vorlauf Section.
       Vor-1000.

       display space upon crt.
       open i-o Liefer.

       if open-ok
           then continue
           else continue
       end-If.

       initialize Lief-Satz.

       Perform Vorbesetzung.

      *-----------------------------------------------------------------


       Verarbeitung Section.
       Ver-1000.

           display G-Liefmen.
           accept G-Liefmen.
           move space to Funktion.
           move space to Fehler-kz.
      *-----------------------------------------------------------------

       Lief-In-Tbl.

           If Lief-Nr not = 999999

               set I-Lief to 1

               search Lieferant
                   at end perform F-Nichtda
                   when Liefnum (I-Lief) = Lief-Nr
                   move Liefbez (I-Lief) to Lief-Match Name-1
               end-search

                If Fehler-Kz not = "J"
                    Read Liefer
                    End-Read

                   If Lief-nicht-da
                       then move "N" to Lief-Kz
                       move"** Neuanlage **" to Funktion
                    else move "A" to Lief-kz
                    end-if

                    Evaluate Lief-kz
                       when "N" Perform Lief-Neu
                       when "A" Perform Lief-Aenloe
                       when other Perform F-LiefKZ
                     End-Evaluate

               End-If

             End-If.

      *-----------------------------------------------------------------

       Lief-Neu Section.
           perform Plausi.

           If Name-1   = space
           or PLZ      = space
           or Ort      = space
               Perform F-Plausi
           end-if

           If Fehler-kz not =space
               then
               move space to Fehler-Kz
               else
               write Lief-Satz
               end-write

            if lieferant-status = zero
               then display space upon crt
               initialize Lief-Satz
               perform Vorbesetzung
             else  perform f-Schreiben
            end-If

         end-If.
      *-----------------------------------------------------------------

       Lief-Aenloe Section.
           move "** Ändern/Löschen **" to Funktion.
           display G-Liefmen.
           accept G-Liefmen.
           If Lösch-Kz = "J"
               then perform Lief-Loesch
               else perform Lief-Aendern
           end-if.
      *-----------------------------------------------------------------

       Lief-Aendern Section.
           Perform Plausi.

           if Name-1   = space
           or PLZ      = space
           or Ort      = space
               Perform F-Plausi
           end-if.

           If Fehler-kz not = space
               then move space to Fehler-kz
               else rewrite Lief-Satz
                   end-rewrite
               If Lieferant-Status = zero
                   then display space upon crt
                   initialize Lief-Satz
                   perform Vorbesetzung
                   Display "** Lieferant wurde geändert **" at 2010
               else  perform f-Schreiben

            end-If
           end-if.
      *-----------------------------------------------------------------


       Lief-Loesch Section.

           move "** Löschen **" to Funktion.
           display G-Liefmen.
           accept G-Liefmen.
           If Lösch-Kz = "J"
      *       perfrom Lösch-Prüf.
      *       **** erst wenn Artikelstamm erfaßt.
      *
      *
      *    end-if.

           Evaluate Lösch-Kz
                   when "J" delete Liefer
                            end-delete
           End-Evaluate

               If Lieferant-Status = zero
                   then display space upon crt
                   initialize Lief-Satz
                   perform Vorbesetzung
                   Display "** Lieferant wurde gelöscht **" at 2010
                   else  perform F-Löschen
               end-If.
      *-----------------------------------------------------------------
       Plausi Section.
           If Lösch-Kz = "N"
           or Lösch-Kz = "J"
               then continue
               else perform F-Löschkz
                    move "J" to Fehler-Kz
            End-If.

            If Vst-Abzug ="N"
            OR Vst-Abzug ="J"
               then continue
               else Perform F-Vst
                   move "J" to Fehler-KZ
             End-If.

            If Best-Sperre ="N"
            OR Best-Sperre ="J"
               then continue
               else Perform F-Best-Sperre
                   move "J" to Fehler-KZ
             End-If.

            If Kondit > zero
            OR Kondit < 51
               then continue
               else Perform F-Kondit
                   move "J" to Fehler-KZ
             End-If.

            If Waehrung > zero
            OR Waehrung < 5
               then continue
               else Perform F-Waehr
                   move "J" to Fehler-KZ
             End-If.

            If Sprache > zero
            OR Sprache < 5
               then continue
               else Perform F-Sprache
                   move "J" to Fehler-KZ
             End-If.

      *------------------------------------------------------------

       Vorbesetzung Section.

           move "N" to Lösch-kz.
           move "J" to Vst-Abzug.
           move "N" to Best-Sperre.
           move 1 to Kondit.
           move 1 to Waehrung.
           move 1 to Sprache.
      *-----------------------------------------------------------------

       F-Nichtda Section.

            move "J" to Fehler-Kz.
            Display "** Lieferant nicht vorhanden **" at 2310.
            Accept gesehen at 2375.

       F-LiefKz Section.
            display
            "** ungültiges Lief-Kz, Programmfehler ! **" at 2310.
            Accept gesehen at 2375.

       F-Löschkz Section.
          display
          "** Ungültiges Löschkennzeichen (nur J oder N) **" at 2310.
          accept gesehen at 2375.
          move space to Lösch-Kz.

       F-Schreiben Section.
          display
          "** Fehler beim Schreiben des Datensatzes **" at 2310.
          accept gesehen at 2375.
          Move zero to Lieferant-Status.

       F-Plausi Section.
          display
          "** Nicht alle Pflichtfelder gefüllt **" at 2310.
          accept gesehen at 2375.

       F-Vst Section.
          display
          "** Kennzeichen Vorsteuer-Abzug falsch (Nur J/N) **" at 2310.
          accept gesehen at 2375.
          move space to Vst-Abzug.

       F-Best-Sperre Section.
          display
          "** KZ Bestell-Sperre falsch ( Nur J/N )**" at 2310.
          accept gesehen at 2375.
          move space to Best-Sperre.

       F-Kondit Section.
          display
          "** Ungültige Zahlungskonditionen (01 bis 50) **" at 2310.
          accept gesehen at 2375.
          move zero to Kondit.

       F-Waehr Section.
          display
          "** Ungültige Währung ( 1 bis 4 )  **" at 2310.
          accept gesehen at 2375.
          move zero to Waehrung.

       F-Sprache Section.
          display
          "** Ungültiger Sprachschlüssel ( 1 bis 4 ) **" at 2310.
          accept gesehen at 2375.
          move zero to Sprache.

       F-Löschen Section.
          display
          "** Fehler beim Löschen **" at 2310.
          accept gesehen at 2375.
          move zero to Lieferant-Status.

      *-----------------------------------------------------------------
       Nachlauf Section.
       Nach-1000.

       display space upon crt.
       close Liefer.
