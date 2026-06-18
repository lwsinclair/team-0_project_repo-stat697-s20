*******************************************************************************;
* Research Question 2 from STAT697-01_s20-team-0_data_analysis_by_IL.sas:     *;
* whether Free/Reduced-Price Meal eligibility predicts the proportion of SAT   *;
* takers scoring 1500+. PROC CORR runs the correlation analysis and PROC       *;
* SGPLOT renders the scatterplot. cde_analytic_file is supplied by autoexec.   *;
*******************************************************************************;

title1 justify=left
'Research Question 2 of 3: Can Free/Reduced-Price Meal Eligibility Rates be used to predict the proportion of high school graduates earning a combined score of at least 1500 on the SAT in AY2014 at California public K-12 schools?'
;

title3 justify=left
'Correlation analysis for Percent_Eligible_FRPM_K12_1415 and Percent_with_SAT_above_1500'
;

proc corr
        data=cde_analytic_file
        nosimple
    ;
    var
        Percent_Eligible_FRPM_K12_1415
        Percent_with_SAT_above_1500
    ;
    where
        not(missing(Percent_Eligible_FRPM_K12_1415))
        and
        not(missing(Percent_with_SAT_above_1500))
    ;
run;

/* clear titles/footnotes */
title;
footnote;

title1
'Plot illustrating the negative correlation between Percent_Eligible_FRPM_K12_1415 and Percent_with_SAT_above_1500'
;

proc sgplot data=cde_analytic_file;
    scatter
        x=Percent_Eligible_FRPM_K12_1415
        y=Percent_with_SAT_above_1500
    ;
run;

/* clear titles/footnotes */
title;
footnote;
