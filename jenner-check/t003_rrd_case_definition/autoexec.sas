/* cap input rows for the captured run */
options obs=100;

/* mock input standing in for sas_re.op_cohort_final */
libname sas_re ".";
data sas_re.op_cohort_final;
  length PERSON_ID 8 KEY_SEQ $6 SEQ_NO 8 RECU_FR_DT 8 DSBJT_CD $2 MAIN_SICK $6 SUB_SICK $6 DIV_CD $6;
  format RECU_FR_DT yymmddn8.;
  input PERSON_ID KEY_SEQ $ SEQ_NO RECU_FR_DT :yymmdd8. DSBJT_CD $ MAIN_SICK $ SUB_SICK $ DIV_CD $;
  datalines;
1 K001 1 20150101 12 H3300 X S5130
1 K002 1 20150301 12 H3350 X S5121
2 K003 1 20150101 12 H3300 H3340 S5130
3 K004 1 20150201 12 H3350 X S5121
3 K005 1 20150401 12 X X S5122
4 K006 1 20150101 12 X X S0001
5 K007 1 20150601 12 H3300 X S5130
;
