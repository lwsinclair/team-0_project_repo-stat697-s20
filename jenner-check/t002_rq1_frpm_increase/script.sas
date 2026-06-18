*******************************************************************************;
* Research Question 1 from STAT697-01_s20-team-0_data_analysis_by_IL.sas:     *;
* the top California public K-12 schools by increase in Free/Reduced-Price     *;
* Meal eligibility between AY2014-15 and AY2015-16. PROC SORT orders by        *;
* descending increase (ties broken by school), then PROC REPORT lists the      *;
* result. cde_analytic_file is supplied by autoexec.sas.                       *;
*******************************************************************************;

title1 justify=left
'Question 1 of 3: What are the top five California public K-12 schools experiencing the biggest increase in Free/Reduced-Price Meal Eligibility Rates between AY2014-15 and AY2015-16?'
;

title2 justify=left
'Rationale: This should help identify schools to consider for new outreach based upon increasing child-poverty levels.'
;

footnote1 justify=left
"Of the five schools with the greatest increases in percent eligible for free/reduced-price meals between AY2014-15 and AY2015-16, the percentage point increase ranges from about 67% to about 86%."
;

/* sort by increase in FRPM Eligibility Rate, removing all schools with missing
   or invalid values for FRPM Eligibility Rates in AY2014 and AY2015 */
proc sort
        data=cde_analytic_file
        out=cde_analytic_file_by_FRPM_Incr
    ;
    by
        descending FRPM_Percentage_Point_Increase
        School
    ;
    where
        Percent_Eligible_FRPM_K12_1415 > 0
        and
        Percent_Eligible_FRPM_K12_1516 > 0
    ;
run;

/* output the resulting sorted data, addressing research question */
proc report data=cde_analytic_file_by_FRPM_Incr(obs=5);
    columns
        School
        District
        Percent_Eligible_FRPM_K12_1415
        Percent_Eligible_FRPM_K12_1516
        FRPM_Percentage_Point_Increase
    ;
run;

/* clear titles/footnotes */
title;
footnote;
