--count rows--aggregation 

select 
count(*)
from 
job_postings_fact;
--count rows---windows function 
select 
job_id,
job_title_short,
company_id,
salary_hour_avg,
avg(salary_hour_avg) over (
    partition by job_title_short, company_id
)
from 
job_postings_fact
where salary_hour_avg is not null;

--
select 
job_id,
job_title_short,
salary_hour_avg,
rank() over(
    order by salary_hour_avg desc
) as rank_hourly_salary
from 
job_postings_fact
where salary_hour_avg is not null
order by salary_hour_avg desc
limit 10;

select 
count(*)
from 
job_postings_fact;
--count rows---windows function 
select 
job_posted_date,
job_title_short,
salary_hour_avg,
avg(salary_hour_avg) over (
    partition by job_title_short
    order by job_posted_date
) as running_avg_houtly_by_title
from 
job_postings_fact
where salary_hour_avg is not null
and job_title_short='Data Engineer'
order by job_title_short,
job_posted_date;

--
select 
job_id,
job_title_short,
salary_hour_avg,
 dense_rank() over(
    partition by job_title_short
    order by salary_hour_avg desc
) as rank_hourly_salary
from 
job_postings_fact
where salary_hour_avg is not null
order by 
 salary_hour_avg desc,
 job_title_short
limit 40;

--row number provide nnew id number

select 
* ,
row_number() over
(
    order by job_posted_date
) 
from 
job_postings_fact
order by
job_posted_date
limit 20;

--navigation function
--lag, lead
select
job_id,
company_id,
job_title,
job_title_short,
job_posted_date,
salary_year_avg,
lag(salary_year_avg) over(
    partition by company_id
    order by job_posted_date
) as previous_posted_date,
salary_year_avg-lag(salary_year_avg) over(
    partition by company_id
    order by job_posted_date
) as salary_change
from 
job_postings_fact
where salary_year_avg is not null
order by company_id, job_posted_date
limit 60;


select
job_id,
company_id,
job_title,
job_title_short,
job_posted_date,
salary_year_avg,
lead(salary_year_avg) over(
    partition by company_id
    order by job_posted_date
) as previous_posted_date,
salary_year_avg-lag(salary_year_avg) over(
    partition by company_id
    order by job_posted_date
) as salary_change
from 
job_postings_fact
where salary_year_avg is not null
order by company_id, job_posted_date
limit 60;
