DROP TABLE IF EXISTS jobs_2023;
DROP TABLE IF EXISTS jobs_2024;

CREATE TEMP TABLE jobs_2023 AS 
SELECT * EXCLUDE (job_id, job_posted_date)
FROM job_postings_fact
WHERE EXTRACT(YEAR FROM job_posted_date) = 2023;

CREATE TEMP TABLE jobs_2024 AS 
SELECT * EXCLUDE (job_id, job_posted_date)
FROM job_postings_fact
WHERE EXTRACT(YEAR FROM job_posted_date) = 2024;


-- What unique job postings appeared in either 2023 or 2024?
SELECT 
    'jobs_2023' AS table_name,
    COUNT(*) AS row_count
FROM jobs_2023

UNION

SELECT 
    'jobs_2024' AS table_name,
    COUNT(*) AS row_count
FROM jobs_2024;


-- Unique job postings across both years
SELECT * FROM jobs_2023
UNION
SELECT * FROM jobs_2024;


-- Which job postings appeared across both years, counting duplicates?
SELECT * FROM jobs_2023
UNION ALL
SELECT * FROM jobs_2024;


-- Which job postings appeared in 2023 but not in 2024?
SELECT * FROM jobs_2023
EXCEPT
SELECT * FROM jobs_2024;


-- Which job postings remain from 2023 after subtracting
-- matching 2024 postings, one-for-one?
SELECT * FROM jobs_2023
EXCEPT ALL
SELECT * FROM jobs_2024;


-- Which job postings appeared in both 2023 and 2024?
SELECT * FROM jobs_2023
INTERSECT
SELECT * FROM jobs_2024;


-- Which job postings appeared in both years,
-- preserving duplicate counts?
SELECT * FROM jobs_2023
INTERSECT ALL
SELECT * FROM jobs_2024;

SELECT
    job_title_short,
    COUNT(*)                          AS total_postings,
    COUNT(salary_year_avg)            AS postings_with_salary,
    ROUND(AVG(salary_year_avg), 0)    AS avg_salary,
    ROUND(MEDIAN(salary_year_avg), 0) AS median_salary
FROM job_postings_fact
GROUP BY job_title_short
ORDER BY total_postings DESC;