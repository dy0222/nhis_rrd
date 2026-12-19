/* ID = 2,092 *//* OBS = 128,472 */
proc sql;
create table sas_re.case_id as 
select *
from sas_re.op_cohort_final
where substr(MAIN_SICK,1,4) in ('H330', 'H335') or substr(SUB_SICK,1,4) in ('H330', 'H335') 
and DIV_CD in ('S5130', 'S5121')
order by PERSON_ID, RECU_FR_DT, SEQ_NO
; quit;

proc sql;
select count(distinct person_id) as N_id,
		  count(*) as N_obs
from sas_re.case_id;
run;
quit;

/*RRD 진단 케이스 제외 대상자  PERSON_ID 생성*/
/* ID = 2,372 *//* OBS = 64,163 */
proc sql;
create table sas_re.case_id_exclude as 
select *
from sas_re.op_cohort_final
where substr(MAIN_SICK,1,4) in ('H334', 'H332') or substr(SUB_SICK,1,4) in ('H334', 'H332') or DIV_CD in ('S5122')
order by PERSON_ID, RECU_FR_DT, SEQ_NO
; quit;

proc sql;
select count(distinct person_id) as N_id,
		  count(*) as N_obs
from sas_re.case_id_exclude;
run;
quit;

/*RRD 진단 케이스 제외 대상자 제거한 총 PERSON_ID*/
/* ID = 1,665 *//* OBS = 90,084 */
proc sql;
create table sas_re.case_id_final as
select * from sas_re.case_id
where case_id.PERSON_ID not in (select distinct(PERSON_ID) from sas_re.case_id_exclude)
order by PERSON_ID, RECU_FR_DT, SEQ_NO
; quit;

proc sql;
select count(distinct person_id) as N_id,
		  count(*) as N_obs
from sas_re.case_id_final;
run;
quit;

proc sql;
select count(case when substr(MAIN_SICK,1,4) in ('H330', 'H335') or substr(SUB_SICK,1,4) in ('H330', 'H335')  then 1 end) as cnt_yes,
          count(case when substr(MAIN_SICK,1,4) in ('H334', 'H332')  then 1 end) as cnt_no_main,
		  count(case when substr(SUB_SICK,1,4) in ('H334', 'H332')  then 1 end) as cnt_no_sub,
		  count(*) as cnt_all
from sas_re.case_id_final;
run; quit;
