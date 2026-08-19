/* --------------------------------------------------------------------
   IMPORT OSHA INSPECTION FILE INTO SAS DATASET
   (Jenner compatibility bundle — adapted from SAS/osha_inspection_sas.sas)

   Original input:  osha_inspection.csv, downloaded from
   http://ogesdw.dol.gov/views/data_summary.php via the &location macro
   variable and an INFILE statement.

   Adaptation for this bundle only: the INFILE/&location mechanism is
   replaced with an inline DATALINES block of 10 synthetic establishment
   inspection rows shaped to the same LENGTH/FORMAT/INFORMAT/INPUT layout
   as the original script, using the comma-delimited variant the original
   script documents as its non-Unix alternative (DLM=',' MISSOVER DSD).
   Every LENGTH/FORMAT/INFORMAT/LABEL/INPUT statement below is copied
   unmodified from the original file.
   -------------------------------------------------------------------- */

DATA WORK.osha_inspection;
    LENGTH
        activity_nr        8
        reporting_id       8
        state_flag       $ 1
        estab_name       $ 100
        site_address     $ 142
        site_city        $ 30
        site_state       $ 18
        site_zip         $ 8
        owner_type       $ 5
        owner_code         8
        adv_notice       $ 4
        safety_hlth      $ 8
        sic_code         $ 8
        naics_code       $ 6
        insp_type        $ 6
        insp_scope       $ 6
        why_no_insp      $ 1
        union_status     $ 1
        safety_manuf     $ 1
        safety_const     $ 1
        safety_marit     $ 1
        health_manuf     $ 1
        health_const     $ 1
        health_marit     $ 1
        migrant          $ 1
        mail_street      $ 110
        mail_city        $ 30
        mail_state       $ 2
        mail_zip           8
        host_est_key     $ 18
        nr_in_estab        8
        open_date          8
        case_mod_date      8
        close_conf_date    8
        close_case_date    8
        open_year          8
        case_mod_year      8
        close_conf_year    8
        close_case_year    8
        osha_accident_indicator $ 1
        violation_type_s $ 1
        violation_type_o $ 1
        violation_type_r $ 1
        violation_type_u $ 1
        violation_type_w $ 1
        inspection_to_filter $ 1 ;
    FORMAT
        activity_nr      BEST9.
        reporting_id     BEST7.
        state_flag       $CHAR1.
        estab_name       $CHAR100.
        site_address     $CHAR142.
        site_city        $CHAR30.
        site_state       $CHAR18.
        site_zip         $CHAR8.
        owner_type       $CHAR5.
        owner_code       BEST5.
        adv_notice       $CHAR4.
        safety_hlth      $CHAR8.
        sic_code         $CHAR8.
        naics_code       $CHAR6.
        insp_type        $CHAR6.
        insp_scope       $CHAR6.
        why_no_insp      $CHAR1.
        union_status     $CHAR1.
        safety_manuf     $CHAR1.
        safety_const     $CHAR1.
        safety_marit     $CHAR1.
        health_manuf     $CHAR1.
        health_const     $CHAR1.
        health_marit     $CHAR1.
        migrant          $CHAR1.
        mail_street      $CHAR110.
        mail_city        $CHAR30.
        mail_state       $CHAR2.
        mail_zip         BEST5.
        host_est_key     $CHAR18.
        nr_in_estab      BEST5.
        open_date        YYMMDD10.
        case_mod_date    YYMMDD10.
        close_conf_date  YYMMDD10.
        close_case_date  YYMMDD10.
        open_year        BEST4.
        case_mod_year    BEST4.
        close_conf_year  BEST4.
        close_case_year  BEST4.
        osha_accident_indicator $CHAR1.
        violation_type_s $CHAR1.
        violation_type_o $CHAR1.
        violation_type_r $CHAR1.
        violation_type_u $CHAR1.
        violation_type_w $CHAR1.
        inspection_to_filter $CHAR1. ;
    INFORMAT
        activity_nr      BEST9.
        reporting_id     BEST7.
        state_flag       $CHAR1.
        estab_name       $CHAR100.
        site_address     $CHAR142.
        site_city        $CHAR30.
        site_state       $CHAR18.
        site_zip         $CHAR8.
        owner_type       $CHAR5.
        owner_code       BEST5.
        adv_notice       $CHAR4.
        safety_hlth      $CHAR8.
        sic_code         $CHAR8.
        naics_code       $CHAR6.
        insp_type        $CHAR6.
        insp_scope       $CHAR6.
        why_no_insp      $CHAR1.
        union_status     $CHAR1.
        safety_manuf     $CHAR1.
        safety_const     $CHAR1.
        safety_marit     $CHAR1.
        health_manuf     $CHAR1.
        health_const     $CHAR1.
        health_marit     $CHAR1.
        migrant          $CHAR1.
        mail_street      $CHAR110.
        mail_city        $CHAR30.
        mail_state       $CHAR2.
        mail_zip         BEST5.
        host_est_key     $CHAR18.
        nr_in_estab      BEST5.
        open_date        YYMMDD10.
        case_mod_date    YYMMDD10.
        close_conf_date  YYMMDD10.
        close_case_date  YYMMDD10.
        open_year        BEST4.
        case_mod_year    BEST4.
        close_conf_year  BEST4.
        close_case_year  BEST4.
        osha_accident_indicator $CHAR1.
        violation_type_s $CHAR1.
        violation_type_o $CHAR1.
        violation_type_r $CHAR1.
        violation_type_u $CHAR1.
        violation_type_w $CHAR1.
        inspection_to_filter $CHAR1. ;
    LABEL
        activity_nr='Activity NR'
        reporting_id='Reporting ID'
        state_flag='State Flag'
        estab_name='Establishment Name'
        site_address='Site Street Address'
        site_city='Site City'
        site_state='Site State'
        site_zip='Site Zip Code'
        owner_type='Owner Type'
        owner_code='Owner Code'
        adv_notice='Advance Notice'
        safety_hlth='Safety/Health'
        sic_code='SIC'
        naics_code='NAICS Code'
        insp_type='Inspection Type'
        insp_scope='Inspection Scope'
        why_no_insp='Why No Inspection'
        union_status='Union Status'
        safety_manuf='Safety Manufacturing'
        safety_const='Safety Construction'
        safety_marit='Safety Maritime'
        health_manuf='Health Manufacturing'
        health_const='Health Construction'
        health_marit='Health Maritime'
        migrant='Migrant'
        mail_street='Mailing Street Address'
        mail_city='Mailing Address City'
        mail_state='Mailing Address State'
        mail_zip='Mailing Address Zip Code'
        host_est_key='Host Establishment Key'
        nr_in_estab='Number of Employees'
        open_date='Open Date'
        case_mod_date='Case Modification Date'
        close_conf_date='Closing Conference Date'
        close_case_date='Case Closed Date';
    INFILE DATALINES
        DLM=','
        MISSOVER
        DSD ;
    INPUT
        activity_nr      : ?? BEST9.
        reporting_id     : ?? BEST7.
        state_flag       : $CHAR1.
        estab_name       : $CHAR100.
        site_address     : $CHAR142.
        site_city        : $CHAR30.
        site_state       : $CHAR18.
        site_zip         : $CHAR8.
        owner_type       : $CHAR5.
        owner_code       : ?? BEST5.
        adv_notice       : $CHAR4.
        safety_hlth      : $CHAR8.
        sic_code         : $CHAR8.
        naics_code       : $CHAR6.
        insp_type        : $CHAR6.
        insp_scope       : $CHAR6.
        why_no_insp      : $CHAR1.
        union_status     : $CHAR1.
        safety_manuf     : $CHAR1.
        safety_const     : $CHAR1.
        safety_marit     : $CHAR1.
        health_manuf     : $CHAR1.
        health_const     : $CHAR1.
        health_marit     : $CHAR1.
        migrant          : $CHAR1.
        mail_street      : $CHAR110.
        mail_city        : $CHAR30.
        mail_state       : $CHAR2.
        mail_zip         : ?? BEST5.
        host_est_key     : $CHAR18.
        nr_in_estab      : ?? BEST5.
        open_date        : ?? YYMMDD10.
        case_mod_date    : ?? YYMMDD10.
        close_conf_date  : ?? YYMMDD10.
        close_case_date  : ?? YYMMDD10.
        open_year        : ?? BEST4.
        case_mod_year    : ?? BEST4.
        close_conf_year  : ?? BEST4.
        close_case_year  : ?? BEST4.
        osha_accident_indicator : $CHAR1.
        violation_type_s : $CHAR1.
        violation_type_o : $CHAR1.
        violation_type_r : $CHAR1.
        violation_type_u : $CHAR1.
        violation_type_w : $CHAR1.
        inspection_to_filter : $CHAR1. ;
