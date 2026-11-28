/* =====================================================================
   DDL AND DML PRACTICE TEST: Job Application Tracker

   Write your SQL in the blank space below each question. Save with Ctrl+S.
   Select your answer, then right-click > Run Selected SQL in Terminal.
   Use your connected DuckDB terminal, not the other extension's Run button.

   Work in order. Do not run the entire file repeatedly: INSERT and ALTER
   statements can fail or change data again on a second execution.
   End each SQL statement with a semicolon.

   Prerequisites:
   - jobs_mart must appear when you run SHOW DATABASES in that terminal.
   - If staging does not exist in jobs_mart, run this after question 1:
     CREATE SCHEMA IF NOT EXISTS staging;
   - Use only staging.application_practice for these exercises.
     Do not change priority_role or your other existing tables.

   Everything in this template is initially a comment. It will not create,
   change, or delete anything until you add and execute your answers.
   ===================================================================== */

/* ---------- PART 1: CREATE AND INSERT ---------- */

-- Q1: Select the jobs_mart database as your current database.

use jobs_mart;

-- Q2: Create a NEW table named staging.application_practice.
--     If that name already exists, inspect it before proceeding.
--     Columns:
--       application_id  INTEGER PRIMARY KEY
--       company_name    VARCHAR
--       role_name       VARCHAR
--       salary          INTEGER
--       applied         BOOLEAN
create table staging.application_practice(
   application_id integer primary key,
   company_name varchar,
   role_name varchar,
   salary integer,
   applied boolean
);


-- Q3: Insert these five rows using ONE INSERT statement.
--     Name the destination columns explicitly.
--
-- application_id | company_name | role_name            | salary | applied
-- 1              | Acme         | Data Engineer        |  90000 | TRUE
-- 2              | BrightData   | SQL Developer        |  75000 | FALSE
-- 3              | CloudWorks   | Senior Data Engineer | 120000 | TRUE
-- 4              | DataNest     | Data Analyst         |  65000 | FALSE
-- 5              | Evergreen    | Data Engineer        | 100000 | TRUE

insert or replace into staging.application_practice
values
(1,'Acme','Data Engineer', 90000, TRUE),
( 2,'BrightData','SQL Developer', 75000, FALSE),
(3,'CloudWorks'  , 'Senior Data Engineer',120000, TRUE),
(4,'DataNest','Data Analyst', 65000, FALSE),
(5 ,'Evergreen','Data Engineer', 100000 , TRUE);

/* ---------- PART 2: QUERY THE ORIGINAL DATA ---------- */

-- Q4: Display every row and column. Expected: 5 rows.

select *
from staging.application_practice
limit 5;

-- Q5: Display only company_name and salary for jobs paying at least 90000.
--     Expected companies: Acme, CloudWorks, Evergreen (3 rows).

select 
   company_name,
   salary
from staging.application_practice
where
salary >= 90000;

-- Q6: Find applications where applied is FALSE.
--     Expected application IDs: 2 and 4.

select 
application_id
from staging.application_practice
where applied =false;

-- Q7: Find jobs where role_name is exactly 'Data Engineer'
--     AND salary is greater than 90000. Expected: Evergreen only.

select 
application_id,
role_name
from staging.application_practice 
where role_name='Data Engineer'
and 
salary > 90000;
-- Q8: Display all jobs ordered by salary, highest first.
--     Expected application ID order: 3, 5, 1, 2, 4.

select 
application_id,
role_name,
salary
from staging.application_practice
order by salary desc;


/* ---------- PART 3: ALTER AND UPDATE ---------- */

-- Q9: Add an INTEGER column named priority_level to the practice table.

alter table staging.application_practice
add column priority_level integer;

-- Q10: Assign priority_level based on salary:
--      salary >= 100000                -> priority 1
--      salary >= 75000 AND < 100000    -> priority 2
--      salary < 75000                  -> priority 3
--      Try separate UPDATE statements first.
--      Bonus: achieve the same result with one UPDATE using CASE.
--      Before each UPDATE, use SELECT with the same WHERE to preview rows.
update staging.application_practice
set priority_level=1
where salary>=100000;

