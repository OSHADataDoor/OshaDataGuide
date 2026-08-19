/* --------------------------------------------------------------------
   IMPORT OSHA VIOLATION FILE INTO SAS DATASET
   (Jenner compatibility bundle — adapted from SAS/osha_violation_sas.sas)

   Original input:  osha_violation.csv, downloaded from
   http://ogesdw.dol.gov/views/data_summary.php via the &location macro
   variable and an INFILE statement.

   Adaptation for this bundle only: the INFILE/&location mechanism is
   replaced with an inline DATALINES block of 10 synthetic citation rows
   shaped to the same LENGTH/FORMAT/INFORMAT/INPUT layout as the original
   script, using the comma-delimited variant the original script
   documents as its non-Unix alternative (DLM=',' MISSOVER DSD). Every
   LENGTH/FORMAT/INFORMAT/LABEL/INPUT statement below is copied
   unmodified from the original file.
   -------------------------------------------------------------------- */

DATA WORK.osha_violation;
    LENGTH
        activity_nr        8
        citation_id      $ 7
        delete_flag      $ 1
        standard         $ 22
        viol_type        $ 1
        issuance_date      8
        abate_date         8
        abate_complete   $ 1
        current_penalty    8
        initial_penalty    8
        contest_date       8
        final_order_date   8
        nr_instances       8
        nr_exposed         8
        rec              $ 1
        gravity            8
        emphasis         $ 1
        hazcat           $ 10
        fta_insp_nr        8
        fta_issuance_date   8
        fta_penalty        8
        fta_contest_date   8
        fta_final_order_date   8
        hazsub1          $ 4
        hazsub2          $ 4
        hazsub3          $ 4
        hazsub4          $ 4
        hazsub5          $ 4 ;
    FORMAT
        activity_nr      BEST9.
        citation_id      $CHAR7.
        delete_flag      $CHAR1.
        standard         $CHAR22.
        viol_type        $CHAR1.
        issuance_date    YYMMDD10.
        abate_date       YYMMDD10.
        abate_complete   $CHAR1.
        current_penalty  BEST10.
        initial_penalty  BEST10.
        contest_date     YYMMDD10.
        final_order_date YYMMDD10.
        nr_instances     BEST5.
        nr_exposed       BEST5.
        rec              $CHAR1.
        gravity          BEST2.
        emphasis         $CHAR1.
        hazcat           $CHAR10.
        fta_insp_nr      BEST9.
        fta_issuance_date YYMMDD10.
        fta_penalty      BEST10.
        fta_contest_date YYMMDD10.
        fta_final_order_date YYMMDD10.
        hazsub1          $CHAR4.
        hazsub2          $CHAR4.
        hazsub3          $CHAR4.
        hazsub4          $CHAR4.
        hazsub5          $CHAR4. ;
    INFORMAT
        activity_nr      BEST9.
        citation_id      $CHAR7.
        delete_flag      $CHAR1.
        standard         $CHAR22.
        viol_type        $CHAR1.
        issuance_date    YYMMDD10.
        abate_date       YYMMDD10.
        abate_complete   $CHAR1.
        current_penalty  BEST10.
        initial_penalty  BEST10.
        contest_date     YYMMDD10.
        final_order_date YYMMDD10.
        nr_instances     BEST5.
        nr_exposed       BEST5.
        rec              $CHAR1.
        gravity          BEST2.
        emphasis         $CHAR1.
        hazcat           $CHAR10.
        fta_insp_nr      BEST9.
        fta_issuance_date YYMMDD10.
        fta_penalty      BEST10.
        fta_contest_date YYMMDD10.
        fta_final_order_date YYMMDD10.
        hazsub1          $CHAR4.
        hazsub2          $CHAR4.
        hazsub3          $CHAR4.
        hazsub4          $CHAR4.
        hazsub5          $CHAR4. ;
    LABEL
        activity_nr='Activity NR'
        citation_id='Citation ID'
        delete_flag='Delete Flag'
        standard='Standard'
        viol_type='Violation Type'
        issuance_date='Issuance Date'
        abate_date='Abate Date'
        abate_complete='Abate Complete'
        current_penalty='Current Penalty'
        initial_penalty='Initial Penalty'
        contest_date='Contested Date'
        final_order_date='Final Order Date'
        nr_instances='Number of Instances'
        nr_exposed='Number Exposed'
        rec='Rec'
        gravity='Gravity'
        emphasis='Emphasis'
        hazcat='Hazard Category'
        fta_insp_nr='FTA Inspection NR'
        fta_issuance_date='FTA Issuance Date'
        fta_penalty='FTA Current Penalty'
        fta_contest_date='FTA Contested Date'
        fta_final_order_date='FTA Final Order Date'
        hazsub1='Hazardous Substance 1'
        hazsub2='Hazardous Substance 2'
        hazsub3='Hazardous Substance 3'
        hazsub4='Hazardous Substance 4'
        hazsub5='Hazardous Substance 5';
    INFILE DATALINES
        DLM=','
        MISSOVER
        DSD ;
    INPUT
        activity_nr      : ?? BEST9.
        citation_id      : $CHAR7.
        delete_flag      : $CHAR1.
        standard         : $CHAR22.
        viol_type        : $CHAR1.
        issuance_date    : ?? YYMMDD10.
        abate_date       : ?? YYMMDD10.
        abate_complete   : $CHAR1.
        current_penalty  : ?? COMMA10.
        initial_penalty  : ?? COMMA10.
        contest_date     : ?? YYMMDD10.
        final_order_date : ?? YYMMDD10.
        nr_instances     : ?? BEST5.
        nr_exposed       : ?? BEST5.
        rec              : $CHAR1.
        gravity          : ?? BEST2.
        emphasis         : $CHAR1.
        hazcat           : $CHAR10.
        fta_insp_nr      : ?? BEST9.
        fta_issuance_date : ?? YYMMDD10.
        fta_penalty      : ?? COMMA10.
        fta_contest_date : ?? YYMMDD10.
        fta_final_order_date : ?? YYMMDD10.
        hazsub1          : $CHAR4.
        hazsub2          : $CHAR4.
        hazsub3          : $CHAR4.
        hazsub4          : $CHAR4.
        hazsub5          : $CHAR4. ;
