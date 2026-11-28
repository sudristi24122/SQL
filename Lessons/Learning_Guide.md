# SQL and Data Career Learning Guide

## Start Here

**Current checkpoint:** Lesson 1 exercises, then Git inspection.

Pause the video while working through this checkpoint. The goal is to solve small problems independently, explain the results, and build reproducible work, not memorize every SQL function.

- Target role: To decide (data analyst or data engineer).
- Available study time: To decide.
- SQL environment: DuckDB, using the existing course database connection.
- Next action: Attempt the three exercises below, record your answers, then ask Copilot to review them.

## Course Summary

Course: Luke Barousse's [SQL for Data Engineering](https://www.youtube.com/watch?v=UjhFbq4uU2Y&t=39016s).

Sources: [official course repository](https://github.com/lukebarousse/SQL_Data_Engineering_Course) and [warehouse project](https://github.com/lukebarousse/SQL_Data_Engineering_Course/tree/main/Projects/2_WH_Mart_Build).

This summary is based on those sources and your lesson files. Direct YouTube access was blocked; the full video transcript was not reviewed.

1. Query data: select, filter, join, summarize, and analyze job postings.
2. Understand relationships: jobs, companies, skills, and job-skill associations.
3. Transform data: handle missing values, dates, text, and table changes.
4. Answer business questions: identify demanded skills and compare salaries.
5. Build a pipeline: transform raw CSVs into a warehouse and reporting tables called data marts.

The central skill is turning a business question into a trustworthy result and making the work reproducible.

## Starting Point From Your Files

These files show topics you have encountered, not a test of what you can independently recall.

| Existing work | Revision focus |
| --- | --- |
| [Join practice](1.12_join_practice_test.sql) | Filtering, aggregation, multi-table joins, and preserving companies with no jobs. |
| [Join types practice](1.13_join_types_test.sql) | Choosing joins, finding missing matches, and counting correctly after a left join. |
| [Project analysis](Project1.sql) | Demand and salary analysis. One query includes postings with missing salaries in its frequency despite asking for specified salaries. |
| [Window functions](window_function.sql) | Ranking, running averages, LAG/LEAD, and deterministic ordering. |
| [Nested data](nested_data.sql) | Lists and structs. Your current struct stores named fields, skill and type, in one value. |

You have also encountered DDL/DML, CTEs, CASE, dates, set operators, and text/NULL functions. We will revisit them through practice rather than replaying every lesson.

## Learning Roadmap

Check a stage after solving a fresh problem and explaining the result without copying an earlier solution.

- [ ] SQL foundations: table grain, SELECT, WHERE, NULL, sorting, and limits.
- [ ] Aggregation: COUNT, SUM, AVG, GROUP BY, and HAVING.
- [ ] Joins: relationships, missing matches, and duplicate multiplication.
- [ ] Transformations: CASE, text, dates, set operators, subqueries, and CTEs.
- [ ] Windows: ranking, running totals, LAG/LEAD, ordering, and frames.
- [ ] Table changes: types, keys, DDL/DML, safe updates, and repeatable loads.
- [ ] Independent SQL project: questions, validated results, and a clear README.
- [ ] Python for data: functions, collections, files, APIs, exceptions, and tests.
- [ ] Warehouse engineering: fact/dimension modeling, incremental loads, and data checks.
- [ ] Snowflake: apply those concepts, including permissions and cost awareness.

Practice Git/GitHub alongside every stage. For analyst roles, add Excel and a BI tool early. For engineering roles, emphasize Python and reliable pipelines. Learning every tool is not a prerequisite for applying to jobs.

### Study Routine

For a 45-60 minute session:

1. Spend 10 minutes recalling earlier material without notes.
2. Spend 15 minutes learning or revising one concept.
3. Use the remaining time to solve, run, and explain a small problem.
4. Record one mistake and the rule that corrects it.

Reattempt difficult questions the next day, several days later, and a week later. Use documentation for syntax after an initial attempt; independent work does not mean never consulting references.

## Lesson 1: Rows, Filters, and Counts

### What Does One Row Represent?

This is the table's **grain**. Establish it before counting or joining.

| Table | One row represents |
| --- | --- |
| job_postings_fact | One job posting. |
| company_dim | One company. |
| skills_dim | One skill. |
| skills_job_dim | One job-skill association. |

A job requiring five skills can have five rows in the bridge table, skills_job_dim. Joining jobs to that table can increase the row count without adding new jobs.

### How to Reason About a Query

For a simple aggregate query, use this logical sequence:

`FROM -> WHERE -> GROUP BY -> HAVING -> SELECT -> ORDER BY -> LIMIT`

This is a reasoning model, not a promise about the database's physical execution plan.

- `WHERE` filters individual rows before aggregation.
- `GROUP BY` forms groups with one result row per group.
- `HAVING` filters groups after aggregation.
- `COUNT(*)` counts rows.
- `COUNT(column)` counts non-NULL values in that column.
- `AVG(column)` averages non-NULL values; a missing salary is not zero.
- Use `IS NULL` or `IS NOT NULL` to test missing values, not `= NULL`.

### Worked Example

Question: For each role, how many remote postings exist, how many have salary data, and what is their average known annual salary?

```sql
SELECT
    job_title_short,
    COUNT(*) AS total_postings,
    COUNT(salary_year_avg) AS postings_with_salary,
    ROUND(AVG(salary_year_avg), 0) AS average_salary
FROM job_postings_fact
WHERE job_work_from_home = TRUE
GROUP BY job_title_short
ORDER BY total_postings DESC;
```

Read it as: keep remote postings, group them by role, and summarize each group. The average describes only postings with known salaries, not every posting in that role.

Run queries in your existing DuckDB connection. Results can differ between the course dataset and your offline sample. The offline sample also lacks some columns used in later lessons, such as salary_hour_avg. Do not rerun [the sample setup](../setup_sample_db.sql) just to start these exercises: it drops and rebuilds its tables.

### Exercise 1: Filter and Sort

Return the five highest-paid Data Engineer postings with known annual salaries. Include job_id and salary_year_avg. Use job_id ascending to break salary ties.

**Your SQL:** Not attempted.

**Result and explanation:** Not recorded.

**Check:** Every returned row must meet the role and salary conditions. Return at most five rows, ordered by salary descending.

### Exercise 2: Group and Filter Groups

For each role, return the total posting count and average known annual salary. Keep only roles with at least ten postings. Count all postings toward that threshold, including those with missing salaries.

**Your SQL:** Not attempted.

**Result and explanation:** Not recorded.

**Check:** One result row per role; every returned count is at least ten. Explain which clause applies that threshold and why.

### Exercise 3: Predict Before Running

A group contains salaries 80000, 100000, and NULL. Predict:

| Expression | Your prediction |
| --- | --- |
| COUNT(*) | Not answered. |
| COUNT(salary_year_avg) | Not answered. |
| AVG(salary_year_avg) | Not answered. |

**Why does the missing salary affect these expressions differently?** Not answered.

## Git/GitHub: First Checkpoint

**Git** records local version history. **GitHub** hosts repositories for sharing and collaboration.

The basic workflow is:

`Edit -> inspect diff -> stage selected changes -> commit locally -> push to a remote`

Staging chooses what goes into the next commit. Committing records it locally. Pushing uploads commits to a configured remote; a commit alone does not upload anything.

Run this in **PowerShell in the project folder**, not at the DuckDB SQL prompt:

```powershell
git status
```

If it reports that this is not a Git repository, record that message and stop this checkpoint. We will initialize it together after checking what should be excluded.

If it is already a repository, inspect changes and recent history:

```powershell
git diff
git log -5 --oneline
```

These commands do not change your files. An empty diff does not necessarily mean there are no changes: git diff normally shows unstaged changes to tracked files, while git status also reports staged and untracked files. A repository with no commits yet has no log to display.

**Your git status result:** Not recorded.

Before publishing anything, check for credentials, private data, generated database files, and large files. Do not paste tokens or passwords into this guide or chat.

### Git Practice Path

- [ ] Understand status, tracked/untracked files, and diffs.
- [ ] Review exclusions in .gitignore before staging.
- [ ] Stage selected files and inspect the staged diff.
- [ ] Make a meaningful local commit.
- [ ] Connect a GitHub remote and push reviewed work.
- [ ] Create a branch, make a small change, and open a pull request.
- [ ] Practice resolving a small merge conflict and safely undoing a change.

## Progress and Review

| Checkpoint | Status | Evidence or next action |
| --- | --- | --- |
| Target role | To decide | Data analyst or data engineer? |
| Lesson 1, exercise 1 | Not attempted | Write and run the query. |
| Lesson 1, exercise 2 | Not attempted | Explain row filters versus group filters. |
| Lesson 1, exercise 3 | Not attempted | Predict counts and average before running. |
| Git inspection | Not attempted | Record git status output. |
| Next lesson | Pending review | Choose based on your answers; likely aggregation and joins. |

### Mistake Log

| Problem | What I expected | What happened | Rule to remember | Retry date |
| --- | --- | --- | --- | --- |
| No entries yet | | | | |

### How to Continue With Copilot

Replace the answer placeholders with your attempts, or paste your attempts in chat. Keep your original attempt when recording a correction so the mistake remains useful.

Ask: "Continue from Lessons/Learning_Guide.md. Review my current answers, explain any mistakes, and give me one next exercise. Update the progress section after reviewing."

Review will focus on correctness, reasoning, NULL handling, grain, and checks that support your answer. The next lesson will follow demonstrated understanding, not video timestamps.