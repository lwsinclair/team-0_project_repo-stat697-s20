*******************************************************************************;
* Research Question 3 from STAT697-01_s20-team-0_data_analysis_by_IL.sas:     *;
* the top California public K-12 schools where SAT takers exceed UC/CSU 'a-g'  *;
* course completers. PROC SORT orders by descending gap count (ties broken by  *;
* school), then PROC REPORT lists the result. cde_analytic_file is supplied    *;
* by autoexec.sas.                                                             *;
*******************************************************************************;

title1 justify=left
'Research Question 3 of 3: What are the top ten California public K-12 schools were the number of high school graduates taking the SAT exceeds the number of high school graduates completing UC/CSU entrance requirements?'
;

title2 justify=left
"Rationale: This would help identify schools with significant gaps in preparation specific for California's two public university systems, suggesting where focused outreach on UC/CSU college-preparation might have the greatest impact."
;

footnote1 justify=left
"All ten schools listed appear to have extremely large numbers of 12th-graders graduating who have completed the SAT but not the coursework needed to apply for the UC/CSU system, with differences ranging from 147 to 282."
;

/* sort by difference between number of SAT takers and number of course
   completers, removing all schools with missing or invalid values for each */
proc sort
        data=cde_analytic_file
        out=cde_analytic_file_by_Gap_Count
    ;
    by
        descending Course_Completers_Gap_Count
        School
    ;
    where
        Number_of_SAT_Takers > 0
        and
        Number_of_Course_Completers > 0
    ;
run;

/* output the resulting sorted data, addressing research question */
proc report data=cde_analytic_file_by_Gap_Count(obs=10);
    columns
        School
        District
        Number_of_SAT_Takers
        Number_of_Course_Completers
        Course_Completers_Gap_Percent
        Course_Completers_Gap_Count
    ;
run;

/* clear titles/footnotes */
title;
footnote;