DATALINES;
900001,C001001,N,1926.451(g)(1),S,2015-03-20,2015-04-20,Y,"5,000","7,000",,,1,3,,4,,FALLS,,,,,,,,,,
900001,C001002,N,1910.132(d)(1),S,2015-03-20,2015-04-15,Y,"1,200","1,200",,,1,1,,3,,PPE,,,,,,,,,,
900002,C002001,N,1926.501(b)(13),S,2015-04-30,2015-05-30,N,"3,500","5,000",2015-05-15,2015-06-01,1,1,,3,,FALLS,,,,,,,,,,
900003,C003001,N,1910.1200(h)(1),H,2015-06-10,2015-07-10,Y,"2,800","2,800",,,1,5,,2,X,CHEM,900010,2015-05-19,"1,500",,,BENZ,,,,
900003,C003002,N,1910.134(e)(1),H,2015-06-10,2015-07-10,Y,"1,000","1,000",,,1,5,,2,,RESP,,,,,,,,,,
900004,C004001,N,1926.416(a)(1),S,2015-06-25,2015-07-25,Y,"6,300","6,300",,,1,1,,4,,ELEC,,,,,,,,,,
900005,C005001,N,1926.652(a)(1),S,2015-08-01,2015-08-15,N,"9,400","12,000",2015-08-10,2015-09-01,1,1,,4,,TRENCH,900011,2015-07-14,"2,200",,,,,,,
900006,C006001,N,1910.178(l)(1),S,2015-09-05,2015-09-25,Y,"2,100","2,100",,,1,1,,2,,FORKLIFT,,,,,,,,,,
900007,C007001,N,1910.119(d)(1),H,2015-10-20,2015-11-20,N,"11,700","15,000",2015-11-05,2015-12-01,2,3,,5,X,PSM,900013,2015-09-30,"3,900",,,H2S,VOC,,,
900008,C008001,N,1926.451(g)(1),S,2015-10-28,2015-11-28,Y,"4,200","4,200",,,1,2,,3,,FALLS,,,,,,,,,,
;
RUN;

PROC PRINT DATA=WORK.osha_violation LABEL;
    VAR activity_nr citation_id standard viol_type current_penalty gravity;
    TITLE "OSHA Violation import (Jenner compatibility bundle)";
RUN;

PROC MEANS DATA=WORK.osha_violation SUM MEAN N;
    VAR current_penalty initial_penalty;
    TITLE "OSHA Violation: penalty summary statistics";
RUN;
