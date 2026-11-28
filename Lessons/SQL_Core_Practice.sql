/*
SQL CORE PRACTICE: DATA ANALYST / DATA ENGINEER
Dialect: DuckDB

TODAY'S GOAL
Complete a practical pass through the core SQL skills, not memorize all SQL.
Independent practice and spaced revision will still be needed after today.

ROUTE
  Q01-Q11: SELECT, filtering, sorting, NULLs, aggregates, GROUP BY, HAVING.
  Q12-Q17: joins, missing matches, many-to-many relationships, EXISTS.
  Q18-Q26: CASE, text, dates, casting, CTEs, subqueries, set operators.
  Q27-Q32: windows and an independent analyst/engineer capstone.
  Q33-Q40: engineering practice with temporary tables and query plans.

Work in that order. If time is short, finish Q01-Q32 first and record where
you stopped. Attempt each problem before consulting notes. If stuck for
10-15 minutes, ask for a hint, then retry without copying a solution.

HOW TO USE
  Write SQL under each "Your SQL" marker. Select and execute ONLY your
  current query in your connected DuckDB session. Do not run the whole file
  once you start adding answers, especially in the engineering section.
  Use one session for Q33-Q39: TEMP tables disappear when it closes.
  Mark each problem: not attempted / needs hint / solved / retry later.
  Send the question number and your query to Copilot for review.

SAFETY
  Q01-Q32 and Q40 read the course tables; never modify those tables.
  Q33-Q39 modify ONLY the named TEMP practice tables you create.
  Do not run setup_sample_db.sql: it drops and rebuilds existing tables.
  This file contains prompts only. No solutions or setup run automatically.

DATABASE MAP
  job_postings_fact: one job posting per job_id.
    job_id, job_title_short, job_title, company_id, job_location,
    job_schedule_type, job_work_from_home, salary_year_avg, job_posted_date
  company_dim: one company per company_id; name is its display name.
  skills_dim: one skill per skill_id; skills is its name; type is its category.
  skills_job_dim: one job-skill association; job_id, skill_id.

Use the database containing these four tables as your current database.
If unsure, inspect them with DESCRIBE before starting. A table-not-found
error is a connection/database issue to resolve before solving exercises.
Course data and offline sample data differ: do not expect fixed row counts.
Use only the columns above. In particular, salary_hour_avg is not required.
Only the temporary fixtures in Q33-Q39 have fixed expected results.

QUALITY RULES
  State what one output row represents (its grain).
  NULL means unknown, not zero. Explain the denominator of any percentage.
  Use stable sorting for top-N results. Preserve ties only when requested.
  A valid query can return no rows on your dataset; do not invent results.
  Use data checks, not just "the query ran", as evidence of correctness.

PROGRESS
  Current question: Q01
  Questions to revisit:
  Concepts to explain again:
*/

/* ==================== 1. SELECT AND FILTER ==================== */

/* Q01 | SELECT, ORDER BY, LIMIT
Show job_id, job_title_short, job_location, and salary_year_avg for ten
postings. Order by job_id ascending so the selection is repeatable.
Check: at most ten rows, four requested columns, increasing job_id.
Status: not attempted
*/
-- Your SQL:

select 
job_id,
job_title_short,
job_location,
salary_year_avg
from job_postings_fact
order by job_id 
limit 10;

/* Q02 | WHERE, IS NOT NULL, multi-column sorting
Find the five highest-paid Data Engineer postings with known annual salary.
Return job_id, job_title_short, salary_year_avg. Break salary ties by job_id
ascending. Do not include unknown salaries.
Check: at most five rows; every role is Data Engineer; no NULL salaries.
Status: not attempted
*/
-- Your SQL:
select 
job_id,
job_title_short,
salary_year_avg
from job_Postings_fact
where 
job_title_short ='Data Engineer' and 
salary_year_avg is not null
order by salary_year_avg desc, job_id
limit 5;
/* Q03 | AND, OR, parentheses, IN
Find remote postings for either Data Analyst or Data Engineer that pay at
least 100000 annually. Return job_id, role, remote flag, and salary.
Write one version using OR and another using IN.
Check: both versions return the same job IDs; neither admits nonremote jobs.
Explain: why can missing parentheses change the OR version's meaning?
Status: not attempted
*/
-- Your SQL:
describe  from job_postings_fact;

