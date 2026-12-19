
/*RRD Matching 적용*/
/*SIMPLE MATCH: EXACT MATCH ON AGE AND RACE*/
proc sql;
create table matching as
select case_jk.PERSON_ID as case_id, control_jk.PERSON_ID as control_id,
          case_jk.SEX as case_sex, control_jk.SEX as control_sex,
		  case_jk.AGE_GROUP as case_age, control_jk.AGE_GROUP as control_age,
		  case_jk.ENTRY_DATE as case_date, control_jk.ENTRY_DATE as control_date
from sas_re.case_jk, sas_re.control_jk
where ( case_jk.ENTRY_DATE = control_jk.ENTRY_DATE and
             case_jk.SEX = control_jk.SEX and
             case_jk.AGE_GROUP = control_jk.AGE_GROUP)
; quit;

proc sort data=matching nodupkey;
by control_id;
run;

proc sort data=matching;
by case_id;
run;

/*case_id = 1,610명*//*control_id = 78,761명*//*전체 obs = 78,761*/
proc sql;
select count(distinct case_id) as case_id,
          count(distinct control_id) as ctrl_id,
		  count(*) as N_obs
from matching;
run;
quit;

/*SIMPLE MATCH: EXACT MATCH ON AGE AND RACE WITH FIXED NUMBER OF CONTROLS*/
proc sort data=matching;
by case_id control_id;
run;

data matching_10 not_enough;
set matching;
by case_id;
retain num;
if first.case_id then num=1;
if num le 10 then do;
output matching_10;
num=num+1;
end;
if last.case_id then do;
if num le 10 then output not_enough;
end;
run;

proc sort data=not_enough;
by case_id;
run;

/*case_id = 1,610명*//*control_id = 14,837명*//*전체 obs = 14,837*/
proc sql;
select count(distinct case_id) as case_id,
          count(distinct control_id) as ctrl_id,
		  count(*) as N_obs
from matching_10;
run;
quit;

data matching_notenough;
merge matching_10
not_enough(in=b_);
by case_id;
if b_ then delete;
run;

/*case_id = 1,345명*//*control_id = 13,450명*//*전체 obs = 13,450*/
proc sql;
select count(distinct case_id) as case_id,
          count(distinct control_id) as ctrl_id,
		  count(*) as N_obs
from matching_notenough;
run;
quit;

/*SAS_RE 라이브러리에 저장*/
data sas_re.matching_final;
set matching_notenough;
run;

