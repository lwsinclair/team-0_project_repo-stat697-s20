options obs=100;

/*
Sample cde_analytic_file standing in for the analytic dataset that
data_preparation.sas builds. Columns, formats, and labels match the SAT-taker /
'a-g' course-completer columns the Research Question 3 analysis reads. Ten
schools have positive counts for both measures (so they pass the WHERE filter)
and form the intended "top ten by gap count" for this sample.
*/
data cde_analytic_file;
  length CDS_Code $14 School $40 District $40;
  input CDS_Code $ School $ District $
        Number_of_SAT_Takers Number_of_Course_Completers
        Course_Completers_Gap_Count Course_Completers_Gap_Percent;
  format Number_of_SAT_Takers comma12.
         Number_of_Course_Completers comma12.
         Course_Completers_Gap_Count comma12.
         Course_Completers_Gap_Percent percent12.2;
  label Number_of_SAT_Takers = "Number of SAT Takers in AY2014-15"
        Number_of_Course_Completers = "Number of 'a-g' Course Completers in AY2014-15"
        Course_Completers_Gap_Count = "Gap Count between SAT Takers and 'a-g' Completers"
        Course_Completers_Gap_Percent = "Gap Percent between SAT Takers and 'a-g' Completers";
datalines;
01100170112607 SchoolAlpha Alameda 400 118 282 2.39
01100170123456 SchoolBeta Alameda 360 110 250 2.27
01100170987654 SchoolGamma Berkeley 330 100 230 2.30
07616480131607 SchoolDelta Concord 300 95 205 2.16
07616480222222 SchoolEpsilon Concord 280 90 190 2.11
19647330333333 SchoolZeta LosAngeles 260 85 175 2.06
19647330444444 SchoolEta LosAngeles 240 80 160 2.00
38684780555555 SchoolTheta SanFrancisco 230 78 152 1.95
38684780666666 SchoolIota SanFrancisco 225 76 149 1.96
43696660777777 SchoolKappa SanJose 222 75 147 1.96
;
run;