select
job_id,
job_title_short,
job_work_from_home,
salary_year_avg
from job_postings_fact
where
 (job_title_short ='Data Analyst' or job_title_short = 'Data Engineer')
AND
(salary_year_avg > 100000)
and 
job_work_from_home= TRUE;


select
job_id,
job_title_short,
job_work_from_home,
salary_year_avg
from job_postings_fact
where
job_title_short IN ('Data Analyst','Data Engineer')
and
salary_year_avg > 100000
and 
job_work_from_home= TRUE;




/* Q04 | DISTINCT
List the distinct non-NULL job_schedule_type values alphabetically.
Check: no repeated schedule value. Do not assume the dataset uses only
Full-time, Part-time, and Contract; inspect the actual results.
Status: not attempted
*/
-- Your SQL:


/* Q05 | NULL tests and missing-data inspection
Return ten postings whose salary_year_avg is missing, ordered by job_id.
Include job_id, job_title_short, and salary_year_avg.
Explain: why does salary_year_avg = NULL not find these rows?
Status: not attempted
*/
-- Your SQL:


/* Q06 | Text matching and date boundaries
Find postings whose job_title contains "data", regardless of letter case,
and whose posting date is in calendar year 2023. Include ID, title, and date.
Use an inclusive lower boundary and exclusive upper boundary for dates.
Check: a timestamp late on December 31 belongs; January 1, 2024 does not.
Status: not attempted
*/
-- Your SQL:


/* ==================== 2. AGGREGATION ==================== */

/* Q07 | COUNT, AVG, MIN, MAX, NULL behavior
Return one summary row for all postings: total rows, known salary count,
missing salary count, average known salary, minimum and maximum salary.
Check: known count + missing count = total rows.
Before running, predict COUNT(*), COUNT(salary), and AVG(salary) for the
three values 80000, 100000, NULL. Explain why filling NULL with zero changes
the meaning of the average.
Status: not attempted
*/
-- Your SQL:


/* Q08 | GROUP BY
For each job_title_short, return total postings, known salary count, and
average annual salary rounded to two decimals. Keep missing salaries in
the posting count. Order by total postings descending, then role ascending.
Check: sum of group posting counts = total rows in job_postings_fact.
Status: not attempted
*/
-- Your SQL:


/* Q09 | HAVING
Keep only roles with at least ten postings and average known annual salary
above 100000. Return role, posting count, average salary.
Count postings with missing salaries toward the ten-posting threshold.
Explain: which conditions belong in HAVING, and why not WHERE?
Status: not attempted
*/
-- Your SQL:


/* Q10 | WHERE versus HAVING
Among remote postings only, find roles with at least five postings having
a known annual salary. Return the role, known salary count, and average
known salary. Filter remote postings before aggregation.
Check: the threshold is five KNOWN salaries, not five total remote rows.
Status: not attempted
*/
-- Your SQL:


/* Q11 | Multiple grouping keys
Count postings by job_title_short AND job_location. Return the ten largest
groups, ordered by count descending, role ascending, location ascending.
Keep NULL locations as their own group; do not silently discard them.
Check: the full grouped result, before LIMIT, accounts for every posting.
Status: not attempted
*/
-- Your SQL:


/* ==================== 3. JOINS AND GRAIN ==================== */

/* Q12 | INNER JOIN
List job_id, job_title_short, and company name for Data Analyst postings
with a matching company. Show twenty rows ordered by job_id.
Explain: what happens to a job with an unmatched company_id?
Status: not attempted
*/
-- Your SQL:


