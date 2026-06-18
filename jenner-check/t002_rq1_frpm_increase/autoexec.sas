options obs=100;

/*
Sample cde_analytic_file standing in for the analytic dataset that
data_preparation.sas builds (it is normally produced by %include of that file).
Columns, formats, and labels match the FRPM columns the Research Question 1
analysis reads. Five schools have positive FRPM rates in both years (so they
pass the WHERE filter); they are the intended "top five by increase" for this
sample.
*/
data cde_analytic_file;
  length CDS_Code $14 School $40 District $40;
  input CDS_Code $ School $ District $
        Percent_Eligible_FRPM_K12_1415 Percent_Eligible_FRPM_K12_1516
        FRPM_Percentage_Point_Increase;
  format Percent_Eligible_FRPM_K12_1415 percent12.2
         Percent_Eligible_FRPM_K12_1516 percent12.2
         FRPM_Percentage_Point_Increase percent12.2;
  label Percent_Eligible_FRPM_K12_1415 = "FRPM Eligibility Rate in AY2014-15"
        Percent_Eligible_FRPM_K12_1516 = "FRPM Eligibility Rate in AY2015-16"
        FRPM_Percentage_Point_Increase = "FRPM Eligibility Rate Percentage Point Increase";
datalines;
01100170112607 SchoolAlpha Alameda 0.10 0.95 0.85
01100170123456 SchoolBeta Alameda 0.20 0.90 0.70
01100170987654 SchoolGamma Berkeley 0.30 0.80 0.50
07616480131607 SchoolDelta Concord 0.40 0.75 0.35
07616480222222 SchoolEpsilon Concord 0.50 0.70 0.20
;
run;
