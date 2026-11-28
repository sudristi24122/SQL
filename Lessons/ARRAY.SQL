create or replace temp table job_skills_array as
SELECT
jpf.job_id,
jpf.job_title_short,
jpf.salary_year_avg,
array_agg(sd.skills) as skills_array
FROM
job_postings_fact as jpf
left join
skills_job_dim as sjd
on jpf.job_id=sjd.job_id
left join skills_dim as sd
on
sd.skill_id=sjd.skill_id
group by all
;



with flat_skills as(
select
job_id,
job_title_short,
salary_year_avg,
unnest(skills_array) as skill
from 
job_skills_array
)
select skill,
median(salary_year_avg) as median_salary
from  flat_skills
group by skill
order by median_salary desc;

--built a flat skill and type table for cowerker to access job_titles , salary info , skills
-- and type in one table
create or replace temp table job_skills_array_struct as
SELECT
jpf.job_id,
jpf.job_title_short,
jpf.salary_year_avg,
array_agg(
    struct_pack(
        skill_type:= sd.type,
        skill_name:= sd.skills)) as skills_type
FROM
job_postings_fact as jpf
left join
skills_job_dim as sjd
on jpf.job_id=sjd.job_id
left join skills_dim as sd
on
sd.skill_id=sjd.skill_id
group by all
;

select
job_id,
job_title_short,
salary_year_avg,
unnest(skills_type).skill_type as skill_type,
unnest(skills_type).skill_name as skill_name
from
job_skills_array_struct;


with flat_skills as(
select
job_id,
job_title_short,
salary_year_avg,
unnest(skills_type).skill_type as skill_type,
unnest(skills_type).skill_name as skill_name
from
job_skills_array_struct)
select skill_type,
median(salary_year_avg) as median_salary
from  flat_skills
group by skill_type
order by median_salary desc;
