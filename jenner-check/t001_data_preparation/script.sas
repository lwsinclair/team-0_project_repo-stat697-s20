*******************************************************************************;
* Data preparation logic from STAT697-01_s20-team-0_data_preparation.sas.     *;
* The PROC SQL cleaning (dropping non-school / missing composite-key rows),    *;
* the four-way FULL JOIN that builds the analytic file with calculated FRPM    *;
* and SAT/'a-g' gap columns, the duplicate-id check DATA step, and the         *;
* NODUPKEY sort are reproduced here. Raw datasets are supplied by autoexec.sas *;
* in place of the over-the-wire PROC HTTP / PROC IMPORT loads.                 *;
*******************************************************************************;

/* check raw datasets for bad unique id values and keep only California public
   K-12 schools (drop District Office and non-public codes) */
proc sql;
    create table frpm1415 as
        select * from frpm1415_raw
        where not(missing(County_Code)) and not(missing(District_Code))
          and not(missing(School_Code))
          and School_Code not in ("0000000","0000001");
    create table frpm1516 as
        select * from frpm1516_raw
        where not(missing(County_Code)) and not(missing(District_Code))
          and not(missing(School_Code))
          and School_Code not in ("0000000","0000001");
    create table gradaf15 as
        select * from gradaf15_raw
        where substr(CDS_CODE,8,7) not in ("0000000","0000001");
    create table sat15 as
        select * from sat15_raw
        where substr(CDS,8,7) ne "0000000";
quit;

/* build analytic dataset from cleaned raw datasets, including only the columns
   and minimal transformation needed for the downstream research questions */
proc sql;
    create table cde_analytic_file_raw as
        select
             coalesce(A.CDS_Code,B.CDS_Code,C.CDS_Code,D.CDS_Code) AS CDS_Code
            ,coalesce(A.School,B.School,C.School,D.School) AS School
            ,coalesce(A.District,B.District,C.District,D.District) AS District
            ,A.Percent_Eligible_FRPM_K12_1415 format percent12.2
             label "FRPM Eligibility Rate in AY2014-15"
            ,B.Percent_Eligible_FRPM_K12_1516 format percent12.2
             label "FRPM Eligibility Rate in AY2015-16"
            ,B.Percent_Eligible_FRPM_K12_1516 - A.Percent_Eligible_FRPM_K12_1415
             AS FRPM_Percentage_Point_Increase format percent12.2
             label "FRPM Eligibility Rate Percentage Point Increase"
            ,C.Number_of_Course_Completers format comma12.
             label "Number of 'a-g' Course Completers in AY2014-15"
            ,D.Number_of_SAT_Takers format comma12.
             label "Number of SAT Takers in AY2014-15"
            ,D.Number_of_SAT_Takers - C.Number_of_Course_Completers
             AS Course_Completers_Gap_Count format comma12.
             label "Gap Count between SAT Takers and 'a-g' Completers"
            ,calculated Course_Completers_Gap_Count
             / C.Number_of_Course_Completers
             AS Course_Completers_Gap_Percent format percent12.2
             label "Gap Percent between SAT Takers and 'a-g' Completers"
            ,D.Percent_with_SAT_above_1500 format percent12.2
             label "Percentage of SAT Takers Scoring 1500+ in AY2014-15"
        from
            (select cats(County_Code,District_Code,School_Code) AS CDS_Code length 14
                ,School_Name AS School ,District_Name AS District
                ,Percent_Eligible_FRPM_K12 AS Percent_Eligible_FRPM_K12_1415
             from frpm1415) as A
            full join
            (select cats(County_Code,District_Code,School_Code) AS CDS_Code length 14
                ,School_Name AS School ,District_Name AS District
                ,Percent_Eligible_FRPM_K12 AS Percent_Eligible_FRPM_K12_1516
             from frpm1516) as B
            on A.CDS_Code = B.CDS_Code
            full join
            (select CDS_CODE AS CDS_Code ,SCHOOL AS School ,DISTRICT AS District
                ,input(TOTAL,best12.) AS Number_of_Course_Completers
             from gradaf15) as C
            on A.CDS_Code = C.CDS_Code
            full join
            (select cds AS CDS_Code ,sname AS School ,dname AS District
                ,input(NUMTSTTAKR,best12.) AS Number_of_SAT_Takers
                ,input(PCTGE1500, best12.)/100 AS Percent_with_SAT_above_1500
             from sat15) as D
            on A.CDS_Code = D.CDS_Code
        order by CDS_Code;
quit;

/* identify rows whose CDS_Code is repeated, missing, or non-school */
data cde_analytic_file_raw_bad_ids;
    set cde_analytic_file_raw;
    by CDS_Code;
    if first.CDS_Code*last.CDS_Code = 0
        or missing(CDS_Code)
        or substr(CDS_Code,8,7) in ("0000000","0000001")
    then do; output; end;
run;

/* remove duplicates so CDS_Code forms a primary key in the analytic file */
proc sort nodupkey data=cde_analytic_file_raw out=cde_analytic_file;
    by CDS_Code;
run;

title "Analytic file built from California school data (sample)";
proc print data=cde_analytic_file label; run;
title;
