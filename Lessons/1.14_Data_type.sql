select 
table_name,
column_name,
data_type

from 
information_schema.columns
where table_name='job_postings_fact';

select
    cast ('1' AS INTEGER);

SELECT
   cast ( job_id as varchar) ||   '-' ||cast ( company_id as varchar),
   cast ( job_work_from_home AS INT) AS job_work_from_home,
   cast( job_posted_date AS DATE) AS job_posted_date,
   cast(  salary_year_avg AS DECIMAL(10,0))AS salary_year_avg
from
    job_postings_fact
where 
    salary_year_avg is not null
limit 
    10;

select
job_id :: varchar  || '-'||company_id :: varchar as unique_id
from
job_postings_fact
limit 10;

select 3+5.5 ::float;