update staging.application_practice
set priority_level=2
where salary>=75000 and salary <100000;

update staging.application_practice
set priority_level=3
where salary< 75000;

/*

-- Q11: For application_id = 2, set applied to TRUE and salary to 80000
--      using ONE UPDATE statement. Leave every other application unchanged.

update staging.application_practice
set is_applied =True,
 salary = 80000
where application_id =2;

select * FROM staging.application_practice;

-- Q12: Rename the applied column to is_applied.
alter table staging.application_practice
rename column applied to is_applied;


/* ---------- CHECKPOINT: AFTER QUESTIONS 1-12 ----------

   Select ONLY the SQL statement below (not this surrounding comment)
   and use Run Selected SQL in Terminal. Do not run it before Q12.

   SELECT application_id, salary, is_applied, priority_level
   FROM staging.application_practice
   ORDER BY application_id;

   Expected result:
   application_id | salary | is_applied | priority_level
   1              |  90000 | TRUE       | 2
   2              |  80000 | TRUE       | 2
   3              | 120000 | TRUE       | 1
   4              |  65000 | FALSE      | 3
   5              | 100000 | TRUE       | 1

   To inspect column names, types, and the primary key, select and run:
   DESCRIBE staging.application_practice;
   ===================================================================== */

/* ---------- PART 4: BONUS CHALLENGES ---------- */

-- Q13: Count applications where is_applied is TRUE.
--      Expected after Q11: 4.

select 
count(*)
from 
staging.application_practice
where is_applied=true;

-- Q14: Find the average salary for each role_name.
--      Expected after Q11:
--      Data Engineer: 95000; SQL Developer: 80000;
--      Senior Data Engineer: 120000; Data Analyst: 65000.
select
role_name,
avg(salary) as average_salary
from staging.application_practice
group by role_name;


-- Q15: Attempt to insert another row with application_id = 1.
--      Expected: a primary-key constraint error, not a sixth row.
--      Run this attempt separately. Explain the error in a SQL comment,
--      then comment out the attempted INSERT so it does not run again.


--it gives error because application id is primary key and cannot be repeted again 
-- Q16: In SQL comments, explain why running your whole script twice
--      could fail even if you used CREATE TABLE IF NOT EXISTS.
--      Consider existing rows, added columns, and renamed columns.


-- when we use that code that says create a table, we run it once, now the table is already created.
--so when we run it multiple times, the table cant be created again as it has already been created
-- that leads us to an error
/* ---------- PART 5: TABLES, VIEWS, AND BULK LOADS (from Lesson 1.21 PT2) ----------

   These mirror what you built in 1.21_DDL_DML_PT2: deriving new objects from a
   base table, then reloading data. Run Q1-Q12 first so priority_level and
   is_applied exist. Do Part 5 before the optional deletion part below.
   -------------------------------------------------------------------------------- */

-- Q17: CREATE TABLE AS SELECT (CTAS). Build a NEW physical table named
--      staging.priority_apps_flat that holds every column for applications
--      with priority_level = 1. Then SELECT * from it to confirm 2 rows
--      (application_id 3 and 5).
create table staging.priority_apps_flat as
select *
from staging.application_practice
where 
priority_level=1;

-- Q18: CREATE VIEW. Define a view named staging.applied_apps_view that shows
--      every column for applications where is_applied is TRUE.
--      Remember: a view stores the query, not the rows. Expected: 4 rows.


create view staging.applied_apps_view as
select 
* 
from staging.application_practice
where is_applied= true;
-- Q19: Query the view from Q18. Return role_name and a count named app_count,
--      grouped by role_name, ordered by app_count descending.

select
role_name,
count(*) as app_count
from 
staging.applied_apps_view
group by role_name
order by app_count desc;