DATALINES;
900001,4001,C,Acme Steel Fabrication,100 Industrial Pkwy,Springfield,IL,62701,B,3001,N,S,3441,331222,A,U,N,N,Y,N,N,N,N,N,N,100 Industrial Pkwy,Springfield,IL,62701,HK0001,85,2015-03-02,,2015-03-20,2015-03-25,2015,,2015,2015,N,Y,N,N,N,N,N
900002,4002,T,Lonestar Roofing Co,200 Main St,Austin,TX,73301,B,3002,Y,S,1761,238160,B,C,N,N,Y,N,N,N,N,N,N,200 Main St,Austin,TX,73301,HK0002,22,2015-04-11,,2015-04-30,2015-05-02,2015,,2015,2015,Y,N,Y,N,N,N,N
900003,4003,O,Buckeye Chemical Plant,300 River Rd,Columbus,OH,43201,A,3003,N,H,2911,325110,A,U,Y,Y,N,Y,Y,N,N,N,N,300 River Rd,Columbus,OH,43201,HK0003,410,2015-05-19,2015-06-01,2015-06-10,2015-06-15,2015,2015,2015,2015,N,N,N,Y,N,N,N
900004,4004,N,Empire Electrical Contractors,400 Broadway,Albany,NY,12201,B,3004,N,S,1731,238210,A,C,N,N,Y,N,N,N,N,N,N,400 Broadway,Albany,NY,12201,HK0004,18,2015-06-08,,2015-06-25,2015-06-28,2015,,2015,2015,N,Y,N,N,N,N,N
900005,4005,P,Keystone Trenching LLC,500 Canal St,Pittsburgh,PA,15201,B,3005,N,S,1611,238910,A,U,Y,N,Y,N,N,N,N,N,N,500 Canal St,Pittsburgh,PA,15201,HK0005,35,2015-07-14,2015-07-20,2015-08-01,2015-08-05,2015,2015,2015,2015,Y,Y,N,N,N,N,N
900006,4006,I,Prairie Forklift Services,600 Grain Ave,Peoria,IL,61601,B,3006,N,S,4213,484220,B,C,N,N,Y,N,N,N,N,N,N,600 Grain Ave,Peoria,IL,61601,HK0006,12,2015-08-22,,2015-09-05,2015-09-08,2015,,2015,2015,N,N,N,N,Y,N,N
900007,4007,L,Bayou Petrochemical Works,700 Refinery Rd,Baton Rouge,LA,70801,A,3007,N,H,2911,324110,A,U,Y,Y,N,Y,Y,N,N,N,N,700 Refinery Rd,Baton Rouge,LA,70801,HK0007,620,2015-09-30,2015-10-10,2015-10-20,2015-10-25,2015,2015,2015,2015,N,N,N,Y,N,N,N
900008,4008,F,Sunshine Roof & Deck,800 Palm Ave,Orlando,FL,32801,B,3008,Y,S,1761,238160,B,C,N,N,Y,N,N,N,N,N,N,800 Palm Ave,Orlando,FL,32801,HK0008,27,2015-10-12,,2015-10-28,2015-11-02,2015,,2015,2015,Y,N,Y,N,N,N,N
900009,4009,W,Cascade Crane & Rigging,900 Harbor Blvd,Seattle,WA,98101,B,3009,N,S,1794,238190,A,C,N,N,Y,N,N,N,N,N,N,900 Harbor Blvd,Seattle,WA,98101,HK0009,44,2015-11-05,,2015-11-20,2015-11-24,2015,,2015,2015,N,Y,N,N,N,N,N
900010,4010,M,Great Lakes Welding Inc,1000 Dock St,Detroit,MI,48201,B,3010,N,S,3441,332313,B,U,N,N,Y,N,N,N,N,N,N,1000 Dock St,Detroit,MI,48201,HK0010,31,2015-12-01,,2015-12-15,2015-12-19,2015,,2015,2015,N,N,N,N,N,Y,N
;
RUN;

PROC PRINT DATA=WORK.osha_inspection LABEL;
    VAR activity_nr estab_name site_city site_state insp_type open_date close_case_date;
    TITLE "OSHA Inspection import (Jenner compatibility bundle)";
RUN;

PROC FREQ DATA=WORK.osha_inspection;
    TABLES insp_type owner_type;
    TITLE "OSHA Inspection: insp_type and owner_type distribution";
RUN;
