options obs=100;

/*
Sample cde_analytic_file standing in for the analytic dataset that
data_preparation.sas builds. Columns, formats, and labels match the two
variables the Research Question 2 correlation analysis reads. Ten schools
span a range of FRPM and SAT-1500+ rates with a strong negative association,
matching the relationship the original analysis describes.
*/
data cde_analytic_file;
  length CDS_Code $14 School $40 District $40;
  input CDS_Code $ School $ District $
        Percent_Eligible_FRPM_K12_1415 Percent_with_SAT_above_1500;
  format Percent_Eligible_FRPM_K12_1415 percent12.2
         Percent_with_SAT_above_1500 percent12.2;
  label Percent_Eligible_FRPM_K12_1415 = "FRPM Eligibility Rate in AY2014-15"
        Percent_with_SAT_above_1500 = "Percentage of SAT Takers Scoring 1500+ in AY2014-15";
datalines;
01100170112607 SchoolAlpha Alameda 0.85 0.05
01100170123456 SchoolBeta Alameda 0.70 0.10
01100170987654 SchoolGamma Berkeley 0.20 0.45
07616480131607 SchoolDelta Concord 0.55 0.18
07616480222222 SchoolEpsilon Concord 0.40 0.30
19647330333333 SchoolZeta LosAngeles 0.90 0.03
19647330444444 SchoolEta LosAngeles 0.15 0.50
38684780555555 SchoolTheta SanFrancisco 0.30 0.38
38684780666666 SchoolIota SanFrancisco 0.60 0.15
43696660777777 SchoolKappa SanJose 0.10 0.55
;
run;