/* Q13 | LEFT JOIN and correct counting
List EVERY company with its job count, including companies with zero jobs.
Return company_id, name, job_count. Order by count descending, ID ascending.
Group by company ID as well as name; different companies may share a name.
Check: one result per company. Explain why COUNT(*) can produce an incorrect
count for companies with no jobs, and which column you should count instead.
Status: not attempted
*/
-- Your SQL:


/* Q14 | Anti-join: finding missing matches
Find companies with no postings. Return company_id and name.
Solve once with LEFT JOIN and a missing-match test, then with NOT EXISTS.
Check: both versions return the same company IDs. Zero results is valid.
Status: not attempted
*/
-- Your SQL:


/* Q15 | LEFT JOIN filter placement
List EVERY company with its count of remote Data Engineer postings,
including companies whose count is zero.
Check: result row count still equals company_dim row count.
Explain: how could placing right-table conditions in WHERE accidentally
remove companies that you were required to keep?
Status: not attempted
*/
-- Your SQL:


/* Q16 | Many-to-many join and COUNT(DISTINCT)
Find the ten most-requested skills for Data Engineer postings.
Return skill_id, skill name, and number of DISTINCT jobs requesting it.
Sort by job count descending, then skill_id ascending. Exclude unused skills.
Check: one row per skill. A job requesting five skills contributes once to
each of those five skills, not five times to a single skill.
Explain: why can the sum of skill demand counts exceed the number of jobs?
Status: not attempted
*/
-- Your SQL:


/* Q17 | EXISTS and requiring BOTH skills
Find jobs requiring BOTH SQL and Python. Return each job_id and role once.
Compare skill names case-insensitively. Use EXISTS or grouped skill counts.
Check: every returned job has both associations; no repeated job IDs.
Explain: why does a plain condition "skill is SQL OR Python" not suffice?
Status: not attempted
*/
-- Your SQL:


/* ==================== 4. TRANSFORMATIONS ==================== */

/* Q18 | CASE with complete boundaries
Classify every posting by annual salary:
  NULL -> Unknown; below 75000 -> Low; 75000 to below 125000 -> Medium;
  125000 and above -> High.
Return each band and its posting count. Choose a meaningful display order.
Check: band counts sum to all postings. Verify where 75000 and 125000 land.
Status: not attempted
*/
-- Your SQL:


/* Q19 | Conditional aggregation and percentages
For each role, return total postings, remote postings, and remote percentage.
Use all postings of that role as denominator; only TRUE counts as remote.
Also return the count of unknown remote flags so missing data is visible.
Round percentages to two decimals and protect against division by zero.
Check: percentages are between 0 and 100; do not filter away nonremote rows.
Status: not attempted
*/
-- Your SQL:


/* Q20 | TRIM, LOWER, NULLIF, COALESCE
Build a small inline VALUES dataset containing location strings:
  '  Remote  ', 'REMOTE', '', '   ', NULL, ' London, UK '
Return original and cleaned values. Trim surrounding whitespace, lowercase,
and display blank or missing values as 'unknown'. Do not modify source data.
Check: six rows; first two clean to 'remote'; three clean to 'unknown'.
Status: not attempted
*/
-- Your SQL:


/* Q21 | DATE_TRUNC and time aggregation
Count postings by calendar month AND role. Exclude missing posting dates.
Return month_start, role, job_count, ordered by month then role.
Keep year and month together: January of different years must not be merged.
Check: sum of counts equals the number of postings with known dates.
Status: not attempted
*/
-- Your SQL:


/* Q22 | CAST, TRY_CAST, invalid input
Use an inline VALUES dataset with raw salary strings:
  '100000', '85000.50', 'not available', '', NULL
Convert them to DECIMAL(12,2) without failing the entire query.
Return raw value, parsed value, and a status:
  Missing for NULL or blank; Invalid for nonblank unparseable input;
  Valid otherwise.
Check: two valid, one invalid, two missing. Explain CAST versus TRY_CAST.
Status: not attempted
*/
-- Your SQL:


/* ==================== 5. SUBQUERIES, CTES, SETS ==================== */