-- Q20: CREATE a TEMP TABLE named engineer_apps that holds every column from
--      staging.priority_apps_flat where role_name contains 'Engineer'.
--      Temp tables disappear when the session ends. Confirm with a count.

create or replace temp table engineer_apps as
select 
*
from staging.priority_apps_flat
where 
role_name like '%Engineer%';

select count() from engineer_apps;
-- Q21: TRUNCATE staging.priority_apps_flat to empty it, then repopulate it
--      with INSERT INTO ... SELECT, this time loading applications with
--      priority_level <= 2. Confirm the new row count (expected: 4).
truncate table staging.priority_apps_flat;

select * from staging.priority_apps_flat;
insert into staging.priority_apps_flat
select
* 
from 
staging.application_practice 
where priority_level<=2;

-- Q22: DELETE from staging.priority_apps_flat the rows where salary < 90000.
--      Preview with a matching SELECT first, then verify the remaining count.
select 
count(*)
from staging.priority_apps_flat;

delete from staging.priority_apps_flat 
where salary< 90000;

select 
count(*)
from staging.priority_apps_flat;
-- Q23: In SQL comments, explain the difference between a TABLE created with
--      CTAS, a VIEW, and a TEMP TABLE: where the data lives, whether it
--      updates when the base table changes, and how long it survives.



/* ---------- OPTIONAL DELETION PRACTICE: DO LAST ---------- */

-- Q24: Preview application_id = 4 with SELECT, then delete ONLY that row
--      from staging.application_practice. Verify that 4 rows remain.
--      The earlier checkpoint and query expectations no longer apply.



-- Q25: Only when finished and willing to discard this practice data,
--      drop staging.application_practice, staging.priority_apps_flat, and
--      staging.applied_apps_view. Do not drop jobs_mart or staging.
--      Explain the difference between DELETE FROM, TRUNCATE, and DROP TABLE.




/* =====================================================================
   PART 6: REAL-TABLE DDL/DML (from Lesson 1.23 PT3)

   These questions move off the five-row toy table and work on the REAL
   job-posting data, mirroring what you built in 1.23_DDL_DML_PT3.

   Source data lives in the data_jobs schema (job_postings_fact,
   company_dim). You will build NEW objects in staging with a _practice
   suffix so you do not touch job_postings_flat, priority_jobs_flat_view,
   or anything else from the lesson. You WILL read staging.priority_role
   (built in 1.21 PT1) but must not change it.

   Row counts depend on the sample database, so instead of fixed numbers
   each question tells you how to CONFIRM your result with a COUNT.
   Run use jobs_mart; first if it is not already your current database.
   -------------------------------------------------------------------------------- */

-- Q26: CTAS. Build a NEW physical table staging.jobs_flat_practice by
--      selecting from data_jobs.job_postings_fact (alias jpf) LEFT JOINed
--      to data_jobs.company_dim (alias cd) on company_id. Include at least:
--      job_id, job_title_short, job_location, job_work_from_home,
--      job_posted_date, salary_year_avg, and cd.name AS company_name.
--      Use CREATE OR REPLACE so you can re-run it safely.
--      Confirm with: SELECT count(*) FROM staging.jobs_flat_practice;




-- Q27: CREATE VIEW staging.priority_jobs_practice_view that JOINs
--      staging.jobs_flat_practice to staging.priority_role on
--      job_title_short = role_name, keeping only rows where
--      priority_level = 1. Then query the view to return job_title_short
--      and a count named job_count, grouped by job_title_short,
--      ordered by job_count descending.
--      Remember: the view stores the query, not the rows.




-- Q28: CREATE a TEMP TABLE senior_jobs_practice holding every column from
--      staging.priority_jobs_practice_view where
--      job_title_short = 'Senior Data Engineer'. Confirm it with a COUNT.
--      Temp tables vanish when the DuckDB session ends.




-- Q29: DELETE from staging.jobs_flat_practice the rows where
--      job_posted_date < '2024-01-01'. Preview with a matching SELECT
--      count first. Then run a COUNT on the base table, on the VIEW from
--      Q27, and on the TEMP table from Q28. In a SQL comment, note which
--      of the three changed and why (the view reflects the base table live;
--      the temp table was a one-time copy).




