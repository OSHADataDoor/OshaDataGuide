/* --------------------------------------------------------------------
   IMPORT OSHA ACCIDENT FILE INTO SAS DATASET
   (Jenner compatibility bundle — adapted from SAS/osha_accident_sas.sas)

   Original input:  osha_accident.csv, downloaded from
   http://ogesdw.dol.gov/views/data_summary.php via the &location macro
   variable and an INFILE statement.

   Adaptation for this bundle only: the INFILE/&location mechanism is
   replaced with an inline DATALINES block of 12 synthetic rows shaped
   to the same LENGTH/FORMAT/INFORMAT/INPUT layout as the original
   script, using the comma-delimited variant the original script
   documents as its non-Unix alternative (DLM=',' MISSOVER DSD). Every
   LENGTH/FORMAT/INFORMAT/LABEL/INPUT statement below is copied
   unmodified from the original file.
   -------------------------------------------------------------------- */

DATA WORK.osha_accident;
    LENGTH
        summary_nr         8
        report_id          8
        event_date         8
        event_time         8
        event_desc       $ 60
        event_keyword    $ 200
        const_end_use    $ 1
        build_stories      8
        nonbuild_ht        8
        project_cost     $ 1
        project_type     $ 1
        sic_list         $ 40
        fatality         $ 1
        state_flag       $ 1
        abstract_text    $ 1 ;
    FORMAT
        summary_nr       BEST9.
        report_id        BEST7.
        event_date       DATETIME18.
        event_time       BEST8.
        event_desc       $CHAR60.
        event_keyword    $CHAR200.
        const_end_use    $CHAR1.
        build_stories    BEST4.
        nonbuild_ht      BEST4.
        project_cost     $CHAR1.
        project_type     $CHAR1.
        sic_list         $CHAR40.
        fatality         $CHAR1.
        state_flag       $CHAR1.
        abstract_text    $CHAR1. ;
    INFORMAT
        summary_nr       BEST9.
        report_id        BEST7.
        event_date       DATETIME18.
        event_time       BEST8.
        event_desc       $CHAR60.
        event_keyword    $CHAR200.
        const_end_use    $CHAR1.
        build_stories    BEST4.
        nonbuild_ht      BEST4.
        project_cost     $CHAR1.
        project_type     $CHAR1.
        sic_list         $CHAR40.
        fatality         $CHAR1.
        state_flag       $CHAR1.
        abstract_text    $CHAR1. ;
    LABEL
        summary_nr='Summary NR'
        report_id='Report ID'
        event_date='Event Date'
        event_time='Event Time'
        event_desc='Event Description'
        event_keyword='Event Keyword'
        const_end_use='Construction End Use'
        build_stories='Stories in Building'
        nonbuild_ht='Non Building Height'
        project_cost='Project Cost'
        project_type='Project Type'
        sic_list='SIC List'
        fatality='Fatality'
        state_flag='State Flag'
        abstract_text='Abstract text';
    INFILE DATALINES
        DLM=','
        MISSOVER
        DSD ;
    INPUT
        summary_nr       : ?? BEST9.
        report_id        : ?? BEST7.
        event_date       : ?? ANYDTDTM19.
        event_time       : ?? BEST8.
        event_desc       : $CHAR60.
        event_keyword    : $CHAR200.
        const_end_use    : $CHAR1.
        build_stories    : ?? BEST4.
        nonbuild_ht      : ?? BEST4.
        project_cost     : $CHAR1.
        project_type     : $CHAR1.
        sic_list         : $CHAR40.
        fatality         : $CHAR1.
        state_flag       : $CHAR1.
        abstract_text    : $CHAR1. ;
DATALINES;
100001,55001,01JAN2015:08:15:00,0815,Worker fell from scaffold,fall scaffold,1,3,,1,1,1521,N,C,Y
100002,55002,03JAN2015:13:40:00,1340,Struck by falling object,struck-by object,1,1,,2,2,1731,N,T,Y
100003,55003,05JAN2015:09:05:00,0905,Employee caught in machine,caught-in machine,,,,1,1,3559,Y,O,Y
100004,55004,07JAN2015:16:20:00,1620,Electrical shock during repair,electrical shock,,,,1,1,1731,N,N,Y
100005,55005,10JAN2015:11:00:00,1100,Trench collapse burying worker,trench collapse,1,,12,1,1,1611,Y,P,Y
100006,55006,12JAN2015:07:45:00,0745,Forklift overturned,forklift overturn,,,,2,1,4213,N,I,Y
100007,55007,14JAN2015:15:10:00,1510,Chemical exposure in tank,chemical exposure,,,,1,1,2911,N,L,Y
100008,55008,16JAN2015:10:30:00,1030,Fall from roof edge,fall roof,1,2,,1,1,1761,Y,F,Y
100009,55009,18JAN2015:14:55:00,1455,Crane load dropped on worker,struck-by crane,1,,,1,1,1794,N,W,Y
100010,55010,20JAN2015:08:00:00,0800,Fire during welding operation,fire welding,,,,1,1,3441,N,M,Y
100011,55011,22JAN2015:12:15:00,1215,Amputation on press machine,amputation press,,,,1,2,3469,N,I,Y
100012,55012,24JAN2015:09:40:00,0940,Slip on wet warehouse floor,slip fall,,,,2,1,4225,N,G,Y
;
RUN;

PROC PRINT DATA=WORK.osha_accident LABEL;
    TITLE "OSHA Accident import (Jenner compatibility bundle)";
RUN;

PROC FREQ DATA=WORK.osha_accident;
    TABLES state_flag fatality;
    TITLE "OSHA Accident: state_flag and fatality distribution";
RUN;
