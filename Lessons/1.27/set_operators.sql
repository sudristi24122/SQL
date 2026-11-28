--union
select 
 unnest ([1,1,1,2])
union
 select 
 unnest ([1,1,3]);
--union ALL
 select 
 unnest ([1,1,1,2])
union all
 select 
 unnest ([1,1,3]);

 select 
 unnest ([1,1,1,2])
intersect
 select 
 unnest ([1,1,3]);

  select 
 unnest ([1,1,1,2])
intersect all
 select 
 unnest ([1,1,3]);

 --except (a-b)
 select 
 unnest ([1,1,1,2])
except
 select 
 unnest ([1,1,3]);

 --except all
  select 
 unnest ([1,1,1,2])
except all
 select 
 unnest ([1,1,3]);
 --practicr
 create or replace temp table jobs_2023 as
select * 
 exclude (job_id, job_posted_date)
 from  
 job_postings_fact
 where 
 extract(year from job_posted_date)=2023;

select * from jobs_2023;
 
 create or replace temp table jobs_2024 as
select * 
 exclude (job_id, job_posted_date)
 from  
 job_postings_fact
 where 
 extract(year from job_posted_date)=2024;

select * from jobs_2024;

 --which unique job posting appeared in 2023 or 2024?
 select 
 'jobs_2023' as table_name,
 count(*) as row_count
  from jobs_2023
 union
 select
 'jobs_2024' as table_name,
  count( *) 
  from jobs_2024;
 --which job posting appeared across both years , couting duplicates?
  select * from jobs_2023
  union all 
  select * from jobs_2024;
--which job posting appeared in 2023 but not in 2024?

select * from jobs_2023
  EXCEPT 
  select * from jobs_2024;

  --WHICH JOB POSTING FROM 2023 REMAIL AFTER SUBSTRACTING MATCHING 2024 POSTINGS, ONE FOR ONE?

select * from jobs_2023
  EXCEPT  ALL
  select * from jobs_2024; 
 --which job posting appeared in both 2023 and 2024
 
select * from jobs_2023
INTERSECT
  select * from jobs_2024;

 --which job posting appeared in both years, preserving duplicate counts?
 select * from jobs_2023
INTERSECT ALL
  select * from jobs_2024;
