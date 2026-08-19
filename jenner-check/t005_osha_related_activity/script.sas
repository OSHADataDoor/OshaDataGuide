/* --------------------------------------------------------------------
   IMPORT OSHA RELATED ACTIVITY FILE INTO SAS DATASET
   (Jenner compatibility bundle — adapted from
    SAS/osha_related_activity_sas.sas)

   Original input:  osha_related_activity.csv, downloaded from
   http://ogesdw.dol.gov/views/data_summary.php via the &location macro
   variable and an INFILE statement.

   Adaptation for this bundle only: the INFILE/&location mechanism is
   replaced with an inline DATALINES block of 10 synthetic rows shaped
   to the same LENGTH/FORMAT/INFORMAT/INPUT layout as the original
   script, using the comma-delimited variant the original script
   documents as its non-Unix alternative (DLM=',' MISSOVER DSD). Every
   LENGTH/FORMAT/INFORMAT/LABEL/INPUT statement below is copied
   unmodified from the original file.
   -------------------------------------------------------------------- */

DATA WORK.osha_related_activity;
    LENGTH
        activity_nr        8
        rel_type         $ 1
        rel_act_nr         8
        rel_safety       $ 1
        rel_health       $ 1 ;
    FORMAT
        activity_nr      BEST9.
        rel_type         $CHAR1.
        rel_act_nr       BEST9.
        rel_safety       $CHAR1.
        rel_health       $CHAR1. ;
    INFORMAT
        activity_nr      BEST9.
        rel_type         $CHAR1.
        rel_act_nr       BEST9.
        rel_safety       $CHAR1.
        rel_health       $CHAR1. ;
    LABEL
        activity_nr='Activity NR'
        rel_type='Related Activity Type'
        rel_act_nr='Related Activity NR'
        rel_safety='Related Activity Safety'
        rel_health='Related Activitiy Health';
    INFILE DATALINES
        DLM=','
        MISSOVER
        DSD ;
    INPUT
        activity_nr      : ?? BEST9.
        rel_type         : $CHAR1.
        rel_act_nr       : ?? BEST9.
        rel_safety       : $CHAR1.
        rel_health       : $CHAR1. ;
DATALINES;
900001,R,900002,Y,N
900002,R,900001,Y,N
900003,C,900004,N,Y
900004,C,900003,N,Y
900005,R,900006,Y,N
900006,R,900005,Y,N
900007,C,,N,Y
900008,R,900009,Y,N
900009,R,900008,Y,N
900010,C,,N,Y
;
RUN;

PROC PRINT DATA=WORK.osha_related_activity LABEL;
    TITLE "OSHA Related Activity import (Jenner compatibility bundle)";
RUN;

PROC FREQ DATA=WORK.osha_related_activity;
    TABLES rel_type rel_safety rel_health;
    TITLE "OSHA Related Activity: type/safety/health distribution";
RUN;
