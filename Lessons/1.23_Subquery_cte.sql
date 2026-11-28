select* 
from range (3) as src (key);

select* 
from range (2) as tgt (key);

select * 
from range (3) as src (key)
where not exists(
    select 1 from range (2) as tgt (key)
    where tgt.key=src.key
);
-- identify the job postings that have no associated skills before loading themm into a data mart
select * from data_jobs.job_postings_fact order by job_id limit 10;
select * from data_jobs.skills_job_dim order by job_id limit 40;

select * from data_jobs.job_postings_fact as tgt
where not exists(
  select * from data_jobs.skills_job_dim as src
  where tgt.job_id=src.job_id
) order by job_id limit 10;