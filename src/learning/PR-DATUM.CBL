000010*****************************************************
000020* Das aktuelle Maschinendatum holen und in die
000030* Form tt.mm.jj wandeln.
000040*
000050* Datei: PR-DATUM.CBL
000060*****************************************************
000070
000080     ACCEPT SYS-DATUM FROM DATE.
000090     MOVE SYS-JJ TO AKT-JJ.
000100     MOVE SYS-MM TO AKT-MM.
000110     MOVE SYS-TT TO AKT-TT.
000120
000130*****************************************************