-- Q30: TRUNCATE staging.jobs_flat_practice to empty it, then repopulate it
--      with INSERT INTO ... SELECT from data_jobs.job_postings_fact
--      LEFT JOIN data_jobs.company_dim, this time loading ONLY rows where
--      job_posted_date >= '2024-01-01'. The column list must line up with
--      the table you created in Q26. Confirm the new row count.




-- Q31: In SQL comments, explain the difference between TRUNCATE and
--      DELETE FROM (with no WHERE): what each does, whether a WHERE clause
--      is allowed, and when you would reach for each one.




/* =====================================================================
   PART 7: SUBQUERIES AND CTEs (from Lesson 1.23 Subquery_cte)

   These run directly against data_jobs.job_postings_fact (no staging
   objects needed) and are read-only SELECTs. Keep LIMIT 10 on the
   exploratory queries so output stays readable.
   -------------------------------------------------------------------------------- */

-- Q32: DERIVED TABLE (subquery in FROM). Write a query whose FROM clause is
--      a subquery that returns only postings where salary_year_avg IS NOT
--      NULL. Alias the subquery (e.g. valid_salaries) and select
--      job_title_short and salary_year_avg from it. LIMIT 10.




-- Q33: SCALAR SUBQUERY in SELECT. Return job_title_short, salary_year_avg,
--      and a third column named overall_median that is the median
--      (median(salary_year_avg)) across the whole table, computed with a
--      subquery inside the SELECT list. Filter to salary_year_avg IS NOT
--      NULL. LIMIT 10. Every row should show the same overall_median.




-- Q34: SUBQUERY in WHERE. Return job_title_short and salary_year_avg for
--      postings whose salary_year_avg is greater than the overall AVERAGE
--      salary, where that average is produced by a scalar subquery in the
--      WHERE clause. LIMIT 10.




-- Q35: REWRITE WITH A CTE. Take your Q32 query and rewrite it using a
--      WITH clause named valid_salaries instead of an inline subquery.
--      The result should match Q32. Note in a comment why a CTE is often
--      easier to read than a nested subquery.




-- Q36: CTE + AGGREGATION + HAVING. Using a CTE, compute the median
--      salary (median(salary_year_avg) AS median_salary) per
--      job_title_short for remote jobs (job_work_from_home = TRUE). Then
--      in the outer query keep only the titles whose median_salary is
--      above the overall remote median salary. Order by median_salary
--      descending. (The overall remote median can be a scalar subquery.)




