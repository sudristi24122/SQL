--bucket salaries
--<25='low'
--25-50='Medium'
--50='high'

select job_title_short,
salary_hour_avg,
case 
    when salary_hour_avg<25 then 'low'
    when salary_hour_avg <50 then 'Medium'
    else 'High'
end as salary_category
from data_jobs.job_postings_fact
where salary_hour_avg is not null
limit 10;

--handling missing data
-- filter null salary value

select job_title_short,
salary_hour_avg,
case 
when salary_hour_avg is null then 'Missing'
    when salary_hour_avg<25 then 'low'
    when salary_hour_avg <50 then 'Medium'
    else 'High'
end as salary_category
from data_jobs.job_postings_fact
limit 10;

--categorizing categorical values
--classify the 'job_title " column value as 
--data analyst 
--data engineer
--data scientist

select 
job_title,
case  
when job_title like'%Data%' and job_title like '%Analyst%' then 'Data Analyst'
when job_title like'%Data%' and job_title like '%Engineer%'then 'Data Engineer'
when job_title like'%Data%' and job_title like '%Scientist%' then 'Data Scientist'
else 'other'
end as job_category,
job_title_short,
from data_jobs.job_postings_fact
order by random()
limit 20;

--conditional aggregation
--calculate median salary for differnet buckets

select
job_title_short, 
count(*) as total_postings, 
median(
    case
    when salary_year_avg <100000 then salary_year_avg
    end
) as median_low_salary,
median(
    case
    when salary_year_avg<=100000 then salary_year_avg
    end
) as median_high_salary
from  data_jobs.job_postings_fact
where salary_year_avg is not null
group by job_title_short
limit 10;

-- final example
--conditional calculations
--compute a standardized salary using yearly salary anf adjusted hourly salary
--categorize salary into tier of 
--<75 'low'
--75-150 medium
--150 high 
with salaries as(
select 
job_title_short, 
salary_hour_avg, 
salary_year_avg,
case
WHEN salary_year_avg is not null then salary_year_avg
when salary_hour_avg is not null then salary_hour_avg*2080
end as standardize_salary

from data_jobs.job_postings_fact
where salary_year_avg is not null or  salary_hour_avg is not null
)
select *,
case
when  standardize_salary <75000 then 'low'
when standardize_salary<150000 then 'medium'
when standardize_salary is null then 'missing'
else 'high'
end as salary_bucket
from salaries

limit 20;
