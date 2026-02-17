       IDENTIFICATION DIVISION.
       PROGRAM-ID.    P8-1-6.
       ENVIRONMENT DIVISION.
       CONFIGURATION SECTION.
       SPECIAL-NAMES.
           DECIMAL-POINT IS COMMA.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
      *****************************************************************
       01 EINGABE-MASKE.
          05 FILLER                PIC X(597).
          05 ABSCHREIBUNGSBETRAG   PIC ZZZ.ZZ9,99.
          05 FILLER                PIC X(150).
          05 DAUER                 PIC Z9.
      *****************************************************************
       01 RECHENFELD-1             PIC 9(6)V99.
       01 RECHENFELD-2             PIC 99.
       01 ERGEBNIS                 PIC 9(6)V99.
       01 JAEHRLICHE-ABSCHREIBUNG  PIC ZZZ.ZZ9,99.
      *****************************************************************
      *Die folgenden Felder müssen definiert sein, wenn mit dem
      *Maskengenerator FORMS Bildschirmmasken erstellt werden und dem
      *Bildschirm Attribute zugewiesen werden. Diese Definitionen haben
      *wir der Einfachheit halber aus dem Programm SKELETON.CBL der
      *Fa. MICROFOCUS kopiert.

       01  SCREEN-IO           PIC X               VALUE X"B7".
       01  WRITE-ATTR          PIC 99      COMP    VALUE 3.
       01  FORM-PARAMS.
           03 IO-LENGTH        PIC 9(4)    COMP.
           03 SCREEN-OFFSET    PIC 9(4)    COMP.
           03 BUFFER-OFFSET    PIC 9(4)    COMP.
      *****************************************************************
      *Kopieren der Bildschirmmaske. Die COPY-Anweisung wird
      *vom Compiler automatisch in dem Moment erzeugt, in dem der
      *Maskengenerator FORMS die Datendefinitionen erstellt.
      *Die COPY-Anweisung wird in  d i e  Zeile des Programms
      *"gebracht", in der der CURSOR steht.
      *In der Compilierungsliste steht statt der COPY-Anweisung die
      *Maskendefinietion.
           COPY "MASKE.DDS".
      *****************************************************************
       PROCEDURE DIVISION.
       ABSCHREIBUNG SECTION.
       ABSCHR.
           PERFORM MASKE.
           PERFORM HAUPTTEIL.
           STOP RUN.
      *****************************************************************
      *Die folgenden Anweisungen erstellt der Maskengenerator FORMS
      *automatisch, wenn wir die Funktion zum Erzeugen der Anweisungen
      *ansteuern.
      *Damit die Anweisungen an die richtige Stelle kommen, muß der
      *der CURSOR an  d e r  Stelle der PROCEDURE DIVISION stehen, an
      *der diese Anweisungen im Programm erscheinen sollen.

       MASKEN SECTION.
       MASKE.
           DISPLAY SPACE UPON CRT.
           MOVE 2000 TO IO-LENGTH.
           MOVE 1 TO SCREEN-OFFSET BUFFER-OFFSET.
           CALL SCREEN-IO USING WRITE-ATTR FORM-PARAMS    MASKE-00-ATTR.
           DISPLAY    MASKE-00 UPON CRT.
       MASKE-END.
           EXIT.
      *****************************************************************
       HAUPTTEIL SECTION.
       HAUPT.
           ACCEPT EINGABE-MASKE AT 0101.
           MOVE ABSCHREIBUNGSBETRAG TO RECHENFELD-1.
           MOVE DAUER TO RECHENFELD-2.
           DIVIDE RECHENFELD-1 BY RECHENFELD-2 GIVING ERGEBNIS.
           MOVE ERGEBNIS TO JAEHRLICHE-ABSCHREIBUNG.
           DISPLAY JAEHRLICHE-ABSCHREIBUNG AT 1238.
       HAUPT-ENDE.
           EXIT.