/* Q23 | Scalar subquery
Find postings whose annual salary exceeds the average known annual salary
across ALL postings. Return job_id, role, salary. Do not hard-code the mean.
Check: every returned salary is strictly above that independently computed
mean. This compares against the overall mean, not the mean for each role.
Status: not attempted
*/
-- Your SQL:


/* Q24 | CTE and join-back to grouped results
Find postings paid above the average known salary for THEIR OWN role.
First compute role averages in a CTE, then join back to postings.
Exclude NULL role names for this exercise. Return ID, role, salary,
role_average, and salary minus role_average.
Check: every difference is positive; no repeated job IDs.
Status: not attempted
*/
-- Your SQL:


/* Q25 | Multi-step CTE: count before joining to skills
Calculate each skill's demand percentage among remote Data Engineer jobs.
Denominator: all remote Data Engineer jobs, even those with no skill links.
Numerator: distinct jobs in that population requesting the particular skill.
Return skill_id, skill name, requesting_jobs, total_eligible_jobs, percentage.
Return only requested skills. Protect the denominator against zero.
Check: numerator never exceeds denominator; summed percentages can exceed
100 because one posting can require several skills.
Status: not attempted
*/
-- Your SQL:


/* Q26 | UNION, UNION ALL, INTERSECT, EXCEPT
Create two sets of non-NULL company IDs: companies posting Data Analyst
jobs and companies posting Data Engineer jobs. Deduplicate each input set.
Write separate queries for companies in either set, in both sets, and in
the Analyst set but NOT the Engineer set.
Then combine the inputs with UNION ALL and compare its row count to UNION.
Check: UNION ALL count minus UNION count equals the intersection count
because each input was deduplicated first. Explain sets versus joins.
Status: not attempted
*/
-- Your SQL:


/* ==================== 6. WINDOW FUNCTIONS ==================== */

/* Q27 | AVG OVER and partitions
For every posting with a known salary and non-NULL role, return ID, role,
salary, role-average salary, and difference from that role average.
Use a window function, not a GROUP BY that collapses postings.
Check: output count equals the eligible posting count; role averages should
match Q24. This time keep below-average and equal-average postings too.
Status: not attempted
*/
-- Your SQL:


/* Q28 | ROW_NUMBER and top N per group
Return at most three highest-paid postings for EACH non-NULL role.
Exclude missing salaries. Resolve equal salaries by job_id ascending.
Use ROW_NUMBER and filter the window result with a CTE or DuckDB QUALIFY.
Check: no role has more than three rows; explain why global LIMIT 3 is wrong.
Status: not attempted
*/
-- Your SQL:


/* Q29 | RANK versus DENSE_RANK versus ROW_NUMBER
Use a five-row inline dataset with unique job IDs 1 through 5 and salaries
120000, 120000, 100000, 90000, 90000 respectively.
Return all three ranking functions side by side, highest salary first.
Preserve ties by ordering RANK and DENSE_RANK only by salary; make ROW_NUMBER
deterministic by also ordering it by job ID. Predict the outputs first.
Then return all rows in the top two DISTINCT salary levels using DENSE_RANK.
Check: that final result has three rows, not two.
Status: not attempted
*/
-- Your SQL:


/* Q30 | Running total and explicit window frame
For Data Engineer postings with a known posting date, first count jobs by
calendar date. Return date, daily_count, and cumulative_count in date order.
Use an explicit ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW frame.
Check: cumulative counts never decrease; the last equals the eligible total.
Explain: why aggregate to one row per date before applying the window?
Status: not attempted
*/
-- Your SQL:


/* Q31 | LAG, moving average, missing periods
Use monthly Data Engineer posting counts, one row per observed month.
Return month, count, prior observed month's count, percentage change, and
a moving average over the current and previous two observed rows.
The first percentage change must be NULL; guard against a zero prior count.
Check: first moving average equals the first month's count.
Explain: if February is absent, March's LAG may refer to January, not
February. These are observed-row windows, not guaranteed calendar windows.
Extension: generate a month calendar, fill absent months with zero, and
recompute genuine consecutive-month changes and three-month averages.
Status: not attempted
*/
-- Your SQL:


/* Q32 | CAPSTONE: remote skill report
Business request: for Data Analyst and Data Engineer separately, identify
the five most-requested skills among remote jobs with known annual salary.
Return role, skill_id, skill name, distinct_job_count, median annual salary,
percentage of eligible jobs requesting the skill, and within-role position.
Denominator: ALL remote jobs of that role with known salary, including jobs
without skill links. Include only skills requested by at least two jobs.
Rank by distinct_job_count descending, then skill_id ascending, with at
most five rows per role. Return fewer if fewer skills meet the threshold.
Avoid duplicate job-skill links inflating demand OR biasing the median.

Checks:
  One row per role-skill; no more than five per role.
  Each demand count is at least two and at most its role's denominator.
  Percentages are between 0 and 100.
  Manually cross-check one skill's job IDs and salary population.
Explain: why this describes salary-reported remote postings, not the entire
market; why demand and salary do not prove a skill causes higher pay.
Status: not attempted
*/
-- Your SQL:


/* ==================== 7. ENGINEERING LAB ====================
Q33-Q39 use TEMP tables only. Stay in the same DuckDB session.
If a practice table already exists, inspect it before changing anything;
do not overwrite unknown work. Never substitute a course table name.
*/

/* Q33 | CREATE TEMP TABLE, types, constraints, INSERT
Create TEMP table practice_jobs with these columns:
  job_id INTEGER PRIMARY KEY
  role_name VARCHAR NOT NULL
  salary DECIMAL(12,2), nullable, CHECK salary >= 0
  updated_at TIMESTAMP NOT NULL
Insert these rows with an explicit destination column list:
  1 | Data Analyst  |  80000.00 | 2026-01-01 09:00:00
  2 | Data Engineer | 100000.00 | 2026-01-02 09:00:00
  3 | Data Analyst  | NULL      | 2026-01-03 09:00:00
Check: three rows, two known salaries. Test a duplicate ID and negative
salary in SEPARATE statements, outside a transaction; both should fail.
Explain: primary key, NOT NULL, CHECK, and why NULL salary is still allowed.
Status: not attempted
*/
-- Your SQL:


/* Q34 | Safe UPDATE, DELETE, transactions, ROLLBACK
Using ONLY practice_jobs:
  Preview job_id 1 with SELECT and the same predicate you will update.
  Begin a transaction. Set its salary to 85000.00; inspect the result.
  Delete job_id 3; inspect the remaining rows. Then ROLLBACK.
Check afterward: three original rows; job_id 1 has salary 80000.00 and
job_id 3 still exists. Run this in the same connection from start to finish.
Explain: what COMMIT would have done instead. Never omit mutation predicates.
Status: not attempted
*/
-- Your SQL:


/* Q35 | Raw staging and deduplication inputs
Create TEMP table practice_incoming with job_id INTEGER, role_name VARCHAR,
salary DECIMAL(12,2), updated_at TIMESTAMP, ingestion_id INTEGER.
Do not make job_id unique here: raw staging deliberately permits duplicates.
Insert these four rows:
  1 | Data Analyst  |  85000.00 | 2026-01-04 09:00:00 | 101
  1 | Data Analyst  |  90000.00 | 2026-01-04 09:00:00 | 102
  2 | Data Engineer |  95000.00 | 2026-01-01 09:00:00 | 103
  4 | Data Engineer | 120000.00 | 2026-01-05 09:00:00 | 104
Check: four raw rows but three distinct job IDs; job_id 1 is duplicated.
Explain: why a staging table and a curated table may need different rules.
Status: not attempted
*/
-- Your SQL:


/* Q36 | Deduplicate deterministically
From practice_incoming, select one row per job_id: newest updated_at wins;
if timestamps tie, largest ingestion_id wins. Use ROW_NUMBER.
Keep raw input unchanged. Materialize the winners in a new TEMP table
practice_latest for the next exercises.
Check: three rows; job_id 1 keeps ingestion_id 102 and salary 90000.00.
Explain: why DISTINCT alone does not express "keep the newest version".
Status: not attempted
*/
-- Your SQL:


