-- Task 1A** How many total job postings exist?
SELECT 
    COUNT(*) AS total_count
FROM job_postings_fact;

-- Task 1B.** How many postings have a missing annual salary?
SELECT
    COUNT(*) AS missing_annual_salary
FROM job_postings_fact
WHERE salary_year_avg IS NULL;

-- Task 1C.** How many postings have a missing hourly salary?
SELECT
    COUNT(*) AS missing_hourly_salary
FROM job_postings_fact
WHERE salary_hour_avg IS NULL;

--Task 1D.** What percentage of all postings have an annual salary?
WITH total_count AS (
    SELECT
     COUNT(*) AS annual_count
    FROM job_postings_fact
), valid_annual AS(
    SELECT
        COUNT(*) AS valid_annual_count
    FROM job_postings_fact
    WHERE salary_year_avg IS NOT NULL 
)

SELECT
    annual_count,
    valid_annual_count,
    ROUND((valid_annual_count/annual_count) * 100, 2) AS valid_percentage
FROM total_count
CROSS JOIN valid_annual;



--Task 1E.** Are there duplicate `job_id` values?
SELECT  
    job_id,
    COUNT(*) AS duplicate_count
FROM job_postings_fact
GROUP BY job_id
HAVING COUNT(*) > 1;