-- Q37: CTE SELF-JOIN (challenge, like the lesson's remote-premium query).
--      With a CTE title_median that returns job_title_short,
--      job_work_from_home, and median(salary_year_avg)::int AS
--      median_salary grouped by job_title_short and job_work_from_home for
--      job_country = 'United States', self-join the CTE to itself to put
--      remote and onsite medians side by side. Return job_title_short,
--      remote_median_salary, onsite_median_salary, and remote_premium
--      (remote minus onsite), ordered by remote_premium descending.




-- Q38: In SQL comments, explain the difference between a SUBQUERY and a
--      CTE: where each is defined, whether it can be referenced more than
--      once, and when you would prefer one over the other.




-- Q39: CLEANUP (optional, do last). When you are done, drop the practice
--      objects from Part 6: staging.senior_jobs_practice (if the session
--      is still open), staging.priority_jobs_practice_view, and
--      staging.jobs_flat_practice. Do NOT drop priority_role, jobs_mart,
--      or staging. Drop the VIEW before the table it depends on.




/* =====================================================================
   PART 8: SYNCING A SNAPSHOT -- SOURCE vs TARGET (from Lesson 1.24)

   GOAL: keep a report table (the TARGET) up to date from fresh data
   (the SOURCE) WITHOUT dropping and rebuilding it. You reconcile the two
   with three statements, one per situation:

     in SOURCE and in TARGET, changed -> UPDATE  (overwrite target row)
     in SOURCE, not in TARGET         -> INSERT  (brand-new row)
     in TARGET, not in SOURCE         -> DELETE  (row disappeared)

   The two tables are matched on a KEY: job_id. Together these three
   statements are a manual MERGE / "upsert".

   Everything here uses _practice names so it will not touch the lesson's
   main.priority_jobs_snapshop. Prerequisite: staging.priority_roles must
   exist (built in 1.24_priorirty_roles.sql). Run use jobs_mart; first.
   -------------------------------------------------------------------------------- */

-- Q40: Create the TARGET table staging.priority_jobs_snapshot_practice.
--      Columns:
--        job_id          INTEGER PRIMARY KEY
--        job_title_short VARCHAR
--        company_name    VARCHAR
--        job_posted_date DATE
--        salary_year_avg DOUBLE
--        priority_lvl    INTEGER
--        updated_at      TIMESTAMP
--      Use CREATE TABLE IF NOT EXISTS so a re-run does not error. It starts
--      EMPTY -- confirm with SELECT count(*) (expected 0 on the first run).




-- Q41: Build the SOURCE as a temp table src_priority_practice. Select from
--      data_jobs.job_postings_fact (jpf) LEFT JOIN data_jobs.company_dim
--      (cd) on company_id, INNER JOIN staging.priority_roles (r) on
--      jpf.job_title_short = r.role_name. Return job_id, job_title_short,
--      cd.name AS company_name, job_posted_date, salary_year_avg,
--      r.priority_lvl, and current_timestamp AS updated_at.
--      Use CREATE OR REPLACE TEMP TABLE. Confirm its row count.




-- Q42: FIRST LOAD. Because the target is empty, every source row is "new".
--      INSERT INTO the target SELECT every column from the source WHERE NOT
--      EXISTS a target row with the same job_id. Confirm the target count
--      now equals the source count from Q41.




-- Q43: SIMULATE A CHANGE, then UPDATE. First change the lookup:
--        UPDATE staging.priority_roles SET priority_lvl = 2
--        WHERE role_name = 'Senior Data Engineer';
--      Rebuild the source (re-run Q41 so it recomputes priority_lvl and a
--      new updated_at). Now write the UPDATE: set the target's priority_lvl
--      and updated_at from the matching source row (join on job_id) ONLY
--      where tgt.priority_lvl IS DISTINCT FROM src.priority_lvl.
--      In a comment, explain what IS DISTINCT FROM does and why it matters
--      here (which rows get a new updated_at, and which are left alone).




-- Q44: INSERT new rows. If the source now contains job_ids the target does
--      not have, INSERT them with the same NOT EXISTS pattern as Q42.
--      (On this data the set may be unchanged -- that is fine; the point is
--      the statement is safe to re-run and only adds what is missing.)




-- Q45: DELETE vanished rows. Remove from the target every row whose job_id
--      is NOT in the current source (WHERE NOT EXISTS a matching source
--      row). Preview with a matching SELECT count first. In a comment, say
--      which direction the NOT EXISTS points here versus in Q42/Q44.




-- Q46: VERIFY. Query the target: job_title_short, count(*) AS job_count,
--      min(priority_lvl) AS priority_lvl, max(updated_at) AS updated_at,
--      grouped by job_title_short, ordered by job_count descending.




-- Q47: Explain in SQL comments, in your own words:
--      (a) the difference between the SOURCE and the TARGET,
--      (b) what each of the three statements (UPDATE / INSERT / DELETE)
--          handles and how its WHERE/NOT EXISTS expresses that,
--      (c) why this sync pattern is better than dropping and rebuilding
--          the target every time.




-- Q48: CLEANUP (optional, do last). Drop staging.priority_jobs_snapshot_practice
--      and (if the session is open) src_priority_practice. Do NOT drop
--      staging.priority_roles, staging, or jobs_mart.





