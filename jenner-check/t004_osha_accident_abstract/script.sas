/* --------------------------------------------------------------------
   IMPORT OSHA ACCIDENT ABSTRACT FILE INTO SAS DATASET
   (Jenner compatibility bundle — adapted from
    SAS/osha_accident_abstract_sas.sas)

   Original input:  osha_accident_abstract.csv, downloaded from
   http://ogesdw.dol.gov/views/data_summary.php via the &location macro
   variable and an INFILE statement.

   Adaptation for this bundle only: the INFILE/&location mechanism is
   replaced with an inline DATALINES block of 10 synthetic narrative
   rows shaped to the same LENGTH/FORMAT/INFORMAT/INPUT layout as the
   original script, using the comma-delimited variant the original
   script documents as its non-Unix alternative (DLM=',' MISSOVER DSD).
   Every LENGTH/FORMAT/INFORMAT/LABEL/INPUT statement below is copied
   unmodified from the original file.
   -------------------------------------------------------------------- */

DATA WORK.osha_accident_abstract;
    LENGTH
        summary_nr         8
        line_nr            4
        abstract_text    $ 80 ;
    FORMAT
        summary_nr       BEST9.
        line_nr          BEST4.
        abstract_text    $CHAR80. ;
    INFORMAT
        summary_nr       BEST9.
        line_nr          BEST4.
        abstract_text    $CHAR80. ;
    LABEL
        summary_nr='Summary NR'
        line_nr='Line NR'
        abstract_text='Abstract text' ;
    INFILE DATALINES
        DLM=','
        MISSOVER
        DSD ;
    INPUT
        summary_nr       : ?? BEST9.
        line_nr          : ?? BEST4.
        abstract_text    : $CHAR80. ;
DATALINES;
100001,1,"Employee #1 was installing roof sheathing on new construction when"
100001,2,"he lost his balance and fell approximately 14 feet to the ground."
100002,1,"Employee #1 was struck by a section of steel pipe that fell from a"
100002,2,"forklift being operated nearby. Employee sustained head injury."
100003,1,"Employee #1 reached into an unguarded conveyor to clear a jam and"
100003,2,"his glove was caught, pulling his hand into the machine."
100004,1,"Employee #1 was performing electrical repairs on an energized panel"
100004,2,"without lockout/tagout and received an electrical shock."
100005,1,"Employee #1 was working in a 12-foot trench that had not been"
100005,2,"shored when the trench wall collapsed, burying him to the chest."
;
RUN;

PROC PRINT DATA=WORK.osha_accident_abstract LABEL;
    TITLE "OSHA Accident Abstract import (Jenner compatibility bundle)";
RUN;

PROC SORT DATA=WORK.osha_accident_abstract OUT=WORK.abstract_sorted;
    BY summary_nr line_nr;
RUN;

PROC PRINT DATA=WORK.abstract_sorted LABEL;
    TITLE "OSHA Accident Abstract: sorted by summary_nr/line_nr";
RUN;
