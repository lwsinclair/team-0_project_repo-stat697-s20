options obs=100;

/*
Sample raw datasets standing in for the four California Dept. of Education XLS
files that data_preparation.sas loads over HTTP via PROC HTTP + PROC IMPORT
(frpm1415, frpm1516, gradaf15, sat15). Column names, types, and the composite-
key / CDS_CODE structure match what the data-prep PROC SQL reads. A small
representative sample is supplied so the cleaning and join logic runs in
isolation; one District Office row per file exercises the non-school filters.
*/

data frpm1415_raw;
  length County_Code $2 District_Code $5 School_Code $7
         School_Name $40 District_Name $40 Percent_Eligible_FRPM_K12 8;
  input County_Code $ District_Code $ School_Code $ School_Name $ District_Name $ Percent_Eligible_FRPM_K12;
datalines;
01 10017 0000001 DistrictOffice Alameda 0.10
01 10017 0112607 SchoolAlpha Alameda 0.20
01 10017 0123456 SchoolBeta Alameda 0.10
01 10017 0987654 SchoolGamma Berkeley 0.05
07 61648 0131607 SchoolDelta Concord 0.30
;
run;

data frpm1516_raw;
  length County_Code $2 District_Code $5 School_Code $7
         School_Name $40 District_Name $40 Percent_Eligible_FRPM_K12 8;
  input County_Code $ District_Code $ School_Code $ School_Name $ District_Name $ Percent_Eligible_FRPM_K12;
datalines;
01 10017 0000001 DistrictOffice Alameda 0.12
01 10017 0112607 SchoolAlpha Alameda 0.90
01 10017 0123456 SchoolBeta Alameda 0.30
01 10017 0987654 SchoolGamma Berkeley 0.10
07 61648 0131607 SchoolDelta Concord 0.42
;
run;

data gradaf15_raw;
  length CDS_CODE $14 SCHOOL $40 DISTRICT $40 TOTAL $6;
  input CDS_CODE $ SCHOOL $ DISTRICT $ TOTAL $;
datalines;
01100170112607 SchoolAlpha Alameda 120
01100170123456 SchoolBeta Alameda 60
01100170987654 SchoolGamma Berkeley 30
01100170000001 DistrictOffice Alameda 0
07616480131607 SchoolDelta Concord 85
;
run;

data sat15_raw;
  length CDS $14 sname $40 dname $40 NUMTSTTAKR $6 PCTGE1500 $6;
  input CDS $ sname $ dname $ NUMTSTTAKR $ PCTGE1500 $;
datalines;
01100170112607 SchoolAlpha Alameda 200 12.5
01100170123456 SchoolBeta Alameda 150 8.0
01100170987654 SchoolGamma Berkeley 90 45.0
07616480131607 SchoolDelta Concord 110 30.0
;
run;