/* Q37 | Incremental upsert and stale-event protection
Upsert practice_latest into practice_jobs, matching on job_id.
Update existing rows ONLY when the incoming updated_at is strictly newer.
Insert unseen IDs. Do not delete existing jobs absent from this batch.
Use MERGE INTO if your DuckDB version supports it; otherwise implement a
transaction containing a conditional UPDATE and INSERT for missing IDs.
Check: four target rows; ID 1 salary 90000.00; ID 2 stays 100000.00 because
its incoming event is older; ID 3 remains NULL; ID 4 salary 120000.00.
Explain: why treating this incremental batch as a full snapshot would be wrong.
Status: not attempted
*/
-- Your SQL:


/* Q38 | Idempotency: prove rerun safety
Before rerunning your Q37 load, copy practice_jobs into a new TEMP table
practice_before_retry. Rerun Q37 with the same source batch.
Compare before and after in BOTH directions, including timestamps and NULLs.
Use EXCEPT ALL or another comparison that also detects duplicate counts.
Check: both differences are empty, row count remains four, and IDs are unique.
Explain: why checking only the total row count would miss incorrect updates.
Status: not attempted
*/
-- Your SQL:


/* Q39 | Data quality, keys, and reconciliation
Write read-only checks that report offending records or their counts:
  A. Duplicate job IDs in practice_incoming: expect ID 1 with count 2.
  B. Duplicate job IDs in practice_jobs: expect none.
  C. Negative salaries or missing required role/timestamp in practice_jobs:
     expect none. Unknown salary alone is NOT a validation failure.
  D. Company IDs on course jobs that have no match in company_dim;
     separate missing company_id values from non-NULL orphan IDs.
  E. Duplicate (job_id, skill_id) pairs in skills_job_dim.
  F. Bridge rows referencing nonexistent jobs or skills.
For D-F, inspect actual results; do not assume the dataset is perfectly clean.
Explain: expected job_id uniqueness differs between raw and curated tables;
the bridge's intended key is a PAIR, not job_id alone.
Status: not attempted
*/
-- Your SQL:


/* Q40 | EXPLAIN and avoiding unnecessary row multiplication
Business request: return company ID, name, and total posting count for every
company that has at least one posting requiring SQL. Count ALL its postings,
not just SQL postings. Compare two correct approaches:
  A. Join jobs to their skill links, conditionally detect SQL membership,
     and count distinct job IDs to counteract multiplication. Preserve jobs
     without skills when computing each company's total posting count.
  B. Aggregate total postings separately and use EXISTS or a deduplicated
     eligible-company set to select companies with an SQL posting.
Check: both queries return identical company IDs and counts.
Inspect EXPLAIN for both. Optionally use EXPLAIN ANALYZE on a bounded local
sample; it actually executes the query. Do not assume one version is faster
without measurement. Look for join expansion and extra aggregation work.
Explain: why SELECT DISTINCT at the end cannot repair an already inflated SUM.
Status: not attempted
*/
-- Your SQL:


/* ==================== END-OF-SESSION REVIEW ====================
Record question numbers, not just time spent:
  Solved independently:
  Solved after a hint:
  Still blocked:
  Retry tomorrow:

Be ready to explain:
  WHERE versus HAVING; NULL versus zero; COUNT(*) versus COUNT(column).
  INNER versus LEFT JOIN; filter placement; one-to-many row multiplication.
  GROUP BY versus window functions; CTEs; deterministic top-N results.
  Salary population and percentage denominator; missing calendar periods.
  Keys, grain, safe transactions, deduplication, incremental-load idempotency.

Later, based on the role: views, permissions, query profiling at larger
scale, database-specific indexing/partitioning, modeling and SCD history,
JSON/lists/structs, recursive queries, and warehouse operations.
DuckDB is suitable for this practice; performance and operational behavior
will differ in PostgreSQL, Snowflake, and other production systems.
Completing these exercises is a foundation, not a guarantee of job readiness.
*/