--SUBQUERY
SELECT * 
FROM(
    SELECT* FROM data_jobs.job_postings_fact
    where salary_year_avg is not null
    or salary_hour_avg is not null
) as valid_salaries
limit 10;
-- CTE
WITH valid_salaries as (
     SELECT* FROM data_jobs.job_postings_fact
    where salary_year_avg is not null
    or salary_hour_avg is not null
)
select * from valid_salaries;

--subquery 
select 
job_title_short,
salary_year_avg,
(select median(salary_year_avg)
from data_jobs.job_postings_fact) as median_salary
from data_jobs.job_postings_fact
where salary_year_avg is not null
limit 10;
--subquery 2 
--stage only jobs that are remote before aggregration to detrmine remote median ssalary per job
select 
job_title_short,
median(salary_year_avg) as median_salary,
(select median(salary_year_avg) from data_jobs.job_postings_fact where job_work_from_home=true)
 as market_median_salary
from 
(select job_title_short, salary_year_avg from data_jobs.job_postings_fact where
 job_work_from_home=true ) as clean_job
group by job_title_short
limit 10;

--subquery scenario 3
--keep only the job titles whose median salary is above the overall median 
select 
job_title_short,
median(salary_year_avg) as median_salary,
(select median(salary_year_avg) from data_jobs.job_postings_fact where job_work_from_home=true)
 as market_median_salary
from 
(select job_title_short, salary_year_avg from data_jobs.job_postings_fact where
 job_work_from_home=true ) as clean_job
group by job_title_short
having median_salary > market_median_salary
limit 10;

--cte example
--compare howmuch more or less remote roles pay compared to onsite role for each job title
--use cte to calculate the median salary by title and work arrangement, then compare those median
with title_median as(
select 
job_title_short,
job_work_from_home,
median(salary_year_avg) :: int as median_salary
from data_jobs.job_postings_fact 
where job_country= 'United States'
group by
 job_title_short,
job_work_from_home
)
select 
r.job_title_short,
r. median_salary as remote_median_salary,
o.median_salary as onsite_median_salary,
(r.median_salary-o.median_salary) as remote_premium
from title_median as r
inner join title_median as o
on 
r.job_title_short= o.job_title_short
where r.job_work_from_home= True
and o.job_work_from_home= False
order by remote_premium desc;


select 
job_title_short, 
job_work_from_home, 
median(salary_year_avg) as median_salary
from 
data_jobs.job_postings_fact 