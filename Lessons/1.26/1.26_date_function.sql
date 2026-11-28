
 select
job_posted_date,
job_posted_date:: Date as date,
job_posted_date:: Time as time,
job_posted_date:: TIMESTAMP AS timestamp,
job_posted_date:: TIMESTAMPTZ AS timestampz
from 
 data_jobs.job_postings_fact
 limit 10;


 select
extract(year from job_posted_date) as job_posted_year,
extract(Month from job_posted_date) as job_posted_month,
count(job_id) as job_count
from 
 data_jobs.job_postings_fact
 where job_title_short= 'Data Engineer'
 group by 
 extract(year from job_posted_date),
extract(Month from job_posted_date),
order by job_posted_year,
job_posted_month;

 

 select
 job_posted_date, 
 date_trunc('month', job_posted_date) as job_posted_month
 from data_jobs.job_postings_fact
 order by random()
 limit 10;


 
 select
date_trunc('year' , job_posted_date) as job_posted_year,
date_trunc('month', job_posted_date) as job_posted_month,
count(job_id) as job_count
from 
 data_jobs.job_postings_fact
 where job_title_short= 'Data Engineer' and
 date_trunc('year' , job_posted_date) = '2024-01-01'
 group by 
date_trunc('year' , job_posted_date),
date_trunc('month', job_posted_date)
order by job_posted_year,
job_posted_month;


select
'2026-01-01 00:00:00+00' :: TIMESTAMPTZ AT TIME ZONE 'EST';


SELECT 
job_title_short,
job_location,
job_posted_date at time zone 'utc' at time zone 'EST'
 from data_jobs.job_postings_fact 
 WHERE job_location like 'New York, NY';



 
SELECT 
extract (hour from job_posted_date at time zone 'utc' at time zone 'EST') as job_posted_hour,
count(job_id)
 from data_jobs.job_postings_fact 
 WHERE job_location like 'New York, NY'
 group by extract (hour from job_posted_date at time zone 'utc' at time zone 'EST')
 order by job_posted_hour;