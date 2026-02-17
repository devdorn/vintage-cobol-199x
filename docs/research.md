# Research & Findings - COBOL Archive

This document tracks technical discoveries and analysis results made during the preparation of the vintage COBOL codebase archive.

## COBOL Code Rescue Plan (Bereinigungsplan)

**Status:** Completed (2026-02-17)

### Summary of Reorganization
The codebase was found to be a mixture of coursework, vendor samples, and personal projects. It was reorganized into a clean structure for archiving:
- **`src/personal/orp4`**: Inventory/Order system for "Müller & Maier" (Original source files, screens, and data structures).
- **`src/utilities`**: Original tools like `BINTEC.CBL` (Log analysis) and `rsatz.cbl`.
- **`src/learning`**: Solutions for the SGD COBOL course (1997), identified by author `DORN301639`.
- **`SAMPLES`**: Industry samples from Micro Focus.

### Cleanup Actions
- All binary and intermediate files (`.EXE`, `.INT`, `.GNT`, `.IDY`, `.LBR`) were removed to create a source-only Git repository.
- Temporary files and legacy backup files (`.bak`) were purged.

---

## .DP Files (DigitalPaper)

**Finding Date:** 2026-02-17

### Description
The directory `CGDOCS` contains files with the `.DP` extension (e.g., `CGSQLDOC.DP`). These are binary documents that do not correspond to standard COBOL source or data formats.

### Technical Analysis
- **File Header:** `DPL2` (Hex: `44 50 4C 32`) - Indicates the **DigitalPaper** layout format.
- **Internal Strings:** References to "Common Ground Viewer", "ProViewer", and "No Hands Software".
- **Origin:** DigitalPaper was a document format developed by **No Hands Software** in the mid-1990s as a competitor to Adobe PDF.
- **Purpose:** These files are most likely technical documentation (Manuals/Guides) for the COBOL tools or the specific SQL implementations used at the time.

### How to View
To open these files, the original **Common Ground Viewer** for Windows 3.x/95/98 is required. Modern PDF readers or text editors cannot display the content properly. The directory name `CGDOCS` likely stands for **Common Ground Documents**.

---

## Root Directory Analysis (Residual Files)

**Analysis Date:** 2026-02-17

### Source Code Findings
- **Coursework Leftovers:** 
    - `UP02.CBL` / `UP2KONST.CBL`: Solutions for SGD Lehrbrief CBL09.
    - Subdirectories `P10-4-X` and `P9-2-1` contain further exercise modules.
- **`src/utilities` & Tools:** 
    - `ZEILEN-N.CBL` / `ZEILEN_N.CBL`: A utility for automatic line numbering of COBOL source files, authored by **Latt Christophe**.
    - `test.cbl`: A small experiment by B. Dorn (1998) to call the DOS command prompt (`command.com`) from COBOL.
- **Data Files Mislabeled as `.CBL`:**
    - `KUNDEN.CBL` / `KUNDEN.IDX`: Located in [**`src/learning`**](file:///Users/bdorn/Code/Legacy/199x/Prg/COBOL/src/learning/). These are **Indexed Data Files** (Micro Focus format) containing customer records. They are referenced in several exercise programs (e.g., `P7-D-2.CBL`) via `ASSIGN TO "KUNDEN.CBL"`.

### System & Meta-Information
- **`src/utilities/aktuell.log` / `src/utilities/BINTEC.TXT`**: Runtime artifacts from the `BINTEC.CBL` log processing utility.
- **`src/utilities/PCOBENV.BAT`**: A batch file used in the 90s to set up the Micro Focus DOS environment.

---

## Character Encoding (Umlauts)

**Status:** Completed (2026-02-17)

### Summary
The legacy files (originally in Code Page 850) were successfully converted to **UTF-8** to ensure correct display of German umlauts in modern environments and on GitHub.

### Conversion Details
All text-based files (`.CBL`, `.SRN`, `.SS`, `.MSG`, `.LST`, `.DOC`, `.TUT`, `.TXT`) were processed using `iconv`.

---

## Author Attribution & Originality

**Analysis Date:** 2026-02-17

### Identified Personal Code
The following identifiers have been confirmed as belonging to **Bernhard Dorn**:
- `AUTHOR. B.Dorn.`
- `AUTHOR. DORN301639.` (SGD Student ID)
- Workspace Path: `C:\MFCOBOL\DORN\`

**Confirmed Original Files:**
- **src/utilities:** `BINTEC.CBL`, `rsatz.cbl`, `test.cbl`
- **src/learning:** `ANALYSE.CBL`, `ANALYSE2.CBL`, `P3-D-3.CBL`
- **src/personal/orp4:** Entire project (tied to `DORN` workspace).

### External & Template Code
The following files were identified as third-party or generic templates:
- **`src/utilities/ZEILEN-N.CBL`**: Authored by **Latt Christophe**.
- **`src/learning/P3-D-1.CBL`**: Authored by **PROG-PROG** (Template).
- **`src/learning/P3-D-2.CBL`**: Authored by **PROG-PROG** (Template).

---

## Known Issues & Limitations

### Greek Text Encoding (r.txt / RSATZ1.TXT)
The files `r.txt` and `RSATZ1.TXT` contain translations of chemical risk phrases (R-Sätze). The Greek translations were originally rendered using a 1990s "font hack" (modifying box-drawing characters like `╬` and `▄`). Since this mapping is non-standard and the original DOS font is unavailable, some Greek passages remain garbled. 

**Decision:** These files are preserved in their current state as authentic artifacts of the era, as they contain standard data rather than original program logic.
