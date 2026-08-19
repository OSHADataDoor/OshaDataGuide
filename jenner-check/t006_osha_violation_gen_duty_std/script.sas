/* --------------------------------------------------------------------
   IMPORT OSHA VIOLATION GEN DUTY STD FILE INTO SAS DATASET
   (Jenner compatibility bundle — adapted from
    SAS/osha_violation_gen_duty_std_sas.sas)

   Original input:  osha_violation_gen_duty_std.csv, downloaded from
   http://ogesdw.dol.gov/views/data_summary.php via the &location macro
   variable and an INFILE statement. The original LRECL=18933 exists to
   accommodate very long free-text General Duty Clause citation
   narratives in line_text.

   Adaptation for this bundle only: the INFILE/&location mechanism is
   replaced with an inline DATALINES block of 8 synthetic citation-text
   rows shaped to the same LENGTH/FORMAT/INFORMAT/INPUT layout as the
   original script, using the comma-delimited variant the original
   script documents as its non-Unix alternative (DLM=',' MISSOVER DSD).
   Every LENGTH/FORMAT/INFORMAT/LABEL/INPUT statement below is copied
   unmodified from the original file.
   -------------------------------------------------------------------- */

DATA WORK.osha_violation_gen_duty_std;
    LENGTH
        activity_nr        8
        citation_id      $ 7
        line_nr            6
        line_text        $ 80 ;
    FORMAT
        activity_nr      BEST9.
        citation_id      $CHAR7.
        line_nr          BEST6.
        line_text        $CHAR80. ;
    INFORMAT
        activity_nr      BEST9.
        citation_id      $CHAR7.
        line_nr          BEST6.
        line_text        $CHAR80. ;
    LABEL
        activity_nr='Activity NR'
        citation_id='Citation ID'
        line_nr='Line NR'
        line_text='Line Text';
    INFILE DATALINES
        DLM=','
        MISSOVER
        DSD ;
    INPUT
        activity_nr      : ?? BEST9.
        citation_id      : $CHAR7.
        line_nr          : ?? BEST6.
        line_text        : $CHAR80. ;
DATALINES;
900003,C003001,1,"The employer did not furnish employment free from recognized hazards"
900003,C003001,2,"that were causing or likely to cause death or serious physical harm."
900003,C003001,3,"Employees handling benzene were not provided adequate ventilation."
900007,C007001,1,"The employer failed to develop and implement adequate written"
900007,C007001,2,"procedures for process safety management of highly hazardous"
900007,C007001,3,"chemicals as required under the General Duty Clause."
900012,C012001,1,"Employees working near unguarded rotating machinery parts were"
900012,C012001,2,"exposed to a recognized amputation hazard during normal operation."
;
RUN;

PROC PRINT DATA=WORK.osha_violation_gen_duty_std LABEL;
    TITLE "OSHA Violation Gen Duty Std import (Jenner compatibility bundle)";
RUN;

PROC SORT DATA=WORK.osha_violation_gen_duty_std OUT=WORK.gds_sorted;
    BY activity_nr citation_id line_nr;
RUN;

PROC PRINT DATA=WORK.gds_sorted LABEL;
    TITLE "OSHA Violation Gen Duty Std: sorted narrative lines";
RUN;
