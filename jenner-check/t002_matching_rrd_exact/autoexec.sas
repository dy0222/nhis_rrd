/* cap input rows for the captured run */
options obs=100;

/* mock inputs standing in for the sas_re library tables the script reads */
libname sas_re ".";
data sas_re.case_jk;
  input PERSON_ID SEX AGE_GROUP ENTRY_DATE :yymmdd8.;
  format ENTRY_DATE yymmddn8.;
  datalines;
1 1 12 20100105
2 2 13 20100105
3 1 14 20110210
;
data sas_re.control_jk;
  input PERSON_ID SEX AGE_GROUP ENTRY_DATE :yymmdd8.;
  format ENTRY_DATE yymmddn8.;
  datalines;
101 1 12 20100105
102 1 12 20100105
103 1 12 20100105
104 1 12 20100105
105 1 12 20100105
106 1 12 20100105
107 1 12 20100105
108 1 12 20100105
109 1 12 20100105
110 1 12 20100105
111 1 12 20100105
112 1 12 20100105
201 2 13 20100105
202 2 13 20100105
203 2 13 20100105
301 1 14 20110210
302 1 14 20110210
303 1 99 20110210
;
