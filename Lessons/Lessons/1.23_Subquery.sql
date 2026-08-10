-- Subquery
SELECT *
FROM (
    SELECT *
    FROM job_postings_fact
    WHERE salary_year_avg IS NOT NULL
            OR salary_hour_avg IS NOT NULL
) AS valid_salaries
LIMIT 10;

--CTE
WITH valid_salaries AS (
     SELECT *
    FROM job_postings_fact
    WHERE salary_year_avg IS NOT NULL
            OR salary_hour_avg IS NOT NULL
)
SELECT *
FROM valid_salaries;

--Practice Scenarios
-- Scenario 1 - Subquery in SELECT
-- Show each job's salary next to overall market median
SELECT
    job_title_short,
    salary_year_avg,
    (
        SELECT MEDIAN (salary_year_avg)
        FROM job_postings_fact
    ) AS market_median_salary
FROM job_postings_fact
WHERE salary_year_avg IS NOT NULL
LIMIT 10;


--Scenario 2 -- Subquery in FROM
-- Stage only jobs that are remote before aggregating to determine the remote median salary per job
SELECT 
    job_title_short,
    MEDIAN(salary_year_avg) AS median_salary,
    (
      SELECT MEDIAN(salary_year_avg)
      FROM job_postings_fact
      WHERE jOb_work_from_home = TRUE
    ) AS market_remote_median_salary
FROM (
    SELECT
     job_title_short,
     salary_year_avg
    FROM job_postings_fact
    WHERE jOb_work_from_home = TRUE
) AS clean_jobs
GROUP BY job_title_short
LIMIT 10;

--Scenario 3 - Subquery in HAVING
-- Keep only job_titles whose median salary is above the overall median:
SELECT 
    job_title_short,
    MEDIAN(salary_year_avg) AS median_salary,
    (
      SELECT MEDIAN(salary_year_avg)
      FROM job_postings_fact
      WHERE job_work_from_home = TRUE
    ) AS market_remote_median_salary
FROM (
    SELECT
     job_title_short,
     salary_year_avg
    FROM job_postings_fact
    WHERE job_work_from_home = TRUE
) AS clean_jobs
GROUP BY job_title_short
HAVING MEDIAN(salary_year_avg) >(
      SELECT MEDIAN(salary_year_avg)
      FROM job_postings_fact
      WHERE job_work_from_home = TRUE
)
LIMIT 10;

SELECT data_jobs
FROM INFORMATION_SCHEMA.COLUMNS;

WITH company_avg AS (
    SELECT 
        c.name AS company_name,
        AVG(j.salary_year_avg) AS avg_salary,
        COUNT(*) AS posting_count
    FROM job_postings_fact j
    JOIN company_dim c ON j.company_id = c.company_id
    WHERE j.salary_year_avg IS NOT NULL
    GROUP BY c.name
    HAVING COUNT(*) > 5
)
SELECT * FROM company_avg;

-- CTE Example
-- Compare how much more(or less) remote roles pay compared to onsite roles for each job title.
-- Use a CTE to claculate the median salary by title and work arrangement, then compare those medians
WITH title_median AS (
    SELECT
        job_title_short,
        job_work_from_home,
        MEDIAN(salary_year_avg)::INT AS median_salary
    FROM job_postings_fact
    WHERE job_country = 'United States'
    GROUP BY
        job_title_short,
        job_work_from_home
)     

SELECT 
    r.job_title_short  ,
    r.median_salary AS remote_median_salary,
    o.median_salary AS onsite_median_salary,
    (r.median_salary - o.median_salary) AS remote_premium
FROM title_median AS r
INNER JOIN title_median AS o
   ON r.job_title_short = o.job_title_short
WHERE r.job_work_from_home = TRUE AND o.job_work_from_home = FALSE
ORDER BY remote_premium DESC;

--Scenario Challenge
-- Your manager asks:
-- Compare the average yearly salary for remote and onsite jobs for each company.
-- Return:
-- Company name
-- Remote average salary
-- Onsite average salary
-- Salary difference (remote - onsite)

-- Requirements
-- Ignore rows where salary_year_avg is NULL.
-- Only include companies that have both remote and onsite jobs.
-- Sort by the salary difference from highest to lowest.
-- Tables

-- You'll need:
-- job_postings_fact
-- company_dim

WITH company_average_salary AS (
    SELECT
        c.name,
        AVG(
            CASE 
            WHEN job_work_from_home = TRUE
            THEN salary_year_avg
            END
        )::INT AS remote_average_salary,
         AVG(
            CASE 
            WHEN job_work_from_home = FALSE
            THEN salary_year_avg
            END
        )::INT AS onsite_average_salary
    FROM job_postings_fact AS j
    JOIN company_dim AS c
     ON j.company_id = c.company_id
    WHERE job_country = 'United States' AND salary_year_avg IS NOT NULL
    GROUP BY
        c.name 
    HAVING
    COUNT(CASE WHEN job_work_from_home = TRUE AND salary_year_avg IS NOT NULL
  THEN 1 END ) > 0
     AND COUNT(CASE WHEN job_work_from_home = FALSE AND salary_year_avg IS NOT NULL THEN 1 END) > 0
)     

SELECT 
    r.name,
    r.remote_average_salary AS remote_average_salary,
    r.onsite_average_salary AS onsite_average_salary,
    (r.remote_average_salary - r.onsite_average_salary) AS remote_premium
FROM company_average_salary AS r
ORDER BY remote_premium DESC;

--EXISTENCE FILTERING
SELECT *
FROM range(10) AS src(key);

SELECT *
FROM range(2) AS src(key);

SELECT *
FROM range(3) AS src(key)
WHERE EXISTS (
    SELECT 1 
    FROM range(2) AS tgt(key)
    WHERE tgt.key = src.key
);

SELECT *
FROM range(3) AS src(key)
WHERE NOT EXISTS (
    SELECT 1 
    FROM range(2) AS tgt(key)
    WHERE tgt.key = src.key
);

--Final example
--Identify job postings that have no associated skills before loading them into data mart
SELECT *
FROM job_postings_fact
ORDER BY job_id
LIMIT 10

SELECT *
FROM skills_job_dim
ORDER BY job_id
LIMIT 40;

SELECT *
FROM job_postings_fact AS tgt
WHERE EXISTS(
    SELECT 1
    FROM skills_job_dim AS src
    WHERE tgt.job_id = src.job_id
)
ORDER BY job_id;
