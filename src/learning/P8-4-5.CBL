       IDENTIFICATION DIVISION.
       PROGRAM-ID.    P8-4-5.
       ENVIRONMENT DIVISION.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
      *----------------------------------------------------
       01  TAGESDATUM.
           05 JJ PIC 99.
           05 MM PIC 99.
           05 TT PIC 99.
      *----------------------------------------------------
       01  DRUCKDATUM.
           05 TT PIC 99.
           05 FILLER PIC X VALUE ".".
           05 MM PIC 99.
           05 FILLER PIC X VALUE ".".
           05 JJ PIC 99.
      *----------------------------------------------------
       LINKAGE SECTION.
       01  UEBERGABEDATUM PIC 9(8).
      *----------------------------------------------------
       PROCEDURE DIVISION USING UEBERGABEDATUM.
       DATUM SECTION.
       DAT.
           ACCEPT TAGESDATUM FROM DATE.
           MOVE CORR TAGESDATUM TO DRUCKDATUM.
           MOVE DRUCKDATUM TO UEBERGABEDATUM.
       DAT-ENDE.
           EXIT PROGRAM.